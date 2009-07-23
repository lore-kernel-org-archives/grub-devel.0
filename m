Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MTtb0-0006j7-9r
	for mharc-grub-devel@gnu.org; Thu, 23 Jul 2009 04:24:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MTtax-0006cQ-4w
	for grub-devel@gnu.org; Thu, 23 Jul 2009 04:24:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MTtas-0006Nq-5V
	for grub-devel@gnu.org; Thu, 23 Jul 2009 04:24:06 -0400
Received: from [199.232.76.173] (port=60501 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MTtas-0006NQ-00
	for grub-devel@gnu.org; Thu, 23 Jul 2009 04:24:02 -0400
Received: from mail-bw0-f209.google.com ([209.85.218.209]:36317)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MTtar-0003nJ-5N
	for grub-devel@gnu.org; Thu, 23 Jul 2009 04:24:01 -0400
Received: by bwz5 with SMTP id 5so273178bwz.42
	for <grub-devel@gnu.org>; Thu, 23 Jul 2009 01:24:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=OZZD1q7LWA3s884OJbeJxQoigvjQzLbNMCDomhT1HFM=;
	b=ZleTW1osp2laM515Fm2MsQNfzDDA+PeSRbeQuVydsBV5fFtWAcAcf19RvyYpkggNmT
	fVtXGCb82MXn7wiBBkQ2hRMpvXHul0go27m2HgxpP6Nnrfo9dasHQE6Qlc1dGvl8OL4F
	IqrD7zFzSytSnXoVTnDMYBpZ+d5nmTMKEY/48=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=qHx87T2CnMg93PlLKDYbSSJFmmc6xzXV6Mmg6l1aR/uWxacebVaXXPpHa0zCD+cLky
	XzPwetIwkJNCICfKnK9lCMsx4LqzWMHykQaSVTC/1tEWienw2ES+IVAR+H1qYP2VPIrJ
	xKUh06eM8HFATQ4RsEvxFDu9FE8ZicPun/afw=
MIME-Version: 1.0
Received: by 10.204.112.205 with SMTP id x13mr1785110bkp.170.1248337439954; 
	Thu, 23 Jul 2009 01:23:59 -0700 (PDT)
In-Reply-To: <20090722031653.6348.21972.stgit@mj.roinet.com>
References: <20090722031638.6348.79007.stgit@mj.roinet.com>
	<20090722031653.6348.21972.stgit@mj.roinet.com>
Date: Thu, 23 Jul 2009 10:23:59 +0200
Message-ID: <d7ead6de0907230123x7d5948c1kb9f1429b4c617e9@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH 3/4] Change grub_file_seek() to return grub_err_t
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
X-List-Received-Date: Thu, 23 Jul 2009 08:24:07 -0000

On Wed, Jul 22, 2009 at 5:16 AM, Pavel Roskin<proski@gnu.org> wrote:
> No callers need the previous offset. =A0Returning -1 with implicit cast t=
o
> grub_off_t required a cast just to check for errors. =A0This also makes
> grub_file_seek() more similar to fseek().
>
> ChangeLog:
>
> =A0 =A0 =A0 =A0* kern/file.c (grub_file_seek): Return grub_err_t. =A0Adju=
st all
> =A0 =A0 =A0 =A0callers that check the return value.
Good idea but you forgot to update the following entry:
./script/lua/grub_lib.c:270:  offset =3D grub_file_seek (file, offset);

> ---
> =A0commands/minicmd.c =A0 =A0 =A0 =A0 =A0 =A0| =A0 =A04 ++--
> =A0font/font.c =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 | =A0 =A02 +-
> =A0include/grub/file.h =A0 =A0 =A0 =A0 =A0 | =A0 =A02 +-
> =A0kern/elf.c =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0| =A0 10 +++++-----
> =A0kern/file.c =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 | =A0 12 ++++--------
> =A0loader/aout.c =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 | =A0 =A02 +-
> =A0loader/i386/bsd.c =A0 =A0 =A0 =A0 =A0 =A0 | =A0 =A02 +-
> =A0loader/i386/bsdXX.c =A0 =A0 =A0 =A0 =A0 | =A0 10 +++++-----
> =A0loader/i386/multiboot.c =A0 =A0 =A0 | =A0 =A02 +-
> =A0loader/i386/multiboot_elfxx.c | =A0 =A04 ++--
> =A0loader/macho.c =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0| =A0 14 +++++++-------
> =A0loader/xnu_resume.c =A0 =A0 =A0 =A0 =A0 | =A0 =A02 +-
> =A012 files changed, 31 insertions(+), 35 deletions(-)
>
> diff --git a/commands/minicmd.c b/commands/minicmd.c
> index 1f5abae..bc6458d 100644
> --- a/commands/minicmd.c
> +++ b/commands/minicmd.c
> @@ -188,7 +188,7 @@ grub_rescue_cmd_testload (int argc, char *argv[])
>
> =A0 /* Read sequentially again. =A0*/
> =A0 grub_printf ("Reading %s sequentially again", argv[0]);
> - =A0if (grub_file_seek (file, 0) < 0)
> + =A0if (grub_file_seek (file, 0) !=3D GRUB_ERR_NONE)
> =A0 =A0 goto fail;
>
> =A0 for (pos =3D 0; pos < size; pos +=3D GRUB_DISK_SECTOR_SIZE)
> @@ -216,7 +216,7 @@ grub_rescue_cmd_testload (int argc, char *argv[])
>
> =A0 =A0 =A0 pos -=3D GRUB_DISK_SECTOR_SIZE;
>
> - =A0 =A0 =A0if (grub_file_seek (file, pos) < 0)
> + =A0 =A0 =A0if (grub_file_seek (file, pos) !=3D GRUB_ERR_NONE)
> =A0 =A0 =A0 =A0goto fail;
>
> =A0 =A0 =A0 if (grub_file_read (file, sector, GRUB_DISK_SECTOR_SIZE)
> diff --git a/font/font.c b/font/font.c
> index a812919..67b97d2 100644
> --- a/font/font.c
> +++ b/font/font.c
> @@ -530,7 +530,7 @@ grub_font_load (const char *filename)
> =A0 =A0 =A0 =A0 =A0 grub_printf("Unhandled section type, skipping.\n");
> =A0#endif
> =A0 =A0 =A0 =A0 =A0 grub_off_t section_end =3D grub_file_tell (file) + se=
ction.length;
> - =A0 =A0 =A0 =A0 =A0if ((int) grub_file_seek (file, section_end) =3D=3D =
-1)
> + =A0 =A0 =A0 =A0 =A0if (grub_file_seek (file, section_end) !=3D GRUB_ERR=
_NONE)
> =A0 =A0 =A0 =A0 =A0 =A0 goto fail;
> =A0 =A0 =A0 =A0 }
> =A0 =A0 }
> diff --git a/include/grub/file.h b/include/grub/file.h
> index 2aacf93..88fa088 100644
> --- a/include/grub/file.h
> +++ b/include/grub/file.h
> @@ -54,7 +54,7 @@ char *EXPORT_FUNC(grub_file_get_device_name) (const cha=
r *name);
> =A0grub_file_t EXPORT_FUNC(grub_file_open) (const char *name);
> =A0grub_ssize_t EXPORT_FUNC(grub_file_read) (grub_file_t file, void *buf,
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 =A0grub_size_t len);
> -grub_off_t EXPORT_FUNC(grub_file_seek) (grub_file_t file, grub_off_t off=
set);
> +grub_err_t EXPORT_FUNC(grub_file_seek) (grub_file_t file, grub_off_t off=
set);
> =A0grub_err_t EXPORT_FUNC(grub_file_close) (grub_file_t file);
>
> =A0static inline grub_off_t
> diff --git a/kern/elf.c b/kern/elf.c
> index f141610..fdb7d94 100644
> --- a/kern/elf.c
> +++ b/kern/elf.c
> @@ -67,7 +67,7 @@ grub_elf_file (grub_file_t file)
>
> =A0 elf->file =3D file;
>
> - =A0if (grub_file_seek (elf->file, 0) =3D=3D (grub_off_t) -1)
> + =A0if (grub_file_seek (elf->file, 0) !=3D GRUB_ERR_NONE)
> =A0 =A0 goto fail;
>
> =A0 if (grub_file_read (elf->file, &elf->ehdr, sizeof (elf->ehdr))
> @@ -130,7 +130,7 @@ grub_elf32_load_phdrs (grub_elf_t elf)
> =A0 if (! elf->phdrs)
> =A0 =A0 return grub_errno;
>
> - =A0if ((grub_file_seek (elf->file, elf->ehdr.ehdr32.e_phoff) =3D=3D (gr=
ub_off_t) -1)
> + =A0if ((grub_file_seek (elf->file, elf->ehdr.ehdr32.e_phoff) !=3D GRUB_=
ERR_NONE)
> =A0 =A0 =A0 || (grub_file_read (elf->file, elf->phdrs, phdrs_size) !=3D p=
hdrs_size))
> =A0 =A0 {
> =A0 =A0 =A0 grub_error_push ();
> @@ -243,7 +243,7 @@ grub_elf32_load (grub_elf_t _elf, grub_elf32_load_hoo=
k_t _load_hook,
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0(unsigned long long) load_addr,
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0(unsigned long long) phdr->p_memsz);
>
> - =A0 =A0if (grub_file_seek (elf->file, phdr->p_offset) =3D=3D (grub_off_=
t) -1)
> + =A0 =A0if (grub_file_seek (elf->file, phdr->p_offset) !=3D GRUB_ERR_NON=
E)
> =A0 =A0 =A0 {
> =A0 =A0 =A0 =A0grub_error_push ();
> =A0 =A0 =A0 =A0return grub_error (GRUB_ERR_BAD_OS,
> @@ -309,7 +309,7 @@ grub_elf64_load_phdrs (grub_elf_t elf)
> =A0 if (! elf->phdrs)
> =A0 =A0 return grub_errno;
>
> - =A0if ((grub_file_seek (elf->file, elf->ehdr.ehdr64.e_phoff) =3D=3D (gr=
ub_off_t) -1)
> + =A0if ((grub_file_seek (elf->file, elf->ehdr.ehdr64.e_phoff) !=3D GRUB_=
ERR_NONE)
> =A0 =A0 =A0 || (grub_file_read (elf->file, elf->phdrs, phdrs_size) !=3D p=
hdrs_size))
> =A0 =A0 {
> =A0 =A0 =A0 grub_error_push ();
> @@ -423,7 +423,7 @@ grub_elf64_load (grub_elf_t _elf, grub_elf64_load_hoo=
k_t _load_hook,
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0(unsigned long long) load_addr,
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0(unsigned long long) phdr->p_memsz);
>
> - =A0 =A0if (grub_file_seek (elf->file, phdr->p_offset) =3D=3D (grub_off_=
t) -1)
> + =A0 =A0if (grub_file_seek (elf->file, phdr->p_offset) !=3D GRUB_ERR_NON=
E)
> =A0 =A0 =A0 {
> =A0 =A0 =A0 =A0grub_error_push ();
> =A0 =A0 =A0 =A0return grub_error (GRUB_ERR_BAD_OS,
> diff --git a/kern/file.c b/kern/file.c
> index 9b56b88..647fb8c 100644
> --- a/kern/file.c
> +++ b/kern/file.c
> @@ -141,19 +141,15 @@ grub_file_close (grub_file_t file)
> =A0 return grub_errno;
> =A0}
>
> -grub_off_t
> +grub_err_t
> =A0grub_file_seek (grub_file_t file, grub_off_t offset)
> =A0{
> - =A0grub_off_t old;
> -
> =A0 if (offset > file->size)
> =A0 =A0 {
> - =A0 =A0 =A0grub_error (GRUB_ERR_OUT_OF_RANGE,
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 "attempt to seek outside of the file");
> - =A0 =A0 =A0return -1;
> + =A0 =A0 =A0return grub_error (GRUB_ERR_OUT_OF_RANGE,
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0"attempt to seek outside=
 of the file");
> =A0 =A0 }
>
> - =A0old =3D file->offset;
> =A0 file->offset =3D offset;
> - =A0return old;
> + =A0return GRUB_ERR_NONE;
> =A0}
> diff --git a/loader/aout.c b/loader/aout.c
> index 0254b6a..a700771 100644
> --- a/loader/aout.c
> +++ b/loader/aout.c
> @@ -43,7 +43,7 @@ grub_aout_load (grub_file_t file, int offset,
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0int load_size,
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 grub_addr_t bss_end_addr)
> =A0{
> - =A0if ((grub_file_seek (file, offset)) =3D=3D (grub_off_t) - 1)
> + =A0if (grub_file_seek (file, offset) !=3D GRUB_ERR_NONE)
> =A0 =A0 return grub_errno;
>
> =A0 if (!load_size)
> diff --git a/loader/i386/bsd.c b/loader/i386/bsd.c
> index 468e6d0..f592f81 100644
> --- a/loader/i386/bsd.c
> +++ b/loader/i386/bsd.c
> @@ -610,7 +610,7 @@ grub_bsd_load_aout (grub_file_t file)
> =A0 int ofs, align_page;
> =A0 union grub_aout_header ah;
>
> - =A0if ((grub_file_seek (file, 0)) =3D=3D (grub_off_t) - 1)
> + =A0if ((grub_file_seek (file, 0)) !=3D GRUB_ERR_NONE)
> =A0 =A0 return grub_errno;
>
> =A0 if (grub_file_read (file, &ah, sizeof (ah)) !=3D sizeof (ah))
> diff --git a/loader/i386/bsdXX.c b/loader/i386/bsdXX.c
> index 3f15579..2ae542e 100644
> --- a/loader/i386/bsdXX.c
> +++ b/loader/i386/bsdXX.c
> @@ -13,7 +13,7 @@ load (grub_file_t file, void *where, grub_off_t off, gr=
ub_size_t size)
> =A0 if (PTR_TO_UINT32 (where) + size > grub_os_area_addr + grub_os_area_s=
ize)
> =A0 =A0 return grub_error (GRUB_ERR_OUT_OF_RANGE,
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 "Not enough memory for the mo=
dule");
> - =A0if (grub_file_seek (file, off) =3D=3D (grub_off_t) -1)
> + =A0if (grub_file_seek (file, off) !=3D GRUB_ERR_NONE)
> =A0 =A0 return grub_errno;
> =A0 if (grub_file_read (file, where, size)
> =A0 =A0 =A0 !=3D (grub_ssize_t) size)
> @@ -29,7 +29,7 @@ load (grub_file_t file, void *where, grub_off_t off, gr=
ub_size_t size)
> =A0static inline grub_err_t
> =A0read_headers (grub_file_t file, Elf_Ehdr *e, char **shdr)
> =A0{
> - if (grub_file_seek (file, 0) =3D=3D (grub_off_t) -1)
> + if (grub_file_seek (file, 0) !=3D GRUB_ERR_NONE)
> =A0 =A0 return grub_errno;
>
> =A0 if (grub_file_read (file, (char *) e, sizeof (*e)) !=3D sizeof (*e))
> @@ -55,7 +55,7 @@ read_headers (grub_file_t file, Elf_Ehdr *e, char **shd=
r)
> =A0 if (! *shdr)
> =A0 =A0 return grub_errno;
>
> - =A0if (grub_file_seek (file, e->e_shoff) =3D=3D (grub_off_t) -1)
> + =A0if (grub_file_seek (file, e->e_shoff) !=3D GRUB_ERR_NONE)
> =A0 =A0 return grub_errno;
>
> =A0 if (grub_file_read (file, *shdr, e->e_shnum * e->e_shentsize)
> @@ -264,7 +264,7 @@ SUFFIX (grub_freebsd_load_elf_meta) (grub_file_t file=
, grub_addr_t *kern_end)
> =A0 symstart =3D curload =3D ALIGN_UP (*kern_end, sizeof (grub_freebsd_ad=
dr_t));
> =A0 *((grub_freebsd_addr_t *) UINT_TO_PTR (curload)) =3D symsize;
> =A0 curload +=3D sizeof (grub_freebsd_addr_t);
> - =A0if (grub_file_seek (file, symoff) =3D=3D (grub_off_t) -1)
> + =A0if (grub_file_seek (file, symoff) !=3D GRUB_ERR_NONE)
> =A0 =A0 return grub_errno;
> =A0 sym =3D (Elf_Sym *) UINT_TO_PTR (curload);
> =A0 if (grub_file_read (file, UINT_TO_PTR (curload), symsize) !=3D
> @@ -278,7 +278,7 @@ SUFFIX (grub_freebsd_load_elf_meta) (grub_file_t file=
, grub_addr_t *kern_end)
>
> =A0 *((grub_freebsd_addr_t *) UINT_TO_PTR (curload)) =3D strsize;
> =A0 curload +=3D sizeof (grub_freebsd_addr_t);
> - =A0if (grub_file_seek (file, stroff) =3D=3D (grub_off_t) -1)
> + =A0if (grub_file_seek (file, stroff) !=3D GRUB_ERR_NONE)
> =A0 =A0 return grub_errno;
> =A0 str =3D (char *) UINT_TO_PTR (curload);
> =A0 if (grub_file_read (file, UINT_TO_PTR (curload), strsize)
> diff --git a/loader/i386/multiboot.c b/loader/i386/multiboot.c
> index 87ffcae..fc42cb1 100644
> --- a/loader/i386/multiboot.c
> +++ b/loader/i386/multiboot.c
> @@ -293,7 +293,7 @@ grub_multiboot (int argc, char *argv[])
>
> =A0 =A0 =A0 grub_multiboot_payload_orig =3D (long) playground + RELOCATOR=
_SIZEOF(forward);
>
> - =A0 =A0 =A0if ((grub_file_seek (file, offset)) =3D=3D (grub_off_t) - 1)
> + =A0 =A0 =A0if ((grub_file_seek (file, offset)) !=3D GRUB_ERR_NONE)
> =A0 =A0 =A0 =A0goto fail;
>
> =A0 =A0 =A0 grub_file_read (file, (void *) grub_multiboot_payload_orig, l=
oad_size);
> diff --git a/loader/i386/multiboot_elfxx.c b/loader/i386/multiboot_elfxx.=
c
> index 77c4711..f1b7233 100644
> --- a/loader/i386/multiboot_elfxx.c
> +++ b/loader/i386/multiboot_elfxx.c
> @@ -115,8 +115,8 @@ CONCAT(grub_multiboot_load_elf, XX) (grub_file_t file=
, void *buffer)
> =A0 =A0 =A0 =A0 =A0grub_dprintf ("multiboot_loader", "segment %d: paddr=
=3D0x%lx, memsz=3D0x%lx, vaddr=3D0x%lx\n",
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0i, (long) phdr(i)->p_paddr=
, (long) phdr(i)->p_memsz, (long) phdr(i)->p_vaddr);
>
> - =A0 =A0 =A0 =A0 if (grub_file_seek (file, (grub_off_t) phdr(i)->p_offse=
t)
> - =A0 =A0 =A0 =A0 =A0 =A0 =3D=3D (grub_off_t) -1)
> + =A0 =A0 =A0 =A0 if (grub_file_seek (file, (grub_off_t) phdr(i)->p_offse=
t) !=3D
> + =A0 =A0 =A0 =A0 =A0 =A0 GRUB_ERR_NONE)
> =A0 =A0 =A0 =A0 =A0 =A0return grub_error (GRUB_ERR_BAD_OS,
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 "invalid offs=
et in program header");
>
> diff --git a/loader/macho.c b/loader/macho.c
> index bd460b8..7fddaf0 100644
> --- a/loader/macho.c
> +++ b/loader/macho.c
> @@ -50,7 +50,7 @@ grub_macho_parse32 (grub_macho_t macho)
> =A0 =A0 return;
>
> =A0 /* Read header and check magic*/
> - =A0if (grub_file_seek (macho->file, macho->offset32) =3D=3D (grub_off_t=
) -1
> + =A0if (grub_file_seek (macho->file, macho->offset32) !=3D GRUB_ERR_NONE
> =A0 =A0 =A0 || grub_file_read (macho->file, &head, sizeof (head))
> =A0 =A0 =A0 !=3D sizeof(head))
> =A0 =A0 {
> @@ -123,7 +123,7 @@ grub_macho32_readfile (grub_macho_t macho, void *dest=
)
> =A0 =A0 return grub_error (GRUB_ERR_BAD_OS,
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 "Couldn't read architecture-s=
pecific part");
>
> - =A0if (grub_file_seek (macho->file, macho->offset32) =3D=3D (grub_off_t=
) -1)
> + =A0if (grub_file_seek (macho->file, macho->offset32) !=3D GRUB_ERR_NONE=
)
> =A0 =A0 {
> =A0 =A0 =A0 grub_error_push ();
> =A0 =A0 =A0 return grub_error (GRUB_ERR_BAD_OS,
> @@ -206,8 +206,8 @@ grub_macho32_load (grub_macho_t macho, char *offset, =
int flags)
> =A0 =A0 if (! hdr->vmsize)
> =A0 =A0 =A0 return 0;
>
> - =A0 =A0if (grub_file_seek (_macho->file, hdr->fileoff
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 + _macho->offset32) =3D=3D =
(grub_off_t) -1)
> + =A0 =A0if (grub_file_seek (_macho->file, hdr->fileoff + _macho->offset3=
2) !=3D
> + =A0 =A0 =A0 GRUB_ERR_NONE)
> =A0 =A0 =A0 {
> =A0 =A0 =A0 =A0grub_error_push ();
> =A0 =A0 =A0 =A0grub_error (GRUB_ERR_BAD_OS,
> @@ -297,7 +297,7 @@ grub_macho_file (grub_file_t file)
> =A0 macho->cmds32 =3D 0;
> =A0 macho->cmds64 =3D 0;
>
> - =A0if (grub_file_seek (macho->file, 0) =3D=3D (grub_off_t) -1)
> + =A0if (grub_file_seek (macho->file, 0) !=3D GRUB_ERR_NONE)
> =A0 =A0 goto fail;
>
> =A0 if (grub_file_read (macho->file, &filestart, sizeof (filestart))
> @@ -316,8 +316,8 @@ grub_macho_file (grub_file_t file)
>
> =A0 =A0 =A0 /* Load architecture description. */
> =A0 =A0 =A0 narchs =3D grub_be_to_cpu32 (filestart.fat.nfat_arch);
> - =A0 =A0 =A0if (grub_file_seek (macho->file, sizeof (struct grub_macho_f=
at_header))
> - =A0 =A0 =A0 =A0 =3D=3D (grub_off_t) -1)
> + =A0 =A0 =A0if (grub_file_seek (macho->file, sizeof (struct grub_macho_f=
at_header)) !=3D
> + =A0 =A0 =A0 =A0 GRUB_ERR_NONE)
> =A0 =A0 =A0 =A0goto fail;
> =A0 =A0 =A0 archs =3D grub_malloc (sizeof (struct grub_macho_fat_arch) * =
narchs);
> =A0 =A0 =A0 if (!archs)
> diff --git a/loader/xnu_resume.c b/loader/xnu_resume.c
> index 77f6887..998e61e 100644
> --- a/loader/xnu_resume.c
> +++ b/loader/xnu_resume.c
> @@ -103,7 +103,7 @@ grub_xnu_resume (char *imagename)
> =A0 =A0 }
>
> =A0 /* Read image. */
> - =A0if (grub_file_seek (file, 0) =3D=3D (grub_off_t)-1
> + =A0if (grub_file_seek (file, 0) !=3D GRUB_ERR_NONE
> =A0 =A0 =A0 || grub_file_read (file, buf, hibhead.image_size)
> =A0 =A0 =A0 !=3D (grub_ssize_t) hibhead.image_size)
> =A0 =A0 {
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


