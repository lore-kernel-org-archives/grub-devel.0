Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jcSDc-0008PO-T3
	for mharc-grub-devel@gnu.org; Sat, 23 May 2020 07:21:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:47828)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chris@monkeyircd.org>)
 id 1jcSDb-0008PG-1U
 for grub-devel@gnu.org; Sat, 23 May 2020 07:21:31 -0400
Received: from hermes.monkeyircd.org ([52.18.162.189]:55524)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <chris@monkeyircd.org>) id 1jcSDZ-0002Pj-Dr
 for grub-devel@gnu.org; Sat, 23 May 2020 07:21:30 -0400
Received: from kiff.local.monkeyircd.org (unknown [82.69.123.44])
 by hermes.monkeyircd.org (Postfix) with ESMTPSA id BC35F4451B
 for <grub-devel@gnu.org>; Sat, 23 May 2020 11:21:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=monkeyircd.org;
 s=default; t=1590232887;
 bh=FLio1uVpOyM2XLYTieIIqVQNvodqakBjdofr8LrsIL8=;
 h=Message-ID:Subject:From:To:Date:In-Reply-To:References:
 Content-Type:MIME-Version:Content-Transfer-Encoding;
 b=MY+sSoZtGer9bOeCxGZ04jTw682bDQBWtj1NVf02p4cV66yV9QK1Xyjw9ixGQj9Gl
 cqgMc7RdDICpeH950m51fG1wZVvvX2/0mvtpMqOy5w555ThEyAC6qjfxnxDctn56v4
 sJJ4YR95nukn2M+aJWm7NM/kfyJwO+J0aorgqG/o=
Message-ID: <137012c26d6e5be3fd7d95a2ebaa89167f3879a2.camel@monkeyircd.org>
Subject: Re: Multiboot2 on aarch64: Alignment of ELF Headers
From: Chris Plant <chris@monkeyircd.org>
To: grub-devel@gnu.org
Date: Sat, 23 May 2020 12:21:27 +0100
In-Reply-To: <20200523124316.68a51221@n-dimensional.de>
References: <f280ace103ff8081e55b728e2be1ac41f64105c1.camel@monkeyircd.org>
 <20200523124316.68a51221@n-dimensional.de>
Content-Type: text/plain; charset="UTF-8"
User-Agent: Evolution 3.30.5-1.1 
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=52.18.162.189; envelope-from=chris@monkeyircd.org;
 helo=hermes.monkeyircd.org
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/05/23 07:21:28
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_PASS=-0.001,
 URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 23 May 2020 11:21:31 -0000


On Sat, 2020-05-23 at 12:43 +0200, Hans Ulrich Niedermann wrote:
> On Fri, 22 May 2020 17:23:35 +0100
> Chris Plant via Grub-devel <grub-devel@gnu.org> wrote:
> 
> > I'm continuing to work on Multiboot2 support on aarch64, and I'm
> > looking at the alignment of the ELF headers which are passed
> > through
> > MB2.
> 
> At the risk of me sounding stupid...
> 
> Having read the MB2 specs quite thoroughly in the past few months, I
> still have no idea what "ELF headers" being "passed through MB2"
> could
> be about. The MB2 spec defines a MB2 header consisting of a four MB2
> header magic fields and a set of MB2 header tags.
> 
> The only thing ELF related I could find there is the MB2 header
> address
> tag which duplicates some information from ELF (if OS image is in ELF
> format) or contains address information (if OS image is in non-ELF
> format). Is that what you are talking about?

Yes, this is what I'm talking about.  I'm using the MB2 tag (type 9) to
see where the ELF section headers are.

Apologies, I've not been clear enough and rambled too much.  The issue
I see is nothing to do with grub's MB2 implementation, but instead in
the way grub is loading the ELF section headers.

The ELF section headers appear to be loaded on a 4 byte alignment not
an 8 byte alignment.  You can read the 4 byte members of the ELF header
structure fine, but not the 8 byte members as they are aligned to 4
bytes.

So, my question is, should grub load the ELF headers to an 8 byte
alignment, or should the OS be prepared for them to be aligned to 4
byte?

> 
> > The alignment of the MB2 header's isn't the problem, the problem is
> > in
> > the ELF headers which are linked through.  Some of the 8 byte wide
> > fields (specifically addr and size) in the ELF headers are not
> > aligned
> > on 8 byte boundaries, and instead can aligned on 4-byte boundaries.
> > 
> > My question is, is it preferable to state that it is possible that
> > the
> > headers may be aligned on 4 byte boundaries (and manage that
> > through
> > reading two 4-byte chunks), or to change grub code to ensure that
> > the
> > ELF headers are aligned on 8 byte boundaries and state that 8 byte
> > alignment is always the case?
> 
> As it is, the largest values in the MB2 header defined in the OS
> image
> are u32, there are no u64 values. Sorry if I am asking stupid
> questions,
> but where would u64 values come into play here in the MB2 spec? Are
> you
> redefining some MB2 header tags with u64 values instead of u32
> values?
> 
> > I think logically that it should be 8 byte aligned so that's my
> > preference, but I thought I'd ask.
> 
> If you happen to be speaking about MB2 Header Tags when you say
> "linked
> through ELF headers" and you have been modeling your boot code off
> the
> example boot.S and boot_mips.S and run into alignment issues there,
> be
> advised that the current example boot code does violate the MB2 spec:
> 
> The MB2 spec and the grub2 code both agree on the MB2 header tags
> being
> aligned to 8 byte boundaries, while the example code (both for ia32
> and
> for mips) does not align the MB2 header tags at all.

> 
> Uli
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


