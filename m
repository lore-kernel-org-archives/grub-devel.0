Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jYA4D-0002Ns-08
	for mharc-grub-devel@gnu.org; Mon, 11 May 2020 11:10:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37200)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chris@monkeyircd.org>)
 id 1jYA4A-0002Ie-L3
 for grub-devel@gnu.org; Mon, 11 May 2020 11:10:02 -0400
Received: from hermes.monkeyircd.org ([52.18.162.189]:48028)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <chris@monkeyircd.org>) id 1jYA48-0004H0-5Y
 for grub-devel@gnu.org; Mon, 11 May 2020 11:10:02 -0400
Received: from zoidberg.local.monkeyircd.org (unknown [82.69.123.44])
 by hermes.monkeyircd.org (Postfix) with ESMTPSA id 84B594069B;
 Mon, 11 May 2020 15:09:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=monkeyircd.org;
 s=default; t=1589209796;
 bh=6tLxMMkRhVF5drqsv7nbzaNBuNaRRztz4+oWhz+nS68=;
 h=Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
 Content-Type:MIME-Version:Content-Transfer-Encoding;
 b=qsKUvZ0y4Qm6H3yBiPfOnUVNEV0lIOSjYPLujRiqZw3BsKJukWPBwIMfEiHS0GsZF
 JLhLPL1nYGDWBBdM5wFL2xGfMta4CgMySRGhc+4B5SoA2QkCGd4xL+8ZZ6L/KpzqfM
 HDLPNYMNEatCfUvn5dJA0Peoq0IYb7eEiclrfa7A=
Message-ID: <a67fbc3b55e3a9cd071d5403af85c6f8fa41bf25.camel@monkeyircd.org>
Subject: Re: Call to grub_file_read fails in grub_multiboot_load_elf64
From: Chris Plant <chris@monkeyircd.org>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: leif@nuviainc.com, ardb@kernel.org, Daniel Kiper <dkiper@net-space.pl>, 
 The development of GNU GRUB <grub-devel@gnu.org>
Date: Mon, 11 May 2020 16:09:56 +0100
In-Reply-To: <20200511143947.6mhn7wwkbdkwtcbo@tomti.i.net-space.pl>
References: <60035588827188c16df9633741119c75a27487c2.camel@monkeyircd.org>
 <20200511143947.6mhn7wwkbdkwtcbo@tomti.i.net-space.pl>
Content-Type: text/plain; charset="UTF-8"
User-Agent: Evolution 3.30.5-1.1 
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=52.18.162.189; envelope-from=chris@monkeyircd.org;
 helo=hermes.monkeyircd.org
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/05/11 11:09:57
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
X-List-Received-Date: Mon, 11 May 2020 15:10:02 -0000

Hello Daniel,

Firstly, I want to apologise, because as is nearly always the case,
when I've gone away and looked at this more closely, most of the
problems I've encountered (this one included) are my fault, this was a
mismatch between two macros.  I've now got grub booting the OS happily
with the appropriate Multiboot2 tags.

Secondly, why not EFI for ARM?  I'm playing around with GNU Mach (why? 
Lockdown!) on a Raspberry Pi 3, and initially I was using no
bootloader.  

However, as my project/time consumer moved on I needed GRUB to keep
things more ARM64 general and to provide various things that align
better with the i386 version of Mach.

When I'm happy with the code, and I've managed to get into the GRUB
coding standards, I'll submit a patch for people to tear to pieces, but
it basically just enables Multiboot2 on ARM64, with the associated
cpu_relocator code that is required.  

With regards to the Multiboot2 specification for ARM64, I'll document
this within the patch, but it's very similar to the MIPS registers at
the moment.

Chris

On Mon, 2020-05-11 at 16:39 +0200, Daniel Kiper wrote:
> Adding Leif and Ard,
> 
> On Sun, May 03, 2020 at 09:17:50PM +0100, Chris Plant via Grub-devel
> wrote:
> > Hello,
> > 
> > I'm fairly new to grub coding, and I'm trying to get multiboot2
> > working
> > on the arm64-efi target for an OS project. However, I'm running up
> > against an issue with a call to grub_file_read from
> > grub_multiboot_load_elf64 around line 170 in multiboot_elf.c.  This
> > causes a synchronous error (esr 0x96000045) which is a Data Abort
> > caused by a translation error in the level 1 table during a write.
> > 
> > At first I thought it was that the load address in the ELF header
> > (this
> > is used as a "target" in the relocator_alloc_chunk_addr) was the
> > issue,
> > but tweaking that around doesn't seem to change any issue.
> > 
> > Does anyone have any experience with the ARM64-EFI target or the
> > multiboot2 code who could help me understand where the issue is?
> 
> First of all, why cannot you use EFI loader for ARM? There is no
> the Multiboot2 specification for ARM...
> 
> Daniel
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


