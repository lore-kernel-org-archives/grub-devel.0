Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zt9Uv-000462-9m
	for mharc-grub-devel@gnu.org; Mon, 02 Nov 2015 02:25:45 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59121)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Zt9Ur-00045e-Rk
	for grub-devel@gnu.org; Mon, 02 Nov 2015 02:25:44 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Zt9Up-0006dG-Ob
	for grub-devel@gnu.org; Mon, 02 Nov 2015 02:25:41 -0500
Received: from mail-wm0-x22c.google.com ([2a00:1450:400c:c09::22c]:33680)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Zt9Up-0006dC-Cp
	for grub-devel@gnu.org; Mon, 02 Nov 2015 02:25:39 -0500
Received: by wmeg8 with SMTP id g8so51216524wme.0
	for <grub-devel@gnu.org>; Sun, 01 Nov 2015 23:25:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=E7elvo6if5lHWVv5M6q0klzZKu2FiVCZjZ7ZBxDPx8E=;
	b=kAwXreA5Vg1lWDh7bX2q/LD90ClNIaNtUA3TX6oZnSolz0SvqT2Y1o6NKFKsO+niCz
	pyG9XC9/wx86g3k+E7fQvjH46e7h1WOKFh5uWIwT7v4ZCgRXPM2+aSlsvTkXUrGYn2fw
	O11GieNgC9BTYUCwkJ2W/ShAQK4+2/sCOJN0oF9QJCeOnuHFvrMsCz/1gN7bnGUEIp2A
	evZ69kpyh3yetq3dChQZrnIsBEGgyhxz2EJTipJYOVxFjm6D9jHZWIswnObNb+08S7u2
	QWS+0ljZ3kz4YYOUwIjX0AdSMRJR4B5ovgTFsPfD7mHzE+Pc1MEDONqFunE6j0AIpHPA
	qAlA==
MIME-Version: 1.0
X-Received: by 10.28.134.134 with SMTP id i128mr12445090wmd.50.1446449138790; 
	Sun, 01 Nov 2015 23:25:38 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Sun, 1 Nov 2015 23:25:38 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Sun, 1 Nov 2015 23:25:38 -0800 (PST)
In-Reply-To: <1446280721-2087-1-git-send-email-arvidjaar@gmail.com>
References: <5633CF47.6060905@gmail.com>
	<1446280721-2087-1-git-send-email-arvidjaar@gmail.com>
Date: Mon, 2 Nov 2015 08:25:38 +0100
Message-ID: <CAEaD8JMni2=piEtktfT4F_DO1QKghhLiaO2dd3tgkLUF6ksXTA@mail.gmail.com>
Subject: Re: [PATCH V2] mkimage: zero fill alignment space
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114974201a9368052389af87
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c09::22c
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
X-List-Received-Date: Mon, 02 Nov 2015 07:25:44 -0000

--001a114974201a9368052389af87
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Go ahead
Le 31 oct. 2015 9:39 AM, "Andrei Borzenkov" <arvidjaar@gmail.com> a =C3=A9c=
rit :

> This did not cause real problem but is good for reproducible builds. I hi=
t
> it with recent bootinfoscript that displays embedded config; I was puzzle=
d
> by random garbage at the end.
>
> Prezero memory buffer used to assemble core.img. This makes individual
> memset redundant. Also ensure buffer is filled with zeroes in several oth=
er
> places.
>
> Also remove redundant zeroing code where we fill in the whole memory bloc=
k
> anyway.
>
> ---
>  util/grub-mkimagexx.c |  3 ++-
>  util/mkimage.c        | 30 +++++++++---------------------
>  2 files changed, 11 insertions(+), 22 deletions(-)
>
> diff --git a/util/grub-mkimagexx.c b/util/grub-mkimagexx.c
> index 3c76d07..a1ddc62 100644
> --- a/util/grub-mkimagexx.c
> +++ b/util/grub-mkimagexx.c
> @@ -101,7 +101,7 @@ SUFFIX (generate_elf) (const struct
> grub_install_image_target_desc *image_target
>    program_size =3D ALIGN_ADDR (*core_size);
>
>    elf_img =3D xmalloc (program_size + header_size + footer_size);
> -  memset (elf_img, 0, program_size + header_size);
> +  memset (elf_img, 0, program_size + header_size + footer_size);
>    memcpy (elf_img  + header_size, *core_img, *core_size);
>    ehdr =3D (void *) elf_img;
>    phdr =3D (void *) (elf_img + sizeof (*ehdr));
> @@ -1587,6 +1587,7 @@ SUFFIX (load_image) (const char *kernel_path, size_=
t
> *exec_size,
>      }
>
>    out_img =3D xmalloc (*kernel_sz + total_module_size);
> +  memset (out_img, 0, *kernel_sz + total_module_size);
>
>    if (image_target->id =3D=3D IMAGE_EFI)
>      {
> diff --git a/util/mkimage.c b/util/mkimage.c
> index 35df998..dc40461 100644
> --- a/util/mkimage.c
> +++ b/util/mkimage.c
> @@ -992,7 +992,7 @@ grub_install_generate_image (const char *dir, const
> char *prefix,
>  {
>    char *kernel_img, *core_img;
>    size_t kernel_size, total_module_size, core_size, exec_size;
> -  size_t memdisk_size =3D 0, config_size =3D 0, config_size_pure =3D 0;
> +  size_t memdisk_size =3D 0, config_size =3D 0;
>    size_t prefix_size =3D 0;
>    char *kernel_path;
>    size_t offset;
> @@ -1043,8 +1043,7 @@ grub_install_generate_image (const char *dir, const
> char *prefix,
>
>    if (config_path)
>      {
> -      config_size_pure =3D grub_util_get_image_size (config_path) + 1;
> -      config_size =3D ALIGN_ADDR (config_size_pure);
> +      config_size =3D ALIGN_ADDR (grub_util_get_image_size (config_path)=
 +
> 1);
>        grub_util_info ("the size of config file is 0x%"
> GRUB_HOST_PRIxLONG_LONG,
>                       (unsigned long long) config_size);
>        total_module_size +=3D config_size + sizeof (struct
> grub_module_header);
> @@ -1080,7 +1079,10 @@ grub_install_generate_image (const char *dir, cons=
t
> char *prefix,
>        =3D grub_host_to_target32 (total_module_size);
>
>    if (image_target->flags & PLATFORM_FLAGS_MODULES_BEFORE_KERNEL)
> -    memmove (kernel_img + total_module_size, kernel_img, kernel_size);
> +    {
> +      memmove (kernel_img + total_module_size, kernel_img, kernel_size);
> +      memset (kernel_img, 0, total_module_size);
> +    }
>
>    if (image_target->voidp_sizeof =3D=3D 8)
>      {
> @@ -1090,7 +1092,6 @@ grub_install_generate_image (const char *dir, const
> char *prefix,
>         modinfo =3D (struct grub_module_info64 *) kernel_img;
>        else
>         modinfo =3D (struct grub_module_info64 *) (kernel_img + kernel_si=
ze);
> -      memset (modinfo, 0, sizeof (struct grub_module_info64));
>        modinfo->magic =3D grub_host_to_target32 (GRUB_MODULE_MAGIC);
>        modinfo->offset =3D grub_host_to_target_addr (sizeof (struct
> grub_module_info64));
>        modinfo->size =3D grub_host_to_target_addr (total_module_size);
> @@ -1107,7 +1108,6 @@ grub_install_generate_image (const char *dir, const
> char *prefix,
>         modinfo =3D (struct grub_module_info32 *) kernel_img;
>        else
>         modinfo =3D (struct grub_module_info32 *) (kernel_img + kernel_si=
ze);
> -      memset (modinfo, 0, sizeof (struct grub_module_info32));
>        modinfo->magic =3D grub_host_to_target32 (GRUB_MODULE_MAGIC);
>        modinfo->offset =3D grub_host_to_target_addr (sizeof (struct
> grub_module_info32));
>        modinfo->size =3D grub_host_to_target_addr (total_module_size);
> @@ -1120,17 +1120,14 @@ grub_install_generate_image (const char *dir,
> const char *prefix,
>    for (p =3D path_list; p; p =3D p->next)
>      {
>        struct grub_module_header *header;
> -      size_t mod_size, orig_size;
> +      size_t mod_size;
>
> -      orig_size =3D grub_util_get_image_size (p->name);
> -      mod_size =3D ALIGN_ADDR (orig_size);
> +      mod_size =3D ALIGN_ADDR (grub_util_get_image_size (p->name));
>
>        header =3D (struct grub_module_header *) (kernel_img + offset);
> -      memset (header, 0, sizeof (struct grub_module_header));
>        header->type =3D grub_host_to_target32 (OBJ_TYPE_ELF);
>        header->size =3D grub_host_to_target32 (mod_size + sizeof (*header=
));
>        offset +=3D sizeof (*header);
> -      memset (kernel_img + offset + orig_size, 0, mod_size - orig_size);
>
>        grub_util_load_image (p->name, kernel_img + offset);
>        offset +=3D mod_size;
> @@ -1146,7 +1143,6 @@ grub_install_generate_image (const char *dir, const
> char *prefix,
>         curs =3D grub_util_get_image_size (pubkey_paths[i]);
>
>         header =3D (struct grub_module_header *) (kernel_img + offset);
> -       memset (header, 0, sizeof (struct grub_module_header));
>         header->type =3D grub_host_to_target32 (OBJ_TYPE_PUBKEY);
>         header->size =3D grub_host_to_target32 (curs + sizeof (*header));
>         offset +=3D sizeof (*header);
> @@ -1161,7 +1157,6 @@ grub_install_generate_image (const char *dir, const
> char *prefix,
>        struct grub_module_header *header;
>
>        header =3D (struct grub_module_header *) (kernel_img + offset);
> -      memset (header, 0, sizeof (struct grub_module_header));
>        header->type =3D grub_host_to_target32 (OBJ_TYPE_MEMDISK);
>        header->size =3D grub_host_to_target32 (memdisk_size + sizeof
> (*header));
>        offset +=3D sizeof (*header);
> @@ -1175,13 +1170,11 @@ grub_install_generate_image (const char *dir,
> const char *prefix,
>        struct grub_module_header *header;
>
>        header =3D (struct grub_module_header *) (kernel_img + offset);
> -      memset (header, 0, sizeof (struct grub_module_header));
>        header->type =3D grub_host_to_target32 (OBJ_TYPE_CONFIG);
>        header->size =3D grub_host_to_target32 (config_size + sizeof
> (*header));
>        offset +=3D sizeof (*header);
>
>        grub_util_load_image (config_path, kernel_img + offset);
> -      *(kernel_img + offset + config_size_pure - 1) =3D 0;
>        offset +=3D config_size;
>      }
>
> @@ -1190,12 +1183,10 @@ grub_install_generate_image (const char *dir,
> const char *prefix,
>        struct grub_module_header *header;
>
>        header =3D (struct grub_module_header *) (kernel_img + offset);
> -      memset (header, 0, sizeof (struct grub_module_header));
>        header->type =3D grub_host_to_target32 (OBJ_TYPE_PREFIX);
>        header->size =3D grub_host_to_target32 (prefix_size + sizeof
> (*header));
>        offset +=3D sizeof (*header);
>
> -      grub_memset (kernel_img + offset, 0, prefix_size);
>        grub_strcpy (kernel_img + offset, prefix);
>        offset +=3D prefix_size;
>      }
> @@ -1269,15 +1260,11 @@ grub_install_generate_image (const char *dir,
> const char *prefix,
>        full_size =3D core_size + decompress_size;
>
>        full_img =3D xmalloc (full_size);
> -      memset (full_img, 0, full_size);
>
>        memcpy (full_img, decompress_img, decompress_size);
>
>        memcpy (full_img + decompress_size, core_img, core_size);
>
> -      memset (full_img + decompress_size + core_size, 0,
> -             full_size - (decompress_size + core_size));
> -
>        free (core_img);
>        core_img =3D full_img;
>        core_size =3D full_size;
> @@ -1428,6 +1415,7 @@ grub_install_generate_image (const char *dir, const
> char *prefix,
>         pe_img =3D xmalloc (reloc_addr + reloc_size);
>         memset (pe_img, 0, header_size);
>         memcpy ((char *) pe_img + header_size, core_img, core_size);
> +       memset ((char *) pe_img + header_size + core_size, 0, reloc_addr =
-
> (header_size + core_size));
>         memcpy ((char *) pe_img + reloc_addr, rel_section, reloc_size);
>         header =3D pe_img;
>
> --
> tg: (2066766..) u/mkimage-zero-pad (depends on: master)
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a114974201a9368052389af87
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">Go ahead</p>
<div class=3D"gmail_quote">Le=C2=A031 oct. 2015 9:39 AM, &quot;Andrei Borze=
nkov&quot; &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</=
a>&gt; a =C3=A9crit=C2=A0:<br type=3D"attribution"><blockquote class=3D"gma=
il_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-lef=
t:1ex">This did not cause real problem but is good for reproducible builds.=
 I hit<br>
it with recent bootinfoscript that displays embedded config; I was puzzled<=
br>
by random garbage at the end.<br>
<br>
Prezero memory buffer used to assemble core.img. This makes individual<br>
memset redundant. Also ensure buffer is filled with zeroes in several other=
<br>
places.<br>
<br>
Also remove redundant zeroing code where we fill in the whole memory block<=
br>
anyway.<br>
<br>
---<br>
=C2=A0util/grub-mkimagexx.c |=C2=A0 3 ++-<br>
=C2=A0util/mkimage.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 | 30 +++++++++-------------=
--------<br>
=C2=A02 files changed, 11 insertions(+), 22 deletions(-)<br>
<br>
diff --git a/util/grub-mkimagexx.c b/util/grub-mkimagexx.c<br>
index 3c76d07..a1ddc62 100644<br>
--- a/util/grub-mkimagexx.c<br>
+++ b/util/grub-mkimagexx.c<br>
@@ -101,7 +101,7 @@ SUFFIX (generate_elf) (const struct grub_install_image_=
target_desc *image_target<br>
=C2=A0 =C2=A0program_size =3D ALIGN_ADDR (*core_size);<br>
<br>
=C2=A0 =C2=A0elf_img =3D xmalloc (program_size + header_size + footer_size)=
;<br>
-=C2=A0 memset (elf_img, 0, program_size + header_size);<br>
+=C2=A0 memset (elf_img, 0, program_size + header_size + footer_size);<br>
=C2=A0 =C2=A0memcpy (elf_img=C2=A0 + header_size, *core_img, *core_size);<b=
r>
=C2=A0 =C2=A0ehdr =3D (void *) elf_img;<br>
=C2=A0 =C2=A0phdr =3D (void *) (elf_img + sizeof (*ehdr));<br>
@@ -1587,6 +1587,7 @@ SUFFIX (load_image) (const char *kernel_path, size_t =
*exec_size,<br>
=C2=A0 =C2=A0 =C2=A0}<br>
<br>
=C2=A0 =C2=A0out_img =3D xmalloc (*kernel_sz + total_module_size);<br>
+=C2=A0 memset (out_img, 0, *kernel_sz + total_module_size);<br>
<br>
=C2=A0 =C2=A0if (image_target-&gt;id =3D=3D IMAGE_EFI)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
diff --git a/util/mkimage.c b/util/mkimage.c<br>
index 35df998..dc40461 100644<br>
--- a/util/mkimage.c<br>
+++ b/util/mkimage.c<br>
@@ -992,7 +992,7 @@ grub_install_generate_image (const char *dir, const cha=
r *prefix,<br>
=C2=A0{<br>
=C2=A0 =C2=A0char *kernel_img, *core_img;<br>
=C2=A0 =C2=A0size_t kernel_size, total_module_size, core_size, exec_size;<b=
r>
-=C2=A0 size_t memdisk_size =3D 0, config_size =3D 0, config_size_pure =3D =
0;<br>
+=C2=A0 size_t memdisk_size =3D 0, config_size =3D 0;<br>
=C2=A0 =C2=A0size_t prefix_size =3D 0;<br>
=C2=A0 =C2=A0char *kernel_path;<br>
=C2=A0 =C2=A0size_t offset;<br>
@@ -1043,8 +1043,7 @@ grub_install_generate_image (const char *dir, const c=
har *prefix,<br>
<br>
=C2=A0 =C2=A0if (config_path)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 config_size_pure =3D grub_util_get_image_size (config=
_path) + 1;<br>
-=C2=A0 =C2=A0 =C2=A0 config_size =3D ALIGN_ADDR (config_size_pure);<br>
+=C2=A0 =C2=A0 =C2=A0 config_size =3D ALIGN_ADDR (grub_util_get_image_size =
(config_path) + 1);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_info (&quot;the size of config file is=
 0x%&quot; GRUB_HOST_PRIxLONG_LONG,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 (unsigned long long) config_size);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0total_module_size +=3D config_size + sizeof (str=
uct grub_module_header);<br>
@@ -1080,7 +1079,10 @@ grub_install_generate_image (const char *dir, const =
char *prefix,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0=3D grub_host_to_target32 (total_module_size);<b=
r>
<br>
=C2=A0 =C2=A0if (image_target-&gt;flags &amp; PLATFORM_FLAGS_MODULES_BEFORE=
_KERNEL)<br>
-=C2=A0 =C2=A0 memmove (kernel_img + total_module_size, kernel_img, kernel_=
size);<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 memmove (kernel_img + total_module_size, kernel_img, =
kernel_size);<br>
+=C2=A0 =C2=A0 =C2=A0 memset (kernel_img, 0, total_module_size);<br>
+=C2=A0 =C2=A0 }<br>
<br>
=C2=A0 =C2=A0if (image_target-&gt;voidp_sizeof =3D=3D 8)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
@@ -1090,7 +1092,6 @@ grub_install_generate_image (const char *dir, const c=
har *prefix,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 modinfo =3D (struct grub_module_info64 *) kerne=
l_img;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0else<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 modinfo =3D (struct grub_module_info64 *) (kern=
el_img + kernel_size);<br>
-=C2=A0 =C2=A0 =C2=A0 memset (modinfo, 0, sizeof (struct grub_module_info64=
));<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0modinfo-&gt;magic =3D grub_host_to_target32 (GRU=
B_MODULE_MAGIC);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0modinfo-&gt;offset =3D grub_host_to_target_addr =
(sizeof (struct grub_module_info64));<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0modinfo-&gt;size =3D grub_host_to_target_addr (t=
otal_module_size);<br>
@@ -1107,7 +1108,6 @@ grub_install_generate_image (const char *dir, const c=
har *prefix,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 modinfo =3D (struct grub_module_info32 *) kerne=
l_img;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0else<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 modinfo =3D (struct grub_module_info32 *) (kern=
el_img + kernel_size);<br>
-=C2=A0 =C2=A0 =C2=A0 memset (modinfo, 0, sizeof (struct grub_module_info32=
));<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0modinfo-&gt;magic =3D grub_host_to_target32 (GRU=
B_MODULE_MAGIC);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0modinfo-&gt;offset =3D grub_host_to_target_addr =
(sizeof (struct grub_module_info32));<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0modinfo-&gt;size =3D grub_host_to_target_addr (t=
otal_module_size);<br>
@@ -1120,17 +1120,14 @@ grub_install_generate_image (const char *dir, const=
 char *prefix,<br>
=C2=A0 =C2=A0for (p =3D path_list; p; p =3D p-&gt;next)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0struct grub_module_header *header;<br>
-=C2=A0 =C2=A0 =C2=A0 size_t mod_size, orig_size;<br>
+=C2=A0 =C2=A0 =C2=A0 size_t mod_size;<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 orig_size =3D grub_util_get_image_size (p-&gt;name);<=
br>
-=C2=A0 =C2=A0 =C2=A0 mod_size =3D ALIGN_ADDR (orig_size);<br>
+=C2=A0 =C2=A0 =C2=A0 mod_size =3D ALIGN_ADDR (grub_util_get_image_size (p-=
&gt;name));<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0header =3D (struct grub_module_header *) (kernel=
_img + offset);<br>
-=C2=A0 =C2=A0 =C2=A0 memset (header, 0, sizeof (struct grub_module_header)=
);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0header-&gt;type =3D grub_host_to_target32 (OBJ_T=
YPE_ELF);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0header-&gt;size =3D grub_host_to_target32 (mod_s=
ize + sizeof (*header));<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0offset +=3D sizeof (*header);<br>
-=C2=A0 =C2=A0 =C2=A0 memset (kernel_img + offset + orig_size, 0, mod_size =
- orig_size);<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_load_image (p-&gt;name, kernel_img + o=
ffset);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0offset +=3D mod_size;<br>
@@ -1146,7 +1143,6 @@ grub_install_generate_image (const char *dir, const c=
har *prefix,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 curs =3D grub_util_get_image_size (pubkey_paths=
[i]);<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 header =3D (struct grub_module_header *) (kerne=
l_img + offset);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0memset (header, 0, sizeof (struct grub_module_h=
eader));<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 header-&gt;type =3D grub_host_to_target32 (OBJ_=
TYPE_PUBKEY);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 header-&gt;size =3D grub_host_to_target32 (curs=
 + sizeof (*header));<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 offset +=3D sizeof (*header);<br>
@@ -1161,7 +1157,6 @@ grub_install_generate_image (const char *dir, const c=
har *prefix,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0struct grub_module_header *header;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0header =3D (struct grub_module_header *) (kernel=
_img + offset);<br>
-=C2=A0 =C2=A0 =C2=A0 memset (header, 0, sizeof (struct grub_module_header)=
);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0header-&gt;type =3D grub_host_to_target32 (OBJ_T=
YPE_MEMDISK);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0header-&gt;size =3D grub_host_to_target32 (memdi=
sk_size + sizeof (*header));<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0offset +=3D sizeof (*header);<br>
@@ -1175,13 +1170,11 @@ grub_install_generate_image (const char *dir, const=
 char *prefix,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0struct grub_module_header *header;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0header =3D (struct grub_module_header *) (kernel=
_img + offset);<br>
-=C2=A0 =C2=A0 =C2=A0 memset (header, 0, sizeof (struct grub_module_header)=
);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0header-&gt;type =3D grub_host_to_target32 (OBJ_T=
YPE_CONFIG);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0header-&gt;size =3D grub_host_to_target32 (confi=
g_size + sizeof (*header));<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0offset +=3D sizeof (*header);<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_load_image (config_path, kernel_img + =
offset);<br>
-=C2=A0 =C2=A0 =C2=A0 *(kernel_img + offset + config_size_pure - 1) =3D 0;<=
br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0offset +=3D config_size;<br>
=C2=A0 =C2=A0 =C2=A0}<br>
<br>
@@ -1190,12 +1183,10 @@ grub_install_generate_image (const char *dir, const=
 char *prefix,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0struct grub_module_header *header;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0header =3D (struct grub_module_header *) (kernel=
_img + offset);<br>
-=C2=A0 =C2=A0 =C2=A0 memset (header, 0, sizeof (struct grub_module_header)=
);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0header-&gt;type =3D grub_host_to_target32 (OBJ_T=
YPE_PREFIX);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0header-&gt;size =3D grub_host_to_target32 (prefi=
x_size + sizeof (*header));<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0offset +=3D sizeof (*header);<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 grub_memset (kernel_img + offset, 0, prefix_size);<br=
>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_strcpy (kernel_img + offset, prefix);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0offset +=3D prefix_size;<br>
=C2=A0 =C2=A0 =C2=A0}<br>
@@ -1269,15 +1260,11 @@ grub_install_generate_image (const char *dir, const=
 char *prefix,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0full_size =3D core_size + decompress_size;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0full_img =3D xmalloc (full_size);<br>
-=C2=A0 =C2=A0 =C2=A0 memset (full_img, 0, full_size);<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0memcpy (full_img, decompress_img, decompress_siz=
e);<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0memcpy (full_img + decompress_size, core_img, co=
re_size);<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 memset (full_img + decompress_size + core_size, 0,<br=
>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0full_size - (decompress_si=
ze + core_size));<br>
-<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0free (core_img);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0core_img =3D full_img;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0core_size =3D full_size;<br>
@@ -1428,6 +1415,7 @@ grub_install_generate_image (const char *dir, const c=
har *prefix,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 pe_img =3D xmalloc (reloc_addr + reloc_size);<b=
r>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 memset (pe_img, 0, header_size);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 memcpy ((char *) pe_img + header_size, core_img=
, core_size);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0memset ((char *) pe_img + header_size + core_si=
ze, 0, reloc_addr - (header_size + core_size));<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 memcpy ((char *) pe_img + reloc_addr, rel_secti=
on, reloc_size);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 header =3D pe_img;<br>
<br>
--<br>
tg: (2066766..) u/mkimage-zero-pad (depends on: master)<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--001a114974201a9368052389af87--

