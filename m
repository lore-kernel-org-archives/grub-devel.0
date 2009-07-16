Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MRTs6-0007Xv-Rb
	for mharc-grub-devel@gnu.org; Thu, 16 Jul 2009 12:31:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MRTs3-0007VX-W9
	for grub-devel@gnu.org; Thu, 16 Jul 2009 12:31:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MRTrz-0007Qy-4k
	for grub-devel@gnu.org; Thu, 16 Jul 2009 12:31:47 -0400
Received: from [199.232.76.173] (port=39744 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MRTry-0007Qq-W1
	for grub-devel@gnu.org; Thu, 16 Jul 2009 12:31:43 -0400
Received: from mail-ew0-f217.google.com ([209.85.219.217]:42110)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MRTry-0000ke-Fj
	for grub-devel@gnu.org; Thu, 16 Jul 2009 12:31:43 -0400
Received: by ewy17 with SMTP id 17so118186ewy.42
	for <grub-devel@gnu.org>; Thu, 16 Jul 2009 09:31:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=AeAGK0Jbp0brbhLWJVCWoSI71oErnF3M5GDWtpyuJz8=;
	b=c3tCa++IG9Ln4BQFT4lcTuivTHBNkCVJbIKKMK1ZuWpq79wROcZHW6uxhHdH8B/zxD
	7HKydH4wBu4hGIDuTdiKWa3or0Mk9U5ww+7GfTfCN1DHrmfN7Ci/8f/Lxg0jCyi/M9j6
	fNXx6GeQv1nllYAqiFYgWW0gmbF2zHJfcUr/A=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=BfkdgaboTsOc5JEO3YNjttSR+D8Q2Nh8clBN4KgDg+JsgIUo4gWzctqOonKBxmqnxq
	SHIiNy2MzCzWqPT9dnIV+2Pwqz2xJEFCM0VNIcjUB8MkHylv7h1yhnoiO2QFC3N9KdD/
	Q1XXpzgoXZDSf+vlFIjuwJzYmOqPSWxopZmWw=
MIME-Version: 1.0
Received: by 10.210.57.3 with SMTP id f3mr11148122eba.91.1247761900456; Thu, 
	16 Jul 2009 09:31:40 -0700 (PDT)
In-Reply-To: <20090716034703.29978.94862.stgit@ct.roinet.com>
References: <20090716034703.29978.94862.stgit@ct.roinet.com>
Date: Thu, 16 Jul 2009 18:31:37 +0200
Message-ID: <d7ead6de0907160931v14c23a39xa75a7554091a9148@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH 1/2] RFT: Eliminate Apple specific code from 
	boot/i386/pc/boot.S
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
X-List-Received-Date: Thu, 16 Jul 2009 16:31:48 -0000

On Thu, Jul 16, 2009 at 5:47 AM, Pavel Roskin<proski@gnu.org> wrote:
> ChangeLog:
>
> =A0 =A0 =A0 =A0* boot/i386/pc/boot.S: Remove all code dependent on APPLE_=
CC.
> =A0 =A0 =A0 =A0Use local labels starting with "L_" so that Apple assemble=
r
> =A0 =A0 =A0 =A0would know they are local.
You have really a lot of patches. It's undoubtly a good thing but
since I was on vacation I lost a track a bit. For casual viewers I
suppose it's even worse. Perhaps you could create a git repository
which would hold all patches you haven't committed yet, one per
branch? It will make a much better overview. Bean created a mirror on
github. Perhaps we can use it as a tool to have an easily-viewable
list of all unmerged patches and prevent patches from get lost. I know
it's really unfortunate that I come up with a proposition of using
such system for a relatively small project like grub. Alternatively we
may want to formulate rules which would prevent future developpement
deadlocks.
> ---
> =A0boot/i386/pc/boot.S | =A0110 +++++++++++++++--------------------------=
----------
> =A01 files changed, 32 insertions(+), 78 deletions(-)
>
> diff --git a/boot/i386/pc/boot.S b/boot/i386/pc/boot.S
> index 1fb5f74..8a8f6c7 100644
> --- a/boot/i386/pc/boot.S
> +++ b/boot/i386/pc/boot.S
> @@ -30,11 +30,7 @@
> =A0#define ABS(x) (x-_start+0x7c00)
>
> =A0 =A0 =A0 =A0/* Print message string */
> -#ifdef APPLE_CC
> -#define MSG(x) x ## _abs =3D ABS(x); movw $x ## _abs, %si; call message
> -#else
> -#define MSG(x) movw $ABS(x), %si; call message
> -#endif
> +#define MSG(x) movw $ABS(x), %si; call L_message
>
> =A0 =A0 =A0 =A0.file =A0 "boot.S"
>
> @@ -56,7 +52,7 @@ start:
> =A0 =A0 =A0 =A0 * parameter block.
> =A0 =A0 =A0 =A0 */
>
> - =A0 =A0 =A0 jmp =A0 =A0 after_BPB
> + =A0 =A0 =A0 jmp =A0 =A0 L_after_BPB
> =A0 =A0 =A0 =A0nop =A0 =A0 /* do I care about this ??? */
>
> =A0 =A0 =A0 =A0/*
> @@ -104,7 +100,7 @@ boot_drive:
> =A0 =A0 =A0 =A0.byte 0xff =A0 =A0 =A0/* the disk to load kernel from */
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0/* 0xff means use the boot=
 drive */
>
> -after_BPB:
> +L_after_BPB:
>
> =A0/* general setup */
> =A0 =A0 =A0 =A0cli =A0 =A0 =A0 =A0 =A0 =A0 /* we're not safe here! */
> @@ -129,12 +125,7 @@ boot_drive_check:
> =A0 =A0 =A0 =A0 * ljmp to the next instruction because some bogus BIOSes
> =A0 =A0 =A0 =A0 * jump to 07C0:0000 instead of 0000:7C00.
> =A0 =A0 =A0 =A0 */
> -#ifdef APPLE_CC
> - =A0 =A0 =A0 real_start_abs =3D ABS(real_start)
> - =A0 =A0 =A0 ljmp =A0 =A0$0, $(real_start_abs)
> -#else
> =A0 =A0 =A0 =A0ljmp =A0 =A0$0, $ABS(real_start)
> -#endif
>
> =A0real_start:
>
> @@ -151,12 +142,7 @@ real_start:
> =A0 =A0 =A0 =A0/*
> =A0 =A0 =A0 =A0 * =A0Check if we have a forced disk reference here
> =A0 =A0 =A0 =A0 */
> -#ifdef APPLE_CC
> - =A0 =A0 =A0 boot_drive_abs =3D ABS (boot_drive)
> - =A0 =A0 =A0 movb =A0 =A0boot_drive_abs, %al
> -#else
> =A0 =A0 =A0 =A0movb =A0 ABS(boot_drive), %al
> -#endif
> =A0 =A0 =A0 =A0cmpb =A0 =A0$0xff, %al
> =A0 =A0 =A0 =A0je =A0 =A0 =A01f
> =A0 =A0 =A0 =A0movb =A0 =A0%al, %dl
> @@ -168,16 +154,11 @@ real_start:
> =A0 =A0 =A0 =A0MSG(notification_string)
>
> =A0 =A0 =A0 =A0/* set %si to the disk address packet */
> -#ifdef APPLE_CC
> - =A0 =A0 =A0 disk_address_packet_abs =3D ABS (disk_address_packet)
> - =A0 =A0 =A0 movw =A0 =A0$disk_address_packet_abs, %si
> -#else
> =A0 =A0 =A0 =A0movw =A0 =A0$ABS(disk_address_packet), %si
> -#endif
>
> =A0 =A0 =A0 =A0/* do not probe LBA if the drive is a floppy */
> =A0 =A0 =A0 =A0testb =A0 $GRUB_BOOT_MACHINE_BIOS_HD_FLAG, %dl
> - =A0 =A0 =A0 jz =A0 =A0 =A0chs_mode
> + =A0 =A0 =A0 jz =A0 =A0 =A0L_chs_mode
>
> =A0 =A0 =A0 =A0/* check if LBA is supported */
> =A0 =A0 =A0 =A0movb =A0 =A0$0x41, %ah
> @@ -192,12 +173,12 @@ real_start:
> =A0 =A0 =A0 =A0pushw =A0 %dx
>
> =A0 =A0 =A0 =A0/* use CHS if fails */
> - =A0 =A0 =A0 jc =A0 =A0 =A0chs_mode
> + =A0 =A0 =A0 jc =A0 =A0 =A0L_chs_mode
> =A0 =A0 =A0 =A0cmpw =A0 =A0$0xaa55, %bx
> - =A0 =A0 =A0 jne =A0 =A0 chs_mode
> + =A0 =A0 =A0 jne =A0 =A0 L_chs_mode
>
> =A0 =A0 =A0 =A0andw =A0 =A0$1, %cx
> - =A0 =A0 =A0 jz =A0 =A0 =A0chs_mode
> + =A0 =A0 =A0 jz =A0 =A0 =A0L_chs_mode
>
> =A0lba_mode:
> =A0 =A0 =A0 =A0xorw =A0 =A0%ax, %ax
> @@ -214,18 +195,10 @@ lba_mode:
> =A0 =A0 =A0 =A0movw =A0 =A0$0x0010, (%si)
>
> =A0 =A0 =A0 =A0/* the absolute address */
> -#ifdef APPLE_CC
> - =A0 =A0 =A0 kernel_sector_abs =3D ABS (kernel_sector)
> - =A0 =A0 =A0 movl =A0 =A0(kernel_sector_abs), %ebx
> - =A0 =A0 =A0 movl =A0 =A0%ebx, 8(%si)
> - =A0 =A0 =A0 movl =A0 =A0(kernel_sector_abs + 4), %ebx
> - =A0 =A0 =A0 movl =A0 =A0%ebx, 12(%si)
> -#else
> =A0 =A0 =A0 =A0movl =A0 =A0ABS(kernel_sector), %ebx
> =A0 =A0 =A0 =A0movl =A0 =A0%ebx, 8(%si)
> =A0 =A0 =A0 =A0movl =A0 =A0ABS(kernel_sector + 4), %ebx
> =A0 =A0 =A0 =A0movl =A0 =A0%ebx, 12(%si)
> -#endif
>
> =A0 =A0 =A0 =A0/* the segment of buffer address */
> =A0 =A0 =A0 =A0movw =A0 =A0$GRUB_BOOT_MACHINE_BUFFER_SEG, 6(%si)
> @@ -243,30 +216,30 @@ lba_mode:
> =A0 =A0 =A0 =A0int =A0 =A0 $0x13
>
> =A0 =A0 =A0 =A0/* LBA read is not supported, so fallback to CHS. =A0*/
> - =A0 =A0 =A0 jc =A0 =A0 =A0chs_mode
> + =A0 =A0 =A0 jc =A0 =A0 =A0L_chs_mode
>
> =A0 =A0 =A0 =A0movw =A0 =A0$GRUB_BOOT_MACHINE_BUFFER_SEG, %bx
> - =A0 =A0 =A0 jmp =A0 =A0 copy_buffer
> + =A0 =A0 =A0 jmp =A0 =A0 L_copy_buffer
>
> -chs_mode:
> +L_chs_mode:
> =A0 =A0 =A0 =A0/*
> =A0 =A0 =A0 =A0 * =A0Determine the hard disk geometry from the BIOS!
> =A0 =A0 =A0 =A0 * =A0We do this first, so that LS-120 IDE floppies work c=
orrectly.
> =A0 =A0 =A0 =A0 */
> =A0 =A0 =A0 =A0movb =A0 =A0$8, %ah
> =A0 =A0 =A0 =A0int =A0 =A0 $0x13
> - =A0 =A0 =A0 jnc =A0 =A0 final_init
> + =A0 =A0 =A0 jnc =A0 =A0 L_final_init
>
> =A0 =A0 =A0 =A0/*
> =A0 =A0 =A0 =A0 * =A0The call failed, so maybe use the floppy probe inste=
ad.
> =A0 =A0 =A0 =A0 */
> =A0 =A0 =A0 =A0testb =A0 $GRUB_BOOT_MACHINE_BIOS_HD_FLAG, %dl
> - =A0 =A0 =A0 jz =A0 =A0 =A0floppy_probe
> + =A0 =A0 =A0 jz =A0 =A0 =A0L_floppy_probe
>
> =A0 =A0 =A0 =A0/* Nope, we definitely have a hard disk, and we're screwed=
. */
> - =A0 =A0 =A0 jmp =A0 =A0 hd_probe_error
> + =A0 =A0 =A0 jmp =A0 =A0 L_hd_probe_error
>
> -final_init:
> +L_final_init:
> =A0 =A0 =A0 =A0/* set the mode to zero */
> =A0 =A0 =A0 =A0movzbl =A0%dh, %eax
> =A0 =A0 =A0 =A0movb =A0 =A0%ah, -1(%si)
> @@ -292,22 +265,13 @@ final_init:
>
> =A0setup_sectors:
> =A0 =A0 =A0 =A0/* load logical sector start (top half) */
> -#ifdef APPLE_CC
> - =A0 =A0 =A0 kernel_sector_abs =3D ABS (kernel_sector)
> - =A0 =A0 =A0 movl =A0 =A0(kernel_sector_abs + 4), %eax
> -#else
> =A0 =A0 =A0 =A0movl =A0 =A0ABS(kernel_sector + 4), %eax
> -#endif
>
> =A0 =A0 =A0 =A0orl =A0 =A0 %eax, %eax
> - =A0 =A0 =A0 jnz =A0 =A0 geometry_error
> + =A0 =A0 =A0 jnz =A0 =A0 L_geometry_error
>
> =A0 =A0 =A0 =A0/* load logical sector start (bottom half) */
> -#ifdef APPLE_CC
> - =A0 =A0 =A0 movl =A0 =A0(kernel_sector_abs), %eax
> -#else
> =A0 =A0 =A0 =A0movl =A0 =A0ABS(kernel_sector), %eax
> -#endif
>
> =A0 =A0 =A0 =A0/* zero %edx */
> =A0 =A0 =A0 =A0xorl =A0 =A0%edx, %edx
> @@ -323,7 +287,7 @@ setup_sectors:
>
> =A0 =A0 =A0 =A0/* do we need too many cylinders? */
> =A0 =A0 =A0 =A0cmpw =A0 =A08(%si), %ax
> - =A0 =A0 =A0 jge =A0 =A0 geometry_error
> + =A0 =A0 =A0 jge =A0 =A0 L_geometry_error
>
> =A0 =A0 =A0 =A0/* normalize sector start (1-based) */
> =A0 =A0 =A0 =A0incb =A0 =A0%cl
> @@ -365,11 +329,11 @@ setup_sectors:
> =A0 =A0 =A0 =A0movw =A0 =A0$0x0201, %ax =A0 =A0/* function 2 */
> =A0 =A0 =A0 =A0int =A0 =A0 $0x13
>
> - =A0 =A0 =A0 jc =A0 =A0 =A0read_error
> + =A0 =A0 =A0 jc =A0 =A0 =A0L_read_error
>
> =A0 =A0 =A0 =A0movw =A0 =A0%es, %bx
>
> -copy_buffer:
> +L_copy_buffer:
> =A0 =A0 =A0 =A0/*
> =A0 =A0 =A0 =A0 * We need to save %cx and %si because the startup code in
> =A0 =A0 =A0 =A0 * kernel uses them without initializing them.
> @@ -392,42 +356,37 @@ copy_buffer:
> =A0 =A0 =A0 =A0popa
>
> =A0 =A0 =A0 =A0/* boot kernel */
> -#ifdef APPLE_CC
> - =A0 =A0 =A0 kernel_address_abs =3D ABS (kernel_address)
> - =A0 =A0 =A0 jmp =A0 =A0 *(kernel_address_abs)
> -#else
> =A0 =A0 =A0 =A0jmp =A0 =A0 *(kernel_address)
> -#endif
>
> =A0/* END OF MAIN LOOP */
>
> =A0/*
> =A0* BIOS Geometry translation error (past the end of the disk geometry!)=
.
> =A0*/
> -geometry_error:
> +L_geometry_error:
> =A0 =A0 =A0 =A0MSG(geometry_error_string)
> - =A0 =A0 =A0 jmp =A0 =A0 general_error
> + =A0 =A0 =A0 jmp =A0 =A0 L_general_error
>
> =A0/*
> =A0* Disk probe failure.
> =A0*/
> -hd_probe_error:
> +L_hd_probe_error:
> =A0 =A0 =A0 =A0MSG(hd_probe_error_string)
> - =A0 =A0 =A0 jmp =A0 =A0 general_error
> + =A0 =A0 =A0 jmp =A0 =A0 L_general_error
>
> =A0/*
> =A0* Read error on the disk.
> =A0*/
> -read_error:
> +L_read_error:
> =A0 =A0 =A0 =A0MSG(read_error_string)
>
> -general_error:
> +L_general_error:
> =A0 =A0 =A0 =A0MSG(general_error_string)
>
> =A0/* go here when you need to stop the machine hard after an error condi=
tion */
> =A0 =A0 =A0 =A0 /* tell the BIOS a boot failure, which may result in no e=
ffect */
> =A0 =A0 =A0 =A0 int =A0 =A0$0x18
> -stop: =A0jmp =A0 =A0 stop
> +L_stop: =A0 =A0 =A0 =A0jmp =A0 =A0 L_stop
>
> =A0notification_string: =A0 .asciz "GRUB "
> =A0geometry_error_string: .asciz "Geom"
> @@ -450,7 +409,7 @@ general_error_string: =A0 =A0 =A0 .asciz " Error\r\n"
> =A0 =A0 =A0 =A0movw =A0 =A0$0x0001, %bx
> =A0 =A0 =A0 =A0movb =A0 =A0$0xe, %ah
> =A0 =A0 =A0 =A0int =A0 =A0 $0x10 =A0 =A0 =A0 =A0 =A0 /* display a byte */
> -message:
> +L_message:
> =A0 =A0 =A0 =A0lodsb
> =A0 =A0 =A0 =A0cmpb =A0 =A0$0, %al
> =A0 =A0 =A0 =A0jne =A0 =A0 1b =A0 =A0 =A0/* if not end of string, jmp to =
display */
> @@ -478,19 +437,14 @@ part_start:
> =A0probe_values:
> =A0 =A0 =A0 =A0.byte =A0 36, 18, 15, 9, 0
>
> -floppy_probe:
> +L_floppy_probe:
> =A0/*
> =A0* =A0Perform floppy probe.
> =A0*/
>
> -#ifdef APPLE_CC
> - =A0 =A0 =A0 probe_values_abs =3D ABS (probe_values)
> - =A0 =A0 =A0 movw =A0 =A0$(probe_values_abs-1), %si
> -#else
> =A0 =A0 =A0 =A0movw =A0 =A0$ABS(probe_values-1), %si
> -#endif
>
> -probe_loop:
> +L_probe_loop:
> =A0 =A0 =A0 =A0/* reset floppy controller INT 13h AH=3D0 */
> =A0 =A0 =A0 =A0xorw =A0 =A0%ax, %ax
> =A0 =A0 =A0 =A0int =A0 =A0 $0x13
> @@ -506,7 +460,7 @@ probe_loop:
> =A0* Floppy disk probe failure.
> =A0*/
> =A0 =A0 =A0 =A0MSG(fd_probe_error_string)
> - =A0 =A0 =A0 jmp =A0 =A0 general_error
> + =A0 =A0 =A0 jmp =A0 =A0 L_general_error
>
> =A0/* "Floppy" */
> =A0fd_probe_error_string: .asciz "Floppy"
> @@ -519,14 +473,14 @@ fd_probe_error_string: =A0 =A0.asciz "Floppy"
> =A0 =A0 =A0 =A0movb =A0 =A0$0, %dh
> =A0 =A0 =A0 =A0int =A0 =A0 $0x13
>
> - =A0 =A0 =A0 /* if error, jump to "probe_loop" */
> - =A0 =A0 =A0 jc =A0 =A0 =A0probe_loop
> + =A0 =A0 =A0 /* if error, jump to "L_probe_loop" */
> + =A0 =A0 =A0 jc =A0 =A0 =A0L_probe_loop
>
> =A0 =A0 =A0 =A0/* %cl is already the correct value! */
> =A0 =A0 =A0 =A0movb =A0 =A0$1, %dh
> =A0 =A0 =A0 =A0movb =A0 =A0$79, %ch
>
> - =A0 =A0 =A0 jmp =A0 =A0 final_init
> + =A0 =A0 =A0 jmp =A0 =A0 L_final_init
>
> =A0 =A0 =A0 =A0. =3D _start + GRUB_BOOT_MACHINE_PART_END
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


