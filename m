Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JHkqw-000623-F9
	for mharc-grub-devel@gnu.org; Wed, 23 Jan 2008 14:01:38 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JHkqu-00061M-QM
	for grub-devel@gnu.org; Wed, 23 Jan 2008 14:01:36 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JHkqu-00060y-7h
	for grub-devel@gnu.org; Wed, 23 Jan 2008 14:01:36 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JHkqu-00060t-2N
	for grub-devel@gnu.org; Wed, 23 Jan 2008 14:01:36 -0500
Received: from rv-out-0910.google.com ([209.85.198.190])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JHkqt-0004bX-GC
	for grub-devel@gnu.org; Wed, 23 Jan 2008 14:01:35 -0500
Received: by rv-out-0910.google.com with SMTP id c27so4169996rvf.6
	for <grub-devel@gnu.org>; Wed, 23 Jan 2008 11:01:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=Qbr7fPqVRIeq3xYxLeJlLtNLMK9dV2l0CNOZqhc83yc=;
	b=nRbBXKDHaQ5ENE5CttECbY9buy3ps/dZqYbdqh94RWpV+fVbGevFMZ4S8rStB8ehk5iwoMRwiAh9bCFXdmhrcpKo7BwkKuLj5VjGjSWKV7NHA5ryMqGClIYQUH+ktIQUA44UNR07U2DTzCxXDoShTykqrjSWgMedlRe9GF+0zi4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=Dgn0/ELTHauFjx2NpFvfpanK9F/q+0q37Nv8SK3TTmfXknkJY4QZUUvghypAeJs5+iDnPvY4PFtKiAeIe82VKCpk/Z5D7qUqzS9AmqsCsajvaZ9ow1rZUE2Vy4FFBXAcEstI+p3+CtpSfL8TuebZ2zeEtIymbkspPlJWXA3rKtk=
Received: by 10.141.209.9 with SMTP id l9mr6571319rvq.288.1201114893835;
	Wed, 23 Jan 2008 11:01:33 -0800 (PST)
Received: by 10.141.82.5 with HTTP; Wed, 23 Jan 2008 11:01:33 -0800 (PST)
Message-ID: <ca0f59980801231101k146c19e8g3a305a20f6b630a2@mail.gmail.com>
Date: Thu, 24 Jan 2008 03:01:33 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <ca0f59980801230818r7978a084o8c75de8ff6269795@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980712290105m2565457dx56ce59b5debfeedb@mail.gmail.com>
	<20071230134824.GB21397@thorin> <20080120232435.GB16365@thorin>
	<ca0f59980801212025l719a6f00rff20417ba3022328@mail.gmail.com>
	<20080122135757.GA11484@thorin> <873asoudkm.fsf@xs4all.nl>
	<ca0f59980801230818r7978a084o8c75de8ff6269795@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] memdisk plus lnxboot extension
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
X-List-Received-Date: Wed, 23 Jan 2008 19:01:37 -0000

On Jan 24, 2008 12:18 AM, Bean <bean123ch@gmail.com> wrote:
> On Jan 23, 2008 4:54 PM, Marco Gerards <mgerards@xs4all.nl> wrote:
> > When is this feature useful?  Can you give an example?  More features
> > can mean more bugs, more maintainance work, etc.  If the feature is
> > not worthwhile for more than one person, I am not sure if it should be
> > included.  Perhaps a better explaination of the problem to solve,
> > instead of what the patch does might help here.
>
> the most important usage of external initrd is to overcome the size
> limit of core.img.

this is the new patch, now no need to modify grub-mkimage, use cat
just as before.


	* boot/i386/pc/lnxboot.S (data_start) : Simplify code.
	(real_code_2) : Set grub_memdisk_image_addr using initrd address.

	* include/grub/i386/pc/kernel.h : New constant
	GRUB_KENRL_MACHINE_MEMDISK_IMAGE_ADDR.
	New variable grub_memdisk_image_addr.

	* kern/i386/pc/init.c (grub_arch_memdisk_addr) : Use
	grub_memdisk_image_addr if it isn't zero.

	* kern/i386/pc/startup.S : New variable grub_memdisk_image_addr.

diff --git a/boot/i386/pc/lnxboot.S b/boot/i386/pc/lnxboot.S
index f1a4ded..25554d7 100644
--- a/boot/i386/pc/lnxboot.S
+++ b/boot/i386/pc/lnxboot.S
@@ -36,22 +36,7 @@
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
@@ -76,7 +61,7 @@ boot_flag:
 start:
 _start:

-	jmp linux_code
+	jmp linux_init

 	.ascii	"HdrS"			// Header signature
 	.word	0x0203			// Header version number
@@ -134,9 +119,10 @@ reg_edx:
 data_leng:
 	.long	0

-linux_code:
+linux_init:

 	movw	%cs:(reg_edx - start), %dx
+	movl	%cs:(code32_start - start), %ebp

 linux_next:

@@ -164,9 +150,6 @@ real_code:
 	movw	%si, %ss
 	movw	$(CODE_ADDR), %sp

-	pushl	%esi
-	pushl	%edi
-
 	// Move itself to 0:CODE_ADDR

 	cld
@@ -183,34 +166,53 @@ real_code:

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
+	// Check for the multiboot signature
+	cmpl	$0x1badb002, %ss:(DATA_ADDR + 0x50)
+	jz	1f

-	movsbl	(reg_edx + 2 - start), %eax
-	movl	%eax, %ss:(DATA_ADDR + GRUB_KERNEL_MACHINE_INSTALL_BSD_PART)
+	movl	(ramdisk_image - start), %esi
+	movl	(ramdisk_size - start), %ecx
+	movl	$(DATA_ADDR - 0x200), %edi
+	jmp	2f
+
+1:
+	movl	(ramdisk_size - start), %eax
+	or	%eax, %eax
+	jz	1f
+
+	movl	%eax, %ss:(DATA_ADDR + GRUB_KERNEL_MACHINE_MEMDISK_IMAGE_SIZE)
+	movl	(ramdisk_image - start), %eax
+	movl	%eax, %ss:(DATA_ADDR + GRUB_KERNEL_MACHINE_MEMDISK_IMAGE_ADDR)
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

@@ -261,8 +263,8 @@ move_memory:

 2:

-	leal	(%esi, %eax), %esi
-	leal	(%edi, %eax), %edi
+	addl	%eax, %esi
+	addl	%eax, %edi
 	subl	%eax, %ecx
 	jnz	1b

diff --git a/include/grub/i386/pc/kernel.h b/include/grub/i386/pc/kernel.h
index ca16df7..f5d8438 100644
--- a/include/grub/i386/pc/kernel.h
+++ b/include/grub/i386/pc/kernel.h
@@ -37,8 +37,11 @@
 /* The offset of GRUB_MEMDISK_IMAGE_SIZE.  */
 #define GRUB_KERNEL_MACHINE_MEMDISK_IMAGE_SIZE	0x1c

+/* The offset of GRUB_MEMDISK_IMAGE_ADDR.  */
+#define GRUB_KERNEL_MACHINE_MEMDISK_IMAGE_ADDR	0x20
+
 /* The offset of GRUB_PREFIX.  */
-#define GRUB_KERNEL_MACHINE_PREFIX		0x20
+#define GRUB_KERNEL_MACHINE_PREFIX		0x24

 /* End of the data section. */
 #define GRUB_KERNEL_MACHINE_DATA_END		0x50
@@ -66,6 +69,9 @@ extern grub_int32_t grub_install_bsd_part;
 /* The size of memory disk image, if present.  */
 extern grub_int32_t grub_memdisk_image_size;

+/* The address of memory disk image, if present.  */
+extern grub_int32_t grub_memdisk_image_addr;
+
 /* The prefix which points to the directory where GRUB modules and its
    configuration file are located.  */
 extern char grub_prefix[];
diff --git a/kern/i386/pc/init.c b/kern/i386/pc/init.c
index 0cf81d7..af6deda 100644
--- a/kern/i386/pc/init.c
+++ b/kern/i386/pc/init.c
@@ -253,9 +253,10 @@ grub_arch_modules_addr (void)
 grub_addr_t
 grub_arch_memdisk_addr (void)
 {
-  return GRUB_MEMORY_MACHINE_DECOMPRESSION_ADDR
+  return (grub_memdisk_image_addr) ? grub_memdisk_image_addr :
+    (GRUB_MEMORY_MACHINE_DECOMPRESSION_ADDR
     + (grub_kernel_image_size - GRUB_KERNEL_MACHINE_RAW_SIZE)
-    + grub_total_module_size;
+    + grub_total_module_size);
 }

 /* Return the size of the memdisk image.  */
diff --git a/kern/i386/pc/startup.S b/kern/i386/pc/startup.S
index e4101a6..5dd2e67 100644
--- a/kern/i386/pc/startup.S
+++ b/kern/i386/pc/startup.S
@@ -97,6 +97,8 @@ VARIABLE(grub_install_bsd_part)
 	.long	0xFFFFFFFF
 VARIABLE(grub_memdisk_image_size)
 	.long	0
+VARIABLE(grub_memdisk_image_addr)
+	.long	0
 VARIABLE(grub_prefix)
 	/* to be filled by grub-mkimage */



-- 
Bean


