Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1emRcv-0004CC-4h
	for mharc-grub-devel@gnu.org; Thu, 15 Feb 2018 17:03:37 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54544)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1emRcp-00047h-7T
	for grub-devel@gnu.org; Thu, 15 Feb 2018 17:03:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1emRcj-0007WH-Rr
	for grub-devel@gnu.org; Thu, 15 Feb 2018 17:03:30 -0500
Received: from mail-oi0-x231.google.com ([2607:f8b0:4003:c06::231]:40455)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1emRcj-0007W1-Jq
	for grub-devel@gnu.org; Thu, 15 Feb 2018 17:03:25 -0500
Received: by mail-oi0-x231.google.com with SMTP id 8so965876oix.7
	for <grub-devel@gnu.org>; Thu, 15 Feb 2018 14:03:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=D78sexkKaQLmv2VyoIGQDuBtMej4ahFiYwBWNSTmk7I=;
	b=RJf0cey7NQS4PWJQu5+JczMdcSXO8PdU0UWrLEv6PXJPO/C84BsTXiUa/PoEpGoKU+
	Sz8NA01cXBOniHTnG8fCbeJfKwXzIyRbZiMiNoNTYyOdPSTOeBot5fzQFGeXI0r//KSt
	YHj0Hr/gvtOLfRMB1YmfDFLX4znt5eTTjvKaeqbSedy/WinX0qEoXCrI3Q4oVWsd+17C
	DBjUD1Vsc93PdPdlhPQX1dObSUf2t7Xf5z9hgVoTSYQB67Nl740w0xekgi3OLVSjDRAe
	VNb+X2GNQTez6AyJcI7sDk9sSLH8f+OxbjqxjMe59/5RIxk0oD9wJiaioq8rxRmlSEbH
	utog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=D78sexkKaQLmv2VyoIGQDuBtMej4ahFiYwBWNSTmk7I=;
	b=S+Ip0PyZTvQHKA2LdGN3nxyZ70h+USrfJ9oUpXd+0p7x6D5qTcOrrCqXbIgpRNYNHs
	uI+I2Krlr/H+YD2wwWBWc3wYEiYfLh02kghRYUGwW202QzqV3WfziGZYcegK/fuRfZKk
	41/TDGtfrpCUrCC2EqOZbfpmayW8MehlVLrhjiB0R4PRl2xcSxkMCXEZk+0ynhIRq0Qa
	lXa8hdWUsD4JL5oC8tquiE3vdQ2mO2HKLw0o5tzWSXEM69JBvsB0HraRbwS5wHWE9/48
	8nt3gMOUcONdxQDN1pPNIaJSGtEJJ+9AFyRO3nJepxto5TR6T3rjC2UkVdJxLAzNGooA
	vH0w==
X-Gm-Message-State: APf1xPB1LAerRPuRYD6tNrUBJPkBWwlr6VruqwqHoXSUpKDcDx3iQPxC
	SThdnak9EwBGG5joZM9ltSKzozf63itGVQHRirF/bw==
X-Google-Smtp-Source: AH8x224d/MM1ALimh4IMYPbm7vQaQ3FRWvQt1T9pdCJUgGGT/jKX9qiK9e2EVUSxGnXT4z1OI3uueeH8TtEPcTVcF/8=
X-Received: by 10.202.169.136 with SMTP id s130mr3011997oie.186.1518732204065; 
	Thu, 15 Feb 2018 14:03:24 -0800 (PST)
MIME-Version: 1.0
References: <20180131162700.21473-1-pjones@redhat.com>
In-Reply-To: <20180131162700.21473-1-pjones@redhat.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 15 Feb 2018 22:03:13 +0000
Message-ID: <CAEaD8JMBQ3dGJGeT5x2cjfUj32z_HtU4QNLbyf0Q_5ohFQT4Qg@mail.gmail.com>
Subject: Re: [PATCH 1/2] mkimage: avoid copying relocations for sections that
	won't be copied.
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="001a113ce3f68849000565476517"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4003:c06::231
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 15 Feb 2018 22:03:36 -0000

--001a113ce3f68849000565476517
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Patch looks good. I'm sick right now. I'll commit in few days when I feel
better unless someone commits it before

Le mer. 31 janv. 2018 =C3=A0 17:28, Peter Jones <pjones@redhat.com> a =C3=
=A9crit :

> Some versions of gcc include a plugin called "annobin", and in some
> build systems this is enabled by default.  This plugin creates special
> ELF note sections to track which ABI-breaking features are used by a
> binary, as well as a series of relocations to annotate where.
>
> If grub is compiled with this feature, then when grub-mkimage translates
> the binary to another file format which does not strongly associate
> relocation data with sections (i.e. when platform is *-efi), these
> relocations appear to be against the .text section rather than the
> original note section.  When the binary is loaded by the PE runtime
> loader, hilarity ensues.
>
> This issue is not necessarily limited to the annobin, but could arise
> any time there are relocations in sections that are not represented in
> grub-mkimage's output.
>
> This patch seeks to avoid this issue by only including relocations that
> refer to sections which will be included in the final binary.
>
> As an aside, this should also obviate the need to avoid -funwind-tables,
> -fasynchronous-unwind-tables, and any sections similar to .eh_frame in
> the future.  I've tested it on x86-64-efi with the following gcc command
> line options (as recorded by -grecord-gcc-flags), but I still need to
> test the result on some other platforms that have been problematic in
> the past (especially ARM Aarch64) before I feel comfortable making
> changes to the configure.ac bits:
>
> GNU C11 7.2.1 20180116 (Red Hat 7.2.1-7) -mno-mmx -mno-sse -mno-sse2
> -mno-sse3 -mno-3dnow -msoft-float -mno-stack-arg-probe -mcmodel=3Dlarge
> -mno-red-zone -m64 -mtune=3Dgeneric -march=3Dx86-64 -g3 -Os -freg-struct-=
return
> -fno-stack-protector -ffreestanding -funwind-tables
> -fasynchronous-unwind-tables -fno-strict-aliasing -fstack-clash-protectio=
n
> -fno-ident -fplugin=3Dannobin
>
> Signed-off-by: Peter Jones <pjones@redhat.com>
> ---
>  util/grub-mkimagexx.c | 81
> ++++++++++++++++++++++++++++++++++++++++++++++-----
>  1 file changed, 73 insertions(+), 8 deletions(-)
>
> diff --git a/util/grub-mkimagexx.c b/util/grub-mkimagexx.c
> index a2bb05439f0..b016b061c8c 100644
> --- a/util/grub-mkimagexx.c
> +++ b/util/grub-mkimagexx.c
> @@ -708,6 +708,13 @@ arm_get_trampoline_size (Elf_Ehdr *e,
>  }
>  #endif
>
> +static int
> +SUFFIX (is_kept_section) (Elf_Shdr *s, const struct
> grub_install_image_target_desc *image_target);
> +static int
> +SUFFIX (is_kept_reloc_section) (Elf_Shdr *s, const struct
> grub_install_image_target_desc *image_target,
> +                               Elf_Shdr *sections, Elf_Half
> section_entsize, Elf_Half num_sections,
> +                               const char *strtab);
> +
>  /* Deal with relocation information. This function relocates addresses
>     within the virtual address space starting from 0. So only relative
>     addresses can be fully resolved. Absolute addresses must be relocated
> @@ -747,6 +754,14 @@ SUFFIX (relocate_addresses) (Elf_Ehdr *e, Elf_Shdr
> *sections,
>         Elf_Shdr *target_section;
>         Elf_Word j;
>
> +       if (!SUFFIX (is_kept_section) (s, image_target) &&
> +           !SUFFIX (is_kept_reloc_section) (s, image_target, sections,
> section_entsize, num_sections, strtab))
> +         {
> +           grub_util_info ("not translating relocations for omitted
> section %s",
> +                       strtab + grub_le_to_cpu32 (s->sh_name));
> +           continue;
> +         }
> +
>         symtab_section =3D (Elf_Shdr *) ((char *) sections
>                                          + (grub_target_to_host32
> (s->sh_link)
>                                             * section_entsize));
> @@ -1656,6 +1671,13 @@ make_reloc_section (Elf_Ehdr *e, struct
> grub_mkimage_layout *layout,
>         Elf_Addr section_address;
>         Elf_Word j;
>
> +       if (!SUFFIX (is_kept_reloc_section) (s, image_target, sections,
> section_entsize, num_sections, strtab))
> +         {
> +           grub_util_info ("not translating the skipped relocation
> section %s",
> +                           strtab + grub_le_to_cpu32 (s->sh_name));
> +           continue;
> +         }
> +
>         grub_util_info ("translating the relocation section %s",
>                         strtab + grub_le_to_cpu32 (s->sh_name));
>
> @@ -1731,6 +1753,56 @@ SUFFIX (is_bss_section) (Elf_Shdr *s, const struct
> grub_install_image_target_des
>           =3D=3D SHF_ALLOC) && (grub_target_to_host32 (s->sh_type) =3D=3D
> SHT_NOBITS);
>  }
>
> +/* Determine if a section is going to be in the final output */
> +static int
> +SUFFIX (is_kept_section) (Elf_Shdr *s, const struct
> grub_install_image_target_desc *image_target)
> +{
> +  /* We keep .text and .data */
> +  if (SUFFIX (is_text_section) (s, image_target)
> +      || SUFFIX (is_data_section) (s, image_target))
> +    return 1;
> +
> +  /* And we keep .bss if we're producing PE binaries  or the target
> doesn't
> +   * have a relocating loader.  Platforms other than EFI and U-boot
> shouldn't
> +   * have .bss in their binaries as we build with -Wl,-Ttext.
> +   */
> +  if (SUFFIX (is_bss_section) (s, image_target)
> +      && (image_target->id =3D=3D IMAGE_EFI || !is_relocatable
> (image_target)))
> +    return 1;
> +
> +  /* Otherwise this is not a section we're keeping in the final output. =
*/
> +  return 0;
> +}
> +
> +static int
> +SUFFIX (is_kept_reloc_section) (Elf_Shdr *s, const struct
> grub_install_image_target_desc *image_target,
> +                               Elf_Shdr *sections, Elf_Half
> section_entsize, Elf_Half num_sections,
> +                               const char *strtab)
> +{
> +  int i;
> +  int r =3D 0;
> +  const char *name =3D strtab + grub_host_to_target32 (s->sh_name);
> +
> +  if (!strncmp (name, ".rela.", 6))
> +    name +=3D 5;
> +  else if (!strncmp (name, ".rel.", 5))
> +    name +=3D 4;
> +  else
> +    return 1;
> +
> +  for (i =3D 0, s =3D sections; i < num_sections;
> +       i++, s =3D (Elf_Shdr *) ((char *) s + section_entsize))
> +    {
> +      const char *sname =3D strtab + grub_host_to_target32 (s->sh_name);
> +      if (strcmp (sname, name))
> +       continue;
> +
> +      return SUFFIX (is_kept_section) (s, image_target);
> +    }
> +
> +  return r;
> +}
> +
>  /* Return if the ELF header is valid.  */
>  static int
>  SUFFIX (check_elf_header) (Elf_Ehdr *e, size_t size, const struct
> grub_install_image_target_desc *image_target)
> @@ -2087,14 +2159,7 @@ SUFFIX (grub_mkimage_load_image) (const char
> *kernel_path,
>    for (i =3D 0, s =3D sections;
>         i < num_sections;
>         i++, s =3D (Elf_Shdr *) ((char *) s + section_entsize))
> -    if (SUFFIX (is_data_section) (s, image_target)
> -       /* Explicitly initialize BSS
> -          when producing PE32 to avoid a bug in EFI implementations.
> -          Platforms other than EFI and U-boot shouldn't have .bss in
> -          their binaries as we build with -Wl,-Ttext.
> -       */
> -       || (SUFFIX (is_bss_section) (s, image_target) && (image_target->i=
d
> =3D=3D IMAGE_EFI || !is_relocatable (image_target)))
> -       || SUFFIX (is_text_section) (s, image_target))
> +    if (SUFFIX (is_kept_section) (s, image_target))
>        {
>         if (grub_target_to_host32 (s->sh_type) =3D=3D SHT_NOBITS)
>           memset (out_img + section_addresses[i], 0,
> --
> 2.15.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a113ce3f68849000565476517
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Patch looks good. I&#39;m sick right now. I&#39;ll commit in few days when =
I feel better unless someone commits it before<br><br><div class=3D"gmail_q=
uote"><div dir=3D"ltr">Le mer. 31 janv. 2018 =C3=A0 17:28, Peter Jones &lt;=
<a href=3D"mailto:pjones@redhat.com">pjones@redhat.com</a>&gt; a =C3=A9crit=
=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex">Some versions of gcc includ=
e a plugin called &quot;annobin&quot;, and in some<br>
build systems this is enabled by default.=C2=A0 This plugin creates special=
<br>
ELF note sections to track which ABI-breaking features are used by a<br>
binary, as well as a series of relocations to annotate where.<br>
<br>
If grub is compiled with this feature, then when grub-mkimage translates<br=
>
the binary to another file format which does not strongly associate<br>
relocation data with sections (i.e. when platform is *-efi), these<br>
relocations appear to be against the .text section rather than the<br>
original note section.=C2=A0 When the binary is loaded by the PE runtime<br=
>
loader, hilarity ensues.<br>
<br>
This issue is not necessarily limited to the annobin, but could arise<br>
any time there are relocations in sections that are not represented in<br>
grub-mkimage&#39;s output.<br>
<br>
This patch seeks to avoid this issue by only including relocations that<br>
refer to sections which will be included in the final binary.<br>
<br>
As an aside, this should also obviate the need to avoid -funwind-tables,<br=
>
-fasynchronous-unwind-tables, and any sections similar to .eh_frame in<br>
the future.=C2=A0 I&#39;ve tested it on x86-64-efi with the following gcc c=
ommand<br>
line options (as recorded by -grecord-gcc-flags), but I still need to<br>
test the result on some other platforms that have been problematic in<br>
the past (especially ARM Aarch64) before I feel comfortable making<br>
changes to the <a href=3D"http://configure.ac" rel=3D"noreferrer" target=3D=
"_blank">configure.ac</a> bits:<br>
<br>
GNU C11 7.2.1 20180116 (Red Hat 7.2.1-7) -mno-mmx -mno-sse -mno-sse2 -mno-s=
se3 -mno-3dnow -msoft-float -mno-stack-arg-probe -mcmodel=3Dlarge -mno-red-=
zone -m64 -mtune=3Dgeneric -march=3Dx86-64 -g3 -Os -freg-struct-return -fno=
-stack-protector -ffreestanding -funwind-tables -fasynchronous-unwind-table=
s -fno-strict-aliasing -fstack-clash-protection -fno-ident -fplugin=3Dannob=
in<br>
<br>
Signed-off-by: Peter Jones &lt;<a href=3D"mailto:pjones@redhat.com" target=
=3D"_blank">pjones@redhat.com</a>&gt;<br>
---<br>
=C2=A0util/grub-mkimagexx.c | 81 ++++++++++++++++++++++++++++++++++++++++++=
++++-----<br>
=C2=A01 file changed, 73 insertions(+), 8 deletions(-)<br>
<br>
diff --git a/util/grub-mkimagexx.c b/util/grub-mkimagexx.c<br>
index a2bb05439f0..b016b061c8c 100644<br>
--- a/util/grub-mkimagexx.c<br>
+++ b/util/grub-mkimagexx.c<br>
@@ -708,6 +708,13 @@ arm_get_trampoline_size (Elf_Ehdr *e,<br>
=C2=A0}<br>
=C2=A0#endif<br>
<br>
+static int<br>
+SUFFIX (is_kept_section) (Elf_Shdr *s, const struct grub_install_image_tar=
get_desc *image_target);<br>
+static int<br>
+SUFFIX (is_kept_reloc_section) (Elf_Shdr *s, const struct grub_install_ima=
ge_target_desc *image_target,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Elf_Shdr *sections, Elf_Half section_=
entsize, Elf_Half num_sections,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const char *strtab);<br>
+<br>
=C2=A0/* Deal with relocation information. This function relocates addresse=
s<br>
=C2=A0 =C2=A0 within the virtual address space starting from 0. So only rel=
ative<br>
=C2=A0 =C2=A0 addresses can be fully resolved. Absolute addresses must be r=
elocated<br>
@@ -747,6 +754,14 @@ SUFFIX (relocate_addresses) (Elf_Ehdr *e, Elf_Shdr *se=
ctions,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 Elf_Shdr *target_section;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 Elf_Word j;<br>
<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!SUFFIX (is_kept_section) (s, image_target)=
 &amp;&amp;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0!SUFFIX (is_kept_reloc_section) (=
s, image_target, sections, section_entsize, num_sections, strtab))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_info (&quot;not transla=
ting relocations for omitted section %s&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0strtab + grub_le_to_cpu32 (s-&gt;sh_name));<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 symtab_section =3D (Elf_Shdr *) ((char *) secti=
ons<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0+ =
(grub_target_to_host32 (s-&gt;sh_link)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 * section_entsize));<br>
@@ -1656,6 +1671,13 @@ make_reloc_section (Elf_Ehdr *e, struct grub_mkimage=
_layout *layout,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 Elf_Addr section_address;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 Elf_Word j;<br>
<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!SUFFIX (is_kept_reloc_section) (s, image_t=
arget, sections, section_entsize, num_sections, strtab))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_info (&quot;not transla=
ting the skipped relocation section %s&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0strtab + grub_le_to_cpu32 (s-&gt;sh_name));<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_util_info (&quot;translating the relocatio=
n section %s&quot;,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 strtab + grub_le_to_cpu32 (s-&gt;sh_name));<br>
<br>
@@ -1731,6 +1753,56 @@ SUFFIX (is_bss_section) (Elf_Shdr *s, const struct g=
rub_install_image_target_des<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =3D=3D SHF_ALLOC) &amp;&amp; (grub_targe=
t_to_host32 (s-&gt;sh_type) =3D=3D SHT_NOBITS);<br>
=C2=A0}<br>
<br>
+/* Determine if a section is going to be in the final output */<br>
+static int<br>
+SUFFIX (is_kept_section) (Elf_Shdr *s, const struct grub_install_image_tar=
get_desc *image_target)<br>
+{<br>
+=C2=A0 /* We keep .text and .data */<br>
+=C2=A0 if (SUFFIX (is_text_section) (s, image_target)<br>
+=C2=A0 =C2=A0 =C2=A0 || SUFFIX (is_data_section) (s, image_target))<br>
+=C2=A0 =C2=A0 return 1;<br>
+<br>
+=C2=A0 /* And we keep .bss if we&#39;re producing PE binaries=C2=A0 or the=
 target doesn&#39;t<br>
+=C2=A0 =C2=A0* have a relocating loader.=C2=A0 Platforms other than EFI an=
d U-boot shouldn&#39;t<br>
+=C2=A0 =C2=A0* have .bss in their binaries as we build with -Wl,-Ttext.<br=
>
+=C2=A0 =C2=A0*/<br>
+=C2=A0 if (SUFFIX (is_bss_section) (s, image_target)<br>
+=C2=A0 =C2=A0 =C2=A0 &amp;&amp; (image_target-&gt;id =3D=3D IMAGE_EFI || !=
is_relocatable (image_target)))<br>
+=C2=A0 =C2=A0 return 1;<br>
+<br>
+=C2=A0 /* Otherwise this is not a section we&#39;re keeping in the final o=
utput. */<br>
+=C2=A0 return 0;<br>
+}<br>
+<br>
+static int<br>
+SUFFIX (is_kept_reloc_section) (Elf_Shdr *s, const struct grub_install_ima=
ge_target_desc *image_target,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Elf_Shdr *sections, Elf_Half section_=
entsize, Elf_Half num_sections,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const char *strtab)<br>
+{<br>
+=C2=A0 int i;<br>
+=C2=A0 int r =3D 0;<br>
+=C2=A0 const char *name =3D strtab + grub_host_to_target32 (s-&gt;sh_name)=
;<br>
+<br>
+=C2=A0 if (!strncmp (name, &quot;.rela.&quot;, 6))<br>
+=C2=A0 =C2=A0 name +=3D 5;<br>
+=C2=A0 else if (!strncmp (name, &quot;.rel.&quot;, 5))<br>
+=C2=A0 =C2=A0 name +=3D 4;<br>
+=C2=A0 else<br>
+=C2=A0 =C2=A0 return 1;<br>
+<br>
+=C2=A0 for (i =3D 0, s =3D sections; i &lt; num_sections;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0i++, s =3D (Elf_Shdr *) ((char *) s + section_e=
ntsize))<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 const char *sname =3D strtab + grub_host_to_target32 =
(s-&gt;sh_name);<br>
+=C2=A0 =C2=A0 =C2=A0 if (strcmp (sname, name))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 return SUFFIX (is_kept_section) (s, image_target);<br=
>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 return r;<br>
+}<br>
+<br>
=C2=A0/* Return if the ELF header is valid.=C2=A0 */<br>
=C2=A0static int<br>
=C2=A0SUFFIX (check_elf_header) (Elf_Ehdr *e, size_t size, const struct gru=
b_install_image_target_desc *image_target)<br>
@@ -2087,14 +2159,7 @@ SUFFIX (grub_mkimage_load_image) (const char *kernel=
_path,<br>
=C2=A0 =C2=A0for (i =3D 0, s =3D sections;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 i &lt; num_sections;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 i++, s =3D (Elf_Shdr *) ((char *) s + section_e=
ntsize))<br>
-=C2=A0 =C2=A0 if (SUFFIX (is_data_section) (s, image_target)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0/* Explicitly initialize BSS<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 when producing PE32 to avoid a bug in E=
FI implementations.<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 Platforms other than EFI and U-boot sho=
uldn&#39;t have .bss in<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 their binaries as we build with -Wl,-Tt=
ext.<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0*/<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0|| (SUFFIX (is_bss_section) (s, image_target) &=
amp;&amp; (image_target-&gt;id =3D=3D IMAGE_EFI || !is_relocatable (image_t=
arget)))<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0|| SUFFIX (is_text_section) (s, image_target))<=
br>
+=C2=A0 =C2=A0 if (SUFFIX (is_kept_section) (s, image_target))<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (grub_target_to_host32 (s-&gt;sh_type) =3D=
=3D SHT_NOBITS)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 memset (out_img + section_addresses[i], =
0,<br>
--<br>
2.15.0<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--001a113ce3f68849000565476517--

