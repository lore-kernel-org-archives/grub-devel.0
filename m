Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jcRcj-0005B4-HC
	for mharc-grub-devel@gnu.org; Sat, 23 May 2020 06:43:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45232)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hun@n-dimensional.de>)
 id 1jcRch-0005Au-Nb
 for grub-devel@gnu.org; Sat, 23 May 2020 06:43:23 -0400
Received: from mailout01.mx.bawue.net ([193.7.176.62]:39906)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hun@n-dimensional.de>)
 id 1jcRcg-0004af-FK
 for grub-devel@gnu.org; Sat, 23 May 2020 06:43:23 -0400
Received: from n-dimensional.de (p5b17584c.dip0.t-ipconnect.de [91.23.88.76])
 (Authenticated sender: pdim@bawue.de)
 by smtp.bawue.net (Postfix) with ESMTPSA id C63D3222C8
 for <grub-devel@gnu.org>; Sat, 23 May 2020 12:43:16 +0200 (CEST)
Date: Sat, 23 May 2020 12:43:16 +0200
From: Hans Ulrich Niedermann <hun@n-dimensional.de>
To: grub-devel@gnu.org
Subject: Re: Multiboot2 on aarch64: Alignment of ELF Headers
Message-ID: <20200523124316.68a51221@n-dimensional.de>
In-Reply-To: <f280ace103ff8081e55b728e2be1ac41f64105c1.camel@monkeyircd.org>
References: <f280ace103ff8081e55b728e2be1ac41f64105c1.camel@monkeyircd.org>
X-Mailer: Claws Mail 3.17.5 (GTK+ 2.24.32; x86_64-redhat-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Virus-Scanner: SAV Dynamic Interface 2.6.0, Engine: 3.77.1, SAV: 5.75
 (90A0ABD) on relay01.mx.bawue.net using milter-sssp 0.1.0
X-Virus-Scan: Found to be clean.
Received-SPF: pass client-ip=193.7.176.62; envelope-from=hun@n-dimensional.de;
 helo=mailout01.mx.bawue.net
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/05/23 06:43:19
X-ACL-Warn: Detected OS   = Linux 3.11 and newer [fuzzy]
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_LOW=-0.7,
 SPF_PASS=-0.001, URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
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
X-List-Received-Date: Sat, 23 May 2020 10:43:23 -0000

On Fri, 22 May 2020 17:23:35 +0100
Chris Plant via Grub-devel <grub-devel@gnu.org> wrote:

> I'm continuing to work on Multiboot2 support on aarch64, and I'm
> looking at the alignment of the ELF headers which are passed through
> MB2.

At the risk of me sounding stupid...

Having read the MB2 specs quite thoroughly in the past few months, I
still have no idea what "ELF headers" being "passed through MB2" could
be about. The MB2 spec defines a MB2 header consisting of a four MB2
header magic fields and a set of MB2 header tags.

The only thing ELF related I could find there is the MB2 header address
tag which duplicates some information from ELF (if OS image is in ELF
format) or contains address information (if OS image is in non-ELF
format). Is that what you are talking about?

> The alignment of the MB2 header's isn't the problem, the problem is in
> the ELF headers which are linked through.  Some of the 8 byte wide
> fields (specifically addr and size) in the ELF headers are not aligned
> on 8 byte boundaries, and instead can aligned on 4-byte boundaries.
> 
> My question is, is it preferable to state that it is possible that the
> headers may be aligned on 4 byte boundaries (and manage that through
> reading two 4-byte chunks), or to change grub code to ensure that the
> ELF headers are aligned on 8 byte boundaries and state that 8 byte
> alignment is always the case?

As it is, the largest values in the MB2 header defined in the OS image
are u32, there are no u64 values. Sorry if I am asking stupid questions,
but where would u64 values come into play here in the MB2 spec? Are you
redefining some MB2 header tags with u64 values instead of u32 values?

> I think logically that it should be 8 byte aligned so that's my
> preference, but I thought I'd ask.

If you happen to be speaking about MB2 Header Tags when you say "linked
through ELF headers" and you have been modeling your boot code off the
example boot.S and boot_mips.S and run into alignment issues there, be
advised that the current example boot code does violate the MB2 spec:

The MB2 spec and the grub2 code both agree on the MB2 header tags being
aligned to 8 byte boundaries, while the example code (both for ia32 and
for mips) does not align the MB2 header tags at all.

Uli

