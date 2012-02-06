Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RuRRX-0006QA-AA
	for mharc-grub-devel@gnu.org; Mon, 06 Feb 2012 11:29:27 -0500
Received: from eggs.gnu.org ([140.186.70.92]:52458)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RuRRQ-0006Pn-UU
	for grub-devel@gnu.org; Mon, 06 Feb 2012 11:29:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RuRRM-0002ij-Db
	for grub-devel@gnu.org; Mon, 06 Feb 2012 11:29:20 -0500
Received: from mail-tul01m020-f169.google.com ([209.85.214.169]:47754)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RuRRM-0002iY-02
	for grub-devel@gnu.org; Mon, 06 Feb 2012 11:29:16 -0500
Received: by obbta7 with SMTP id ta7so8888865obb.0
	for <grub-devel@gnu.org>; Mon, 06 Feb 2012 08:29:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-type:content-transfer-encoding;
	bh=27DFFeXiMGpfet8ECcEB1/1GVxX/D/nhhDALBMYmbN4=;
	b=hC33u1sLYVwL0mWFnOdY2hW5GXdkQBbUT5RJ3XuvuVzyLBUP34QmZSQiHOCe8zkRne
	7tEerjahXWbibzaefLxjrp8D/jfCcbTfCayZeF0w/B/SmCdvuoZcFluPvdbo7+eBSo+0
	V0V6akk81C15E8aHjiQgD5cyBwp2W8fXzAM5Y=
Received: by 10.182.159.105 with SMTP id xb9mr17240879obb.63.1328545755226;
	Mon, 06 Feb 2012 08:29:15 -0800 (PST)
MIME-Version: 1.0
Received: by 10.182.50.234 with HTTP; Mon, 6 Feb 2012 08:28:55 -0800 (PST)
In-Reply-To: <1328543585-23977-3-git-send-email-mjg@redhat.com>
References: <1328543585-23977-1-git-send-email-mjg@redhat.com>
	<1328543585-23977-3-git-send-email-mjg@redhat.com>
From: Keshav P R <the.ridikulus.rat@gmail.com>
Date: Mon, 6 Feb 2012 21:58:55 +0530
Message-ID: <CAMPnHXxqNo=7awxGdXtGepPMsWqs-zXJ6eZkmRnC4ggDn9KimQ@mail.gmail.com>
Subject: Re: [PATCH V2 3/3] Update Linux loader to follow the kernel's
	preferences
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.214.169
Cc: Matthew Garrett <mjg@redhat.com>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 06 Feb 2012 16:29:25 -0000

On Mon, Feb 6, 2012 at 21:23, Matthew Garrett <mjg@redhat.com> wrote:
> We should attempt to load the kernel at its preferred address, and if we
> can't do that then we should at lesat align it correctly. When doing so
> we should also make sure to avoid putting the kernel on top of any region=
s
> being used by the firmware.
> ---
>
> I managed to screw up the rebase, so this is a fixed version. Also, the c=
ode
> now follows the old path if the kernel isn't relocatable - we can't move =
it,
> so better to try it and just hope that everything works out.
>
> =C2=A0ChangeLog =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 | =C2=A0 =C2=A08 +++++
> =C2=A0grub-core/loader/i386/linux.c | =C2=A0 67 +++++++++++++++++++++++++=
+++++++++------
> =C2=A02 files changed, 65 insertions(+), 10 deletions(-)
>
> diff --git a/ChangeLog b/ChangeLog
> index 33e5dda..aedf4bc 100644
> --- a/ChangeLog
> +++ b/ChangeLog
> @@ -1,5 +1,13 @@
> =C2=A02012-02-06 =C2=A0Matthew Garrett =C2=A0<mjg@redhat.com>
>
> + =C2=A0 =C2=A0 =C2=A0 * grub-core/loader/i386/linux.c (allocate_pages): =
Attempt to obtain
> + =C2=A0 =C2=A0 =C2=A0 appropriately aligned memory if the desired target=
 is unavailable
> + =C2=A0 =C2=A0 =C2=A0 (grub_cmd_linux): Update to match newer Linux boot=
 protocols, and
> + =C2=A0 =C2=A0 =C2=A0 attempt to load the kernel at its preferred addres=
s rather than
> + =C2=A0 =C2=A0 =C2=A0 hardcoding.
> +
> +2012-02-06 =C2=A0Matthew Garrett =C2=A0<mjg@redhat.com>
> +
> =C2=A0 =C2=A0 =C2=A0 =C2=A0* grub-core/lib/efi/relocator.c (grub_relocato=
r_alloc_chunk_addr):
> =C2=A0 =C2=A0 =C2=A0 =C2=A0Add argument to fail allocation when target ad=
dress overlaps
> =C2=A0 =C2=A0 =C2=A0 =C2=A0firmware regions. All users updated.
> diff --git a/grub-core/loader/i386/linux.c b/grub-core/loader/i386/linux.=
c
> index 67a4533..3eb8fa0 100644
> --- a/grub-core/loader/i386/linux.c
> +++ b/grub-core/loader/i386/linux.c
> @@ -183,13 +183,14 @@ free_pages (void)
> =C2=A0 grub_relocator_unload (relocator);
> =C2=A0 relocator =3D NULL;
> =C2=A0 real_mode_mem =3D prot_mode_mem =3D initrd_mem =3D 0;
> - =C2=A0real_mode_target =3D prot_mode_target =3D initrd_mem_target =3D 0=
;
> + =C2=A0real_mode_target =3D initrd_mem_target =3D 0;
> =C2=A0}
>
> =C2=A0/* Allocate pages for the real mode code and the protected mode cod=
e
> =C2=A0 =C2=A0for linux as well as a memory map buffer. =C2=A0*/
> =C2=A0static grub_err_t
> -allocate_pages (grub_size_t prot_size)
> +allocate_pages (grub_size_t prot_size, grub_size_t *align,
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_size_t min_align,=
 int relocatable)
> =C2=A0{
> =C2=A0 grub_size_t real_size, mmap_size;
> =C2=A0 grub_err_t err;
> @@ -269,18 +270,38 @@ allocate_pages (grub_size_t prot_size)
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0+ efi_mmap_size), 0);
> =C2=A0 =C2=A0 if (err)
> =C2=A0 =C2=A0 =C2=A0 goto fail;
> +
> + =C2=A0 =C2=A0grub_errno =3D GRUB_ERR_NONE;
> =C2=A0 =C2=A0 real_mode_mem =3D get_virtual_current_address (ch);
> =C2=A0 }
> =C2=A0 efi_mmap_buf =3D (grub_uint8_t *) real_mode_mem + real_size + mmap=
_size;
>
> - =C2=A0prot_mode_target =3D GRUB_LINUX_BZIMAGE_ADDR;
> -
> =C2=A0 {
> =C2=A0 =C2=A0 grub_relocator_chunk_t ch;
> =C2=A0 =C2=A0 err =3D grub_relocator_alloc_chunk_addr (relocator, &ch,
> - =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0prot_mode_target, prot_size, 0);
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0prot_mode_target, prot_size,
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0relocatable);
> + =C2=A0 =C2=A0if (err)
> + =C2=A0 =C2=A0 =C2=A0{
> + =C2=A0 =C2=A0 =C2=A0 unsigned int i;
> + =C2=A0 =C2=A0 =C2=A0 for (i =3D *align; i >=3D min_align; i--)
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 {
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 err =3D grub_relocator_alloc_chunk_a=
lign (relocator, &ch,
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 0x1000000, 0xffffffff,
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 prot_size, 1 << i,
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 GRUB_RELOCATOR_PREFERENCE_LOW);
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!err)
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 *align =3D i;
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 prot_mode_target =3D g=
et_physical_target_address (ch);
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 }
> + =C2=A0 =C2=A0 =C2=A0}
> +
> =C2=A0 =C2=A0 if (err)
> =C2=A0 =C2=A0 =C2=A0 goto fail;
> +
> =C2=A0 =C2=A0 prot_mode_mem =3D get_virtual_current_address (ch);
> =C2=A0 }
>
> @@ -631,8 +652,9 @@ grub_cmd_linux (grub_command_t cmd __attribute__ ((un=
used)),
> =C2=A0 struct linux_kernel_header lh;
> =C2=A0 struct linux_kernel_params *params;
> =C2=A0 grub_uint8_t setup_sects;
> - =C2=A0grub_size_t real_size, prot_size;
> + =C2=A0grub_size_t real_size, prot_size, prot_file_size, align =3D 0, mi=
n_align =3D 0;
> =C2=A0 grub_ssize_t len;
> + =C2=A0int relocatable =3D 0;
> =C2=A0 int i;
>
> =C2=A0 grub_dl_ref (my_mod);
> @@ -705,9 +727,32 @@ grub_cmd_linux (grub_command_t cmd __attribute__ ((u=
nused)),
> =C2=A0 =C2=A0 setup_sects =3D GRUB_LINUX_DEFAULT_SETUP_SECTS;
>
> =C2=A0 real_size =3D setup_sects << GRUB_DISK_SECTOR_BITS;
> - =C2=A0prot_size =3D grub_file_size (file) - real_size - GRUB_DISK_SECTO=
R_SIZE;
>
> - =C2=A0if (allocate_pages (prot_size))
> + =C2=A0if (grub_le_to_cpu16 (lh.version) >=3D 0x205)
> + =C2=A0 =C2=A0{
> + =C2=A0 =C2=A0 =C2=A0for (align =3D 0; align < 32; align++)
> + =C2=A0 =C2=A0 =C2=A0 {
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (grub_le_to_cpu32 (lh.kernel_alignment) =
& (1 << align))
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;
> + =C2=A0 =C2=A0 =C2=A0 }
> + =C2=A0 =C2=A0 =C2=A0relocatable =3D grub_le_to_cpu32 (lh.relocatable);
> + =C2=A0 =C2=A0}
> +
> + =C2=A0if (grub_le_to_cpu16 (lh.version) >=3D 0x020a)
> + =C2=A0 =C2=A0{
> + =C2=A0 =C2=A0 =C2=A0min_align =3D lh.min_alignment;
> + =C2=A0 =C2=A0 =C2=A0prot_size =3D grub_le_to_cpu32 (lh.init_size);
> + =C2=A0 =C2=A0 =C2=A0prot_mode_target =3D grub_le_to_cpu64 (lh.pref_addr=
ess);
> + =C2=A0 =C2=A0}
> + =C2=A0else
> + =C2=A0 =C2=A0{
> + =C2=A0 =C2=A0 =C2=A0min_align =3D 0;
> + =C2=A0 =C2=A0 =C2=A0prot_size =3D grub_file_size (file) - real_size - G=
RUB_DISK_SECTOR_SIZE;
> + =C2=A0 =C2=A0 =C2=A0prot_mode_target =3D grub_le_to_cpu32 (lh.code32_st=
art);
> + =C2=A0 =C2=A0}
> +
> + =C2=A0prot_file_size =3D grub_file_size (file) - real_size - GRUB_DISK_=
SECTOR_SIZE;
> + =C2=A0if (allocate_pages (prot_size, &align, min_align, relocatable))
> =C2=A0 =C2=A0 goto fail;
>
> =C2=A0 params =3D (struct linux_kernel_params *) real_mode_mem;
> @@ -715,6 +760,8 @@ grub_cmd_linux (grub_command_t cmd __attribute__ ((un=
used)),
> =C2=A0 grub_memcpy (&params->setup_sects, &lh.setup_sects, sizeof (lh) - =
0x1F1);
>
> =C2=A0 params->ps_mouse =3D params->padding10 =3D =C2=A00;
> + =C2=A0params->code32_start =3D prot_mode_target;
> + =C2=A0params->kernel_alignment =3D (1 << align);
>
> =C2=A0 len =3D 0x400 - sizeof (lh);
> =C2=A0 if (grub_file_read (file, (char *) real_mode_mem + sizeof (lh), le=
n) !=3D len)
> @@ -774,7 +821,7 @@ grub_cmd_linux (grub_command_t cmd __attribute__ ((un=
used)),
> =C2=A0 grub_file_seek (file, real_size + GRUB_DISK_SECTOR_SIZE);
>
> =C2=A0 grub_dprintf ("linux", "bzImage, setup=3D0x%x, size=3D0x%x\n",
> - =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (unsigned) real_size, =
(unsigned) prot_size);
> + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (unsigned) real_size, =
(unsigned) prot_file_size);
>
> =C2=A0 /* Look for memory size and video mode specified on the command li=
ne. =C2=A0*/
> =C2=A0 linux_mem_size =3D 0;
> @@ -911,7 +958,7 @@ grub_cmd_linux (grub_command_t cmd __attribute__ ((un=
used)),
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0maximal_cmdline_size
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0- (sizeof (LINUX_IMAGE) - 1));
>
> - =C2=A0len =3D prot_size;
> + =C2=A0len =3D prot_file_size;
> =C2=A0 if (grub_file_read (file, prot_mode_mem, len) !=3D len && !grub_er=
rno)
> =C2=A0 =C2=A0 grub_error (GRUB_ERR_FILE_READ_ERROR, N_("premature end of =
file %s"),
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0argv[0]);
> --
> 1.7.7.6
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

Boot fine in VirtualBox X64 UEFI (UEFI 2.1 Tianocore OVMF). Patch V1
3/3 failed with premature end of file error.

Regards.

Keshav

