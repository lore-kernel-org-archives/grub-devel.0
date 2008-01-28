Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJRxT-0004vd-RC
	for mharc-grub-devel@gnu.org; Mon, 28 Jan 2008 06:15:23 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJRxR-0004rx-KB
	for grub-devel@gnu.org; Mon, 28 Jan 2008 06:15:21 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJRxO-0004m6-P4
	for grub-devel@gnu.org; Mon, 28 Jan 2008 06:15:21 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJRxO-0004lg-J4
	for grub-devel@gnu.org; Mon, 28 Jan 2008 06:15:18 -0500
Received: from rv-out-0910.google.com ([209.85.198.186])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JJRxN-0007mo-VN
	for grub-devel@gnu.org; Mon, 28 Jan 2008 06:15:18 -0500
Received: by rv-out-0910.google.com with SMTP id c27so2530968rvf.6
	for <grub-devel@gnu.org>; Mon, 28 Jan 2008 03:15:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=MT/H41HhnF/yC57zxiuwMtmPRPkOb75iN0Zsv3lYHZk=;
	b=P171S1oOBePHRE3CiGLjOQoc/SFYVb9PuRwAD/sK3jxL+YJBjZ98BGxwiO7HvuaqJkqKI96ZQ0Rv/njNZJqf8cmr4q6sbtrEf5h1Fa3718utFttVfgN2SmCbKvFuoB7p2o3VFwzuM1tXyanPRxqWWN0IiHMJLdfCTNRCB7f+C4M=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=o6zq7dA3zNhw93HfXTBO3MkY6lzsIlbn3I8k/FKXEyI5rgPuV4nNCi0LyyMvEUaq9qDg/NszFWvMHL/lThOUML1AfXFTY1r2Wr0VndF00dOmS2aT545fnIJfPgqZMtbzkT6/kTRoyBbu224ZNnplfAoDR1zFtHM8j3f2D/BfKVU=
Received: by 10.141.205.10 with SMTP id h10mr3340575rvq.110.1201518916263;
	Mon, 28 Jan 2008 03:15:16 -0800 (PST)
Received: by 10.141.82.5 with HTTP; Mon, 28 Jan 2008 03:15:16 -0800 (PST)
Message-ID: <ca0f59980801280315l4c49dd41x24f5b7a181aa05b8@mail.gmail.com>
Date: Mon, 28 Jan 2008 19:15:16 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080128104750.GB32702@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <fnfpeb$pdh$1@ger.gmane.org> <20080126172120.GA4119@thorin>
	<ca0f59980801261015s24517b87yfff3e1b95c888729@mail.gmail.com>
	<ca0f59980801280214t41d48bdfs12856ab2da8ac61d@mail.gmail.com>
	<20080128104750.GB32702@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Compiling grub2 on *BSD?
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
X-List-Received-Date: Mon, 28 Jan 2008 11:15:21 -0000

On Jan 28, 2008 6:47 PM, Robert Millan <rmh@aybabtu.com> wrote:
> > > -       movsbl  %dh, %eax
> > > -       movl    %eax, %ss:(DATA_ADDR + GRUB_KERNEL_MACHINE_INSTALL_DOS_PART)
> > > +       // Check for the multiboot signature
> > > +       cmpl    $0x1badb002, %ss:(DATA_ADDR + 0x50)
> > > +       jz      1f
> > [...]
> >
> > if there is no objection, I'd like to check in this patch.
>
> I don't like that you hardcode 0x1badb002.  Could you use the macro from
> multiboot.h ?
>
> Also for the comments, I think /* */ is preferred (at least, it is consistent
> with the rest of GRUB).

fixed.

diff --git a/boot/i386/pc/lnxboot.S b/boot/i386/pc/lnxboot.S
index f1a4ded..6c63af4 100644
--- a/boot/i386/pc/lnxboot.S
+++ b/boot/i386/pc/lnxboot.S
@@ -1,7 +1,7 @@
 /* -*-Asm-*- */
 /*
  *  GRUB  --  GRand Unified Bootloader
- *  Copyright (C) 1999,2000,2001,2002,2005,2006,2007  Free Software
Foundation, Inc.
+ *  Copyright (C) 2007,2008  Free Software Foundation, Inc.
  *
  *  GRUB is free software: you can redistribute it and/or modify
  *  it under the terms of the GNU General Public License as published by
@@ -20,6 +20,7 @@
 #include <grub/boot.h>
 #include <grub/machine/boot.h>
 #include <grub/machine/kernel.h>
+#include <multiboot.h>

         .file   "lnxboot.S"

@@ -36,22 +37,7 @@
         .globl  start, _start

 data_start:
-	pushw	%cs
-	popw	%ds
-	xorl	%eax, %eax
-	xorl	%ebx, %ebx
-	call	data_next
-
-data_next:
-	popw	%bx
-	movw	%cs, %ax
-	shll	$4, %eax
-	leal	0x200 + data_start - data_next(%ebx,%eax), %eax
-	movzbl	setup_sects - data_next(%bx), %ecx
-	shll	$9, %ecx
-	addl	%ecx, %eax
-	movl	%eax, code32_start - data_next(%bx)
-
+	xorl	%ebp, %ebp
 	jmp	linux_next

 	. = data_start + 0x1F1
@@ -76,29 +62,29 @@ boot_flag:
 start:
 _start:

-	jmp linux_code
+	jmp linux_init

-	.ascii	"HdrS"			// Header signature
-	.word	0x0203			// Header version number
+	.ascii	"HdrS"			/* Header signature  */
+	.word	0x0203			/* Header version number  */

 realmode_swtch:
-	.word	0, 0			// default_switch, SETUPSEG
+	.word	0, 0			/* default_switch, SETUPSEG  */
 start_sys_seg:
-	.word	0x1000			// obsolete
+	.word	0x1000			/* Obsolete  */
 version_ptr:
-	.word	0			// version string ptr
+	.word	0			/* Version string ptr  */
 type_of_loader:
-	.byte	0			// Filled in by boot loader
+	.byte	0			/* Filled in by boot loader  */
 loadflags:
-	.byte	1			// Please load high
+	.byte	1			/* Please load high  */
 setup_move_size:
-	.word	0			// Unused
+	.word	0			/* Unused  */
 code32_start:
-	.long	0x100000		// 32-bit start address
+	.long	0x100000		/* 32-bit start address  */
 ramdisk_image:
-	.long	0			// Loaded ramdisk image address
+	.long	0			/* Loaded ramdisk image address  */
 ramdisk_size:
-	.long	0			// Size of loaded ramdisk
+	.long	0			/* Size of loaded ramdisk  */
 bootsect_kludge:
 	.word	0, 0
 heap_end_ptr:
@@ -106,27 +92,27 @@ heap_end_ptr:
 pad1:
 	.word	0
 cmd_line_ptr:
-	.long	0			// Command line
+	.long	0			/* Command line  */
 ramdisk_max:
-	.long	0xffffffff		// Highest allowed ramdisk address
+	.long	0xffffffff		/* Highest allowed ramdisk address  */

 gdt:
-	.long	0, 0, 0, 0		// Must be zero
-	.word	0xffff			// 64 K segment size
+	.long	0, 0, 0, 0		/* Must be zero  */
+	.word	0xffff			/* 64 K segment size  */
 gdt_src1:
-	.byte	0, 0 ,0			// Low 24 bits of source addy
-	.byte	0x93			// Access rights
-	.byte	0			// Extended access rights
+	.byte	0, 0 ,0			/* Low 24 bits of source addy  */
+	.byte	0x93			/* Access rights  */
+	.byte	0			/* Extended access rights  */
 gdt_src2:
-	.byte	0			// High 8 bits of source addy
-	.word	0xffff			// 64 K segment size
+	.byte	0			/* High 8 bits of source addy  */
+	.word	0xffff			/* 64 K segment size  */
 gdt_dst1:
-	.byte	0, 0, 0			// Low 24 bits of target addy
-	.byte	0x93			// Access rights
-	.byte	0			// Extended access rights
+	.byte	0, 0, 0			/* Low 24 bits of target addy  */
+	.byte	0x93			/* Access rights  */
+	.byte	0			/* Extended access rights  */
 gdt_dst2:
-	.byte	0			// High 8 bits of source addy
-	.long	0, 0, 0, 0		// More space for the BIOS
+	.byte	0			/* High 8 bits of source addy  */
+	.long	0, 0, 0, 0		/* More space for the BIOS  */

 reg_edx:
 	.byte	0x80,0,0xFF,0xFF
@@ -134,9 +120,10 @@ reg_edx:
 data_leng:
 	.long	0

-linux_code:
+linux_init:

 	movw	%cs:(reg_edx - start), %dx
+	movl	%cs:(code32_start - start), %ebp

 linux_next:

@@ -150,7 +137,7 @@ normalize:
 	addw	%bx, %ax
 	pushw	%ax
 	pushw	$(real_code - start)
-	lret				// jump to real_code
+	lret				/* Jump to real_code  */

 real_code:
 	subw	$0x20, %ax
@@ -158,16 +145,13 @@ real_code:
 	movw	(setup_sects - data_start), %cx
 	shlw	$7, %cx

-	// Setup stack
+	/* Setup stack  */

 	xorw	%si, %si
 	movw	%si, %ss
 	movw	$(CODE_ADDR), %sp

-	pushl	%esi
-	pushl	%edi
-
-	// Move itself to 0:CODE_ADDR
+	/* Move itself to 0:CODE_ADDR  */

 	cld
 	movw	%cs, %ax
@@ -183,41 +167,55 @@ real_code:

 real_code_2:

-	pushw	%es
-	popw	%ds
-
-	movl	(ramdisk_image - start), %esi
-	or	%esi, %esi
+	xchgl	%ebp, %esi
+	orl	%esi, %esi
 	jnz	1f
-	movl	(code32_start - start), %esi
+	movw	%ds, %si
+	shll	$4, %esi
+	addl	%ebp, %esi
 1:

+	pushw	%es
+	popw	%ds
+
 	movl	$0x200, %ecx
 	addl	%ecx, %esi
 	movl	$DATA_ADDR, %edi

 	call	move_memory

-	movsbl	%dh, %eax
-	movl	%eax, %ss:(DATA_ADDR + GRUB_KERNEL_MACHINE_INSTALL_DOS_PART)
+	/* Check for multiboot signature  */
+	cmpl	$MULTIBOOT_MAGIC, %ss:(DATA_ADDR + 0x50)
+	jz	1f

-	movsbl	(reg_edx + 2 - start), %eax
-	movl	%eax, %ss:(DATA_ADDR + GRUB_KERNEL_MACHINE_INSTALL_BSD_PART)
+	movl	(ramdisk_image - start), %esi
+	movl	(ramdisk_size - start), %ecx
+	movl	$(DATA_ADDR - 0x200), %edi
+	jmp	2f
+
+1:

 	movl	%ss:(DATA_ADDR + GRUB_KERNEL_MACHINE_COMPRESSED_SIZE), %ecx
 	addl	$(GRUB_KERNEL_MACHINE_RAW_SIZE - 0x200), %ecx

+2:
 	call	move_memory

-	popl	%edi
-	popl	%esi
+	movsbl	%dh, %eax
+	movl	%eax, %ss:(DATA_ADDR + GRUB_KERNEL_MACHINE_INSTALL_DOS_PART)
+
+	movsbl	(reg_edx + 2 - start), %eax
+	movl	%eax, %ss:(DATA_ADDR + GRUB_KERNEL_MACHINE_INSTALL_BSD_PART)

 	ljmp	$(DATA_ADDR >> 4), $0

-// Parameters:
-//   esi: source address
-//   edi: target address
-//   ecx: number of bytes
+/*
+ * Parameters:
+ *   esi: source address
+ *   edi: target address
+ *   ecx: number of bytes
+ */
+
 move_memory:
 	incl	%ecx
 	andb	$0xFE, %cl
@@ -261,8 +259,8 @@ move_memory:

 2:

-	leal	(%esi, %eax), %esi
-	leal	(%edi, %eax), %edi
+	addl	%eax, %esi
+	addl	%eax, %edi
 	subl	%eax, %ecx
 	jnz	1b

@@ -270,8 +268,11 @@ move_memory:
 	popw	%dx
 	ret

-// Parameters:
-//   si: message
+/*
+ * Parameters:
+ *   si: message
+ */
+
 fail:
 	movb	$0x0e, %ah
 	xorw	%bx, %bx


-- 
Bean


