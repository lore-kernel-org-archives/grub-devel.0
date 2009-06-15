Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MGLnt-0005g6-G6
	for mharc-grub-devel@gnu.org; Mon, 15 Jun 2009 19:41:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MGLns-0005g1-FD
	for grub-devel@gnu.org; Mon, 15 Jun 2009 19:41:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MGLno-0005fh-QI
	for grub-devel@gnu.org; Mon, 15 Jun 2009 19:41:28 -0400
Received: from [199.232.76.173] (port=55673 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MGLno-0005fe-NL
	for grub-devel@gnu.org; Mon, 15 Jun 2009 19:41:24 -0400
Received: from mail-bw0-f216.google.com ([209.85.218.216]:49224)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MGLno-000427-3R
	for grub-devel@gnu.org; Mon, 15 Jun 2009 19:41:24 -0400
Received: by bwz12 with SMTP id 12so1179217bwz.42
	for <grub-devel@gnu.org>; Mon, 15 Jun 2009 16:41:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=5a2G0DaIY9F3PRs2QyOw6j8JJu2ejTemF1MuMlU9CMo=;
	b=PsFaGz7IXodMlr8LRaRtbsyLzVokaoBSLfn4Cloja/oaLQ8UzacTYt38jT4bNWsVTX
	S6kl01jHCiANenIk+feAmS0do56M895KOK2nQb743PJi2Kl8f9SNujsGLit+pNYT8SbI
	RGiQlfNyy513Haj+nZRDNX9xyEjH1mMhNDzdk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=sRjdEBY+KdbZMhbC6EydOj2x7cBt6KLfcPly9v1UNrXw118accbr51xEjvqTB9MuVB
	DmJ8/08nH3ji+bAq5553gL8ed+0T5bHRJla0Fg5Pyyxb4ciS4NGnigiat9xIkRzD6AqQ
	GGIciNj+EHRrbhDGpLkZfuT1vtI1+OO8OXiYA=
MIME-Version: 1.0
Received: by 10.204.102.76 with SMTP id f12mr7552362bko.137.1245109282576; 
	Mon, 15 Jun 2009 16:41:22 -0700 (PDT)
In-Reply-To: <20090612204549.12859.42374.stgit@mj.roinet.com>
References: <20090612204549.12859.42374.stgit@mj.roinet.com>
Date: Tue, 16 Jun 2009 01:41:18 +0200
Message-ID: <d7ead6de0906151641u1bac2db0m8c46e85894ba1c67@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Remove root drive support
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
X-List-Received-Date: Mon, 15 Jun 2009 23:41:28 -0000

On Fri, Jun 12, 2009 at 10:45 PM, Pavel Roskin<proski@gnu.org> wrote:
> Root drive support is not actually used by the installer. =A0Root drive i=
s
> superseded by grub_prefix with UUID, which is much more flexible, is
> already used by grub-setup for cross-drive installs and doesn't require
> a single byte in the boot sector.
I successfully tested this patch in qemu with both grub-mkrescue and
multiboot load grub2-by-grub2. As I see root drive was always set to
0xFF and so this field is useless and as it's in size-critical part.
However reading grub-install revealed that cross-drive install would
fail if target filesystem has no UUIDs or if UUIDs are unsupported by
grub. Currently it includes following filesystems:
affs,afs,cpio/tar,hfs,jfs,minix,sfs, udf, ufs
As you can see it includes even important filesystems like ufs. Now
the question to discuss is whether we want to implement UUIDs for this
fileystems, let it be like it is or have a cross-drive install w/o
UUIDs. Even if we choose the last option I think root field still has
to be removed and we can just use non-UUID drive name for prefix
>
> ChangeLog:
> =A0 =A0 =A0 =A0* boot/i386/pc/boot.S: Remove root_drive. =A0Ensure that
> =A0 =A0 =A0 =A0boot_drive_check is where boot.h expects it to be. =A0Don'=
t save
> =A0 =A0 =A0 =A0%dx, we only need %dl and we never change it.
> =A0 =A0 =A0 =A0* boot/i386/pc/cdboot.S: Don't set the root drive.
> =A0 =A0 =A0 =A0* boot/i386/pc/pxeboot.S: Likewise.
> =A0 =A0 =A0 =A0* include/grub/i386/pc/boot.h: Remove
> =A0 =A0 =A0 =A0GRUB_BOOT_MACHINE_ROOT_DRIVE, adjust
> =A0 =A0 =A0 =A0GRUB_BOOT_MACHINE_DRIVE_CHECK.
> =A0 =A0 =A0 =A0* include/grub/i386/pc/kernel.h: Remove grub_root_drive.
> =A0 =A0 =A0 =A0* kern/i386/pc/init.c (make_install_device): Remove refere=
nces
> =A0 =A0 =A0 =A0to grub_root_drive.
> =A0 =A0 =A0 =A0* kern/i386/pc/startup.S: Likewise.
> =A0 =A0 =A0 =A0* util/i386/pc/grub-setup.c (setup): Don't set root_drive.
> ---
>
> =A0boot/i386/pc/boot.S =A0 =A0 =A0 =A0 =A0 | =A0 11 +++--------
> =A0boot/i386/pc/cdboot.S =A0 =A0 =A0 =A0 | =A0 =A03 ---
> =A0boot/i386/pc/pxeboot.S =A0 =A0 =A0 =A0| =A0 =A03 +--
> =A0include/grub/i386/pc/boot.h =A0 | =A0 =A05 +----
> =A0include/grub/i386/pc/kernel.h | =A0 =A03 ---
> =A0kern/i386/pc/init.c =A0 =A0 =A0 =A0 =A0 | =A0 11 ++++-------
> =A0kern/i386/pc/startup.S =A0 =A0 =A0 =A0| =A0 =A06 +-----
> =A0util/i386/pc/grub-setup.c =A0 =A0 | =A0 =A05 +----
> =A08 files changed, 11 insertions(+), 36 deletions(-)
>
> diff --git a/boot/i386/pc/boot.S b/boot/i386/pc/boot.S
> index 2cd505e..8d8c27c 100644
> --- a/boot/i386/pc/boot.S
> +++ b/boot/i386/pc/boot.S
> @@ -102,8 +102,6 @@ kernel_sector:
> =A0boot_drive:
> =A0 =A0 =A0 =A0.byte 0xff =A0 =A0 =A0/* the disk to load kernel from */
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0/* 0xff means use the boot=
 drive */
> -root_drive:
> - =A0 =A0 =A0 =A0.byte 0xff
>
> =A0after_BPB:
>
> @@ -118,6 +116,7 @@ after_BPB:
> =A0 =A0 =A0 =A0 =A0* possible boot drive. If GRUB is installed into a flo=
ppy,
> =A0 =A0 =A0 =A0 =A0* this does nothing (only jump).
> =A0 =A0 =A0 =A0 =A0*/
> + =A0 =A0 =A0 . =3D _start + GRUB_BOOT_MACHINE_DRIVE_CHECK
> =A0boot_drive_check:
> =A0 =A0 =A0 =A0 jmp =A0 =A0 1f =A0 =A0 /* grub-setup may overwrite this j=
ump */
> =A0 =A0 =A0 =A0 testb =A0 $0x80, %dl
> @@ -151,14 +150,12 @@ real_start:
> =A0 =A0 =A0 =A0/*
> =A0 =A0 =A0 =A0 * =A0Check if we have a forced disk reference here
> =A0 =A0 =A0 =A0 */
> - =A0 =A0 =A0 =A0/* assign root_drive at the same time */
> =A0#ifdef APPLE_CC
> =A0 =A0 =A0 =A0boot_drive_abs =3D ABS (boot_drive)
> - =A0 =A0 =A0 movw =A0 =A0boot_drive_abs, %ax
> + =A0 =A0 =A0 movb =A0 =A0boot_drive_abs, %al
> =A0#else
> - =A0 =A0 =A0 movw =A0 =A0ABS(boot_drive), %ax
> + =A0 =A0 =A0 movb =A0 ABS(boot_drive), %al
> =A0#endif
> - =A0 =A0 =A0 =A0movb =A0 =A0%ah, %dh
> =A0 =A0 =A0 =A0cmpb =A0 =A0$0xff, %al
> =A0 =A0 =A0 =A0je =A0 =A0 =A01f
> =A0 =A0 =A0 =A0movb =A0 =A0%al, %dl
> @@ -343,7 +340,6 @@ setup_sectors:
>
> =A0 =A0 =A0 =A0/* restore %dl */
> =A0 =A0 =A0 =A0popw =A0 =A0%dx
> - =A0 =A0 =A0 =A0pushw =A0 %dx
>
> =A0 =A0 =A0 =A0/* head start */
> =A0 =A0 =A0 =A0movb =A0 =A0%al, %dh
> @@ -399,7 +395,6 @@ copy_buffer:
>
> =A0 =A0 =A0 =A0popw =A0 =A0%ds
> =A0 =A0 =A0 =A0popa
> - =A0 =A0 =A0 =A0popw =A0 =A0%dx
>
> =A0 =A0 =A0 =A0/* boot kernel */
> =A0#ifdef APPLE_CC
> diff --git a/boot/i386/pc/cdboot.S b/boot/i386/pc/cdboot.S
> index 688b26c..efa65f5 100644
> --- a/boot/i386/pc/cdboot.S
> +++ b/boot/i386/pc/cdboot.S
> @@ -86,9 +86,6 @@ bi_reserved:
>
> =A0 =A0 =A0 =A0call =A0 =A0read_cdrom
>
> - =A0 =A0 =A0 =A0/* Root drive will default to boot drive */
> - =A0 =A0 =A0 =A0movb =A0 =A0$0xFF, %dh
> -
> =A0 =A0 =A0 =A0ljmp =A0 =A0$(DATA_ADDR >> 4), $0
>
> =A0/*
> diff --git a/boot/i386/pc/pxeboot.S b/boot/i386/pc/pxeboot.S
> index 1b51127..2fc53bc 100644
> --- a/boot/i386/pc/pxeboot.S
> +++ b/boot/i386/pc/pxeboot.S
> @@ -27,8 +27,7 @@
> =A0_start:
> =A0start:
>
> - =A0 =A0 =A0 =A0/* Root drive will default to boot drive */
> - =A0 =A0 =A0 =A0movb =A0 $0xFF, %dh
> + =A0 =A0 =A0 /* Use drive number 0x7F for PXE */
> =A0 =A0 =A0 =A0 movb =A0 $0x7F, %dl
>
> =A0 =A0 =A0 =A0/* Jump to the real world */
> diff --git a/include/grub/i386/pc/boot.h b/include/grub/i386/pc/boot.h
> index 3862214..f35cb3a 100644
> --- a/include/grub/i386/pc/boot.h
> +++ b/include/grub/i386/pc/boot.h
> @@ -34,9 +34,6 @@
> =A0/* The offset of BOOT_DRIVE. =A0*/
> =A0#define GRUB_BOOT_MACHINE_BOOT_DRIVE =A0 0x4c
>
> -/* The offset of ROOT_DRIVE. =A0*/
> -#define GRUB_BOOT_MACHINE_ROOT_DRIVE =A0 0x4d
> -
> =A0/* The offset of KERNEL_ADDRESS. =A0*/
> =A0#define GRUB_BOOT_MACHINE_KERNEL_ADDRESS =A0 =A0 =A0 0x40
>
> @@ -47,7 +44,7 @@
> =A0#define GRUB_BOOT_MACHINE_KERNEL_SEGMENT =A0 =A0 =A0 0x42
>
> =A0/* The offset of BOOT_DRIVE_CHECK. =A0*/
> -#define GRUB_BOOT_MACHINE_DRIVE_CHECK =A00x4f
> +#define GRUB_BOOT_MACHINE_DRIVE_CHECK =A00x4e
>
> =A0/* The offset of a magic number used by Windows NT. =A0*/
> =A0#define GRUB_BOOT_MACHINE_WINDOWS_NT_MAGIC =A0 =A0 0x1b8
> diff --git a/include/grub/i386/pc/kernel.h b/include/grub/i386/pc/kernel.=
h
> index 5acc883..5b9d8dc 100644
> --- a/include/grub/i386/pc/kernel.h
> +++ b/include/grub/i386/pc/kernel.h
> @@ -71,9 +71,6 @@ extern char grub_prefix[];
> =A0/* The boot BIOS drive number. =A0*/
> =A0extern grub_uint8_t EXPORT_VAR(grub_boot_drive);
>
> -/* The root BIOS drive number. =A0*/
> -extern grub_uint8_t grub_root_drive;
> -
> =A0#endif /* ! ASM_FILE */
>
> =A0#endif /* ! KERNEL_MACHINE_HEADER */
> diff --git a/kern/i386/pc/init.c b/kern/i386/pc/init.c
> index b533921..274ba15 100644
> --- a/kern/i386/pc/init.c
> +++ b/kern/i386/pc/init.c
> @@ -60,13 +60,10 @@ make_install_device (void)
>
> =A0 if (grub_prefix[0] !=3D '(')
> =A0 =A0 {
> - =A0 =A0 =A0/* If the root drive is not set explicitly, assume that it i=
s identical
> - =A0 =A0 =A0 =A0 to the boot drive. =A0*/
> - =A0 =A0 =A0if (grub_root_drive =3D=3D 0xFF)
> - =A0 =A0 =A0 =A0grub_root_drive =3D grub_boot_drive;
> -
> - =A0 =A0 =A0grub_sprintf (dev, "(%cd%u", (grub_root_drive & 0x80) ? 'h' =
: 'f',
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0grub_root_drive & 0x7f);
> + =A0 =A0 =A0/* Need to make the root partition from the boot drive and t=
he partition
> + =A0 =A0 =A0 =A0 number encoded at the install time. =A0*/
> + =A0 =A0 =A0grub_sprintf (dev, "(%cd%u", (grub_boot_drive & 0x80) ? 'h' =
: 'f',
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0grub_boot_drive & 0x7f);
>
> =A0 =A0 =A0 if (grub_install_dos_part >=3D 0)
> =A0 =A0 =A0 =A0grub_sprintf (dev + grub_strlen (dev), ",%u", grub_install=
_dos_part + 1);
> diff --git a/kern/i386/pc/startup.S b/kern/i386/pc/startup.S
> index 0f80e8a..f77d7db 100644
> --- a/kern/i386/pc/startup.S
> +++ b/kern/i386/pc/startup.S
> @@ -195,9 +195,8 @@ codestart:
>
> =A0 =A0 =A0 =A0sti =A0 =A0 =A0 =A0 =A0 =A0 /* we're safe again */
>
> - =A0 =A0 =A0 /* save boot and root drive references */
> + =A0 =A0 =A0 /* save the boot drive */
> =A0 =A0 =A0 =A0ADDR32 =A0movb =A0 =A0%dl, EXT_C(grub_boot_drive)
> - =A0 =A0 =A0 ADDR32 =A0movb =A0 =A0%dh, EXT_C(grub_root_drive)
>
> =A0 =A0 =A0 =A0/* reset disk system (%ah =3D 0) */
> =A0 =A0 =A0 =A0int =A0 =A0 $0x13
> @@ -300,9 +299,6 @@ codestart:
> =A0VARIABLE(grub_boot_drive)
> =A0 =A0 =A0 =A0.byte =A0 0
>
> -VARIABLE(grub_root_drive)
> - =A0 =A0 =A0 .byte =A0 0
> -
> =A0 =A0 =A0 =A0.p2align =A0 =A0 =A0 =A02 =A0 =A0 =A0 /* force 4-byte alig=
nment */
>
> =A0/*
> diff --git a/util/i386/pc/grub-setup.c b/util/i386/pc/grub-setup.c
> index bdf234c..5a51964 100644
> --- a/util/i386/pc/grub-setup.c
> +++ b/util/i386/pc/grub-setup.c
> @@ -94,7 +94,7 @@ setup (const char *dir,
> =A0 grub_uint16_t core_sectors;
> =A0 grub_device_t root_dev, dest_dev;
> =A0 const char *dest_partmap;
> - =A0grub_uint8_t *boot_drive, *root_drive;
> + =A0grub_uint8_t *boot_drive;
> =A0 grub_disk_addr_t *kernel_sector;
> =A0 grub_uint16_t *boot_drive_check;
> =A0 struct boot_blocklist *first_block, *block;
> @@ -207,7 +207,6 @@ setup (const char *dir,
>
> =A0 /* Set the addresses of variables in the boot image. =A0*/
> =A0 boot_drive =3D (grub_uint8_t *) (boot_img + GRUB_BOOT_MACHINE_BOOT_DR=
IVE);
> - =A0root_drive =3D (grub_uint8_t *) (boot_img + GRUB_BOOT_MACHINE_ROOT_D=
RIVE);
> =A0 kernel_sector =3D (grub_disk_addr_t *) (boot_img
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 +=
 GRUB_BOOT_MACHINE_KERNEL_SECTOR);
> =A0 boot_drive_check =3D (grub_uint16_t *) (boot_img
> @@ -379,7 +378,6 @@ setup (const char *dir,
>
> =A0 /* FIXME: can this be skipped? =A0*/
> =A0 *boot_drive =3D 0xFF;
> - =A0*root_drive =3D 0xFF;
>
> =A0 *kernel_sector =3D grub_cpu_to_le64 (embed_region.start);
>
> @@ -513,7 +511,6 @@ unable_to_embed:
>
> =A0 /* FIXME: can this be skipped? =A0*/
> =A0 *boot_drive =3D 0xFF;
> - =A0*root_drive =3D 0xFF;
>
> =A0 *install_dos_part =3D grub_cpu_to_le32 (dos_part);
> =A0 *install_bsd_part =3D grub_cpu_to_le32 (bsd_part);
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


