Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I2Jku-0002hh-8M
	for mharc-grub-devel@gnu.org; Sun, 24 Jun 2007 00:31:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I2Jks-0002gB-9I
	for grub-devel@gnu.org; Sun, 24 Jun 2007 00:31:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I2Jkq-0002eR-D4
	for grub-devel@gnu.org; Sun, 24 Jun 2007 00:31:17 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I2Jkq-0002eO-AT
	for grub-devel@gnu.org; Sun, 24 Jun 2007 00:31:16 -0400
Received: from ug-out-1314.google.com ([66.249.92.171])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.roman@gmail.com>) id 1I2Jkp-0008Jw-Tj
	for grub-devel@gnu.org; Sun, 24 Jun 2007 00:31:16 -0400
Received: by ug-out-1314.google.com with SMTP id 34so1210897ugf
	for <grub-devel@gnu.org>; Sat, 23 Jun 2007 21:31:14 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=OzrPIJvcPBDMo3PLNby5DZSw0ERlIwSO4BmlmoDfDyGsYb8CT148aNa/nvTM5vESNEFux+3E9H1IWdV159MABmhVc3aWrqWUKRrGRG1Y3ovlioRZgBMx1c31vA7Hg6jW1TsXPYEb90yuCDC4DOv2sIjzesbRqNfPcfe9BD+QzcI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=FodWHJMUcPNRzYB0xc26KZ+DEzsGMifuGufQLS1nZTq8OftHOOJMwdDNgInZU6XDfdBDZJoDRiX64pl1XizhDbAU5H3Ckb1R3qMA8dAeesjlmtgjlREFY9qyU+T6+rGlATERsYoxGoqrvWlBMnkM8yILBvMEQc4XfsdsaL785cc=
Received: by 10.78.56.19 with SMTP id e19mr2094550hua.1182659474042;
	Sat, 23 Jun 2007 21:31:14 -0700 (PDT)
Received: by 10.78.197.16 with HTTP; Sat, 23 Jun 2007 21:31:14 -0700 (PDT)
Message-ID: <8c0c43de0706232131t48e63e45jf99963529a2f2304@mail.gmail.com>
Date: Sun, 24 Jun 2007 00:31:14 -0400
From: "Alex Roman" <alex.roman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Loading boot image retrieved from CD-ROM
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 24 Jun 2007 04:31:18 -0000

Hello,

As you may recall, I'm working on the Google Summer of Code project to
enable GRUB2 to boot off CDs.

I can now read boot images from CDs using int 13h BIOS calls :) And
I've confirmed I'm actually reading the ISOLINUX image because I can
perform some manual disassembly and it matches what I see in the
ISOLINUX source code :)

The problem is now booting them. From what I've gathered from the
specs, I'm supposed to load the bootable image at address 0x7c00,
clear the segments (-code segment) and perform a long jump (to set the
code segment) at address 0x7c00 using segment 0x7c0 and offset 0x0.

Now, I can't read the bootable image directly at 0x7c00, so what I do
is I read it in GRUB_MEMORY_MACHINE_SCRATCH_ADDR + a small offset I
use for some structures. Then I have a function in startup.S which
will copy from that address, into 0x7c00 and then start executing the
image.

The problem is that QEMU freezes when I call the asm function. Was
wondering if anyone could take a quick look at the function to see if
I'm doing anything wrong, or if someone could suggest how to best
debug this issue...

Thanks in advance!

Here is the function:

--start--
/*
 *  void grub_eltorito_boot (int drive, void *buf, int size)
 *
 *  This starts an eltorito boot image from 0:7c00h
 */

FUNCTION(grub_eltorito_boot)
	pushl	%eax
    pushl   %edx
    pushl   %ecx

	call	EXT_C(grub_dl_unload_all)

	/* set up to pass boot drive */
	popl	%edx

    /* address in %ebx */
    popl    %ebx

    /* count in %ecx */
    popl    %ecx

    /* must move image to 0x07c0:0 */
    movw    $0x07c0,  %ax
    movw    %ax, %es
    xorw    %ax, %ax
    movw    %ax, %di

    pushl   %ebx

    /* offset to move from in  %si */
    andw    $0xf, %bx
    movw    %bx, %si

    /* segment to move from in %ds */
    popl    %ebx
    shrl    $4, %ebx
    movw    %bx, %ds

    /* move image */
    rep
    movsb


	/* Turn off Gate A20 */
	xorl	%eax, %eax
	call	EXT_C(grub_gate_a20)
	
	call	prot_to_real
	.code16
    xorw    %ax, %ax
    movw    %ax, %ds
    movw    %ax, %es
    movw    %ax, %fs
    movw    %ax, %gs
    movw    %ax, %ss
    ljmp    $0x07c0,$0
	.code32
--end--


-- 
Alex Roman <alex.roman@gmail.com>


