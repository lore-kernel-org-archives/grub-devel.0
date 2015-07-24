Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZIiDN-0004Z4-FN
	for mharc-grub-devel@gnu.org; Fri, 24 Jul 2015 15:01:01 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35663)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZIiDG-0004Xw-J4
	for grub-devel@gnu.org; Fri, 24 Jul 2015 15:00:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZIiDD-0006cC-TJ
	for grub-devel@gnu.org; Fri, 24 Jul 2015 15:00:54 -0400
Received: from mail-wi0-x232.google.com ([2a00:1450:400c:c05::232]:37901)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZIiDD-0006c2-Ep
	for grub-devel@gnu.org; Fri, 24 Jul 2015 15:00:51 -0400
Received: by wibxm9 with SMTP id xm9so39637863wib.1
	for <grub-devel@gnu.org>; Fri, 24 Jul 2015 12:00:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=Pz68YiVi0NuEkQTUqRRUF+uG7buz2g7QoMKuI0UrXk4=;
	b=Cf+7QoxMk64gFSQXGhcsBQnqeHUp7phLd/Dx9hbReaAMRhHQ/zOHLsx86uUhDR6/sx
	7uQMQXr5ytOdiPYcevJLsfQCCCeUxiUbVoxEWUJv4dGDgQDnTFdi88+8N7lV0E/Ly87E
	nu0cf6nnOah/5cnRaoLfMO2qCVi/ZctteIHYQtgjKpqC4vfWxcV+OUYRQRiINokz7/j1
	QlkzicnEXfRhkUveqvLRvSBZm1Ia1aY9TaEpiPQkHl408ROuPmVCJCyGndLCWkOmqW5C
	cZUfBYlh8t/NONzZP7lUIE/lUSEvlBk3L29bTztlThZLODGy/MJE6HjZ1BIaFsiZiWNs
	8W0A==
MIME-Version: 1.0
X-Received: by 10.194.219.231 with SMTP id pr7mr2940730wjc.81.1437764450581;
	Fri, 24 Jul 2015 12:00:50 -0700 (PDT)
Received: by 10.27.33.88 with HTTP; Fri, 24 Jul 2015 12:00:50 -0700 (PDT)
Received: by 10.27.33.88 with HTTP; Fri, 24 Jul 2015 12:00:50 -0700 (PDT)
In-Reply-To: <1437660636-4027-1-git-send-email-pfsmorigo@linux.vnet.ibm.com>
References: <1437660636-4027-1-git-send-email-pfsmorigo@linux.vnet.ibm.com>
Date: Fri, 24 Jul 2015 21:00:50 +0200
Message-ID: <CAEaD8JPQ4LWxO7ZQJ1Kgbq4OTDQyJKdODyYRp2vCX3siPPiTyg@mail.gmail.com>
Subject: Re: [PATCH v2] Suport for bi-endianess in elf file
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11c1b4925901b9051ba39fe0
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::232
Cc: Andrey Borzenkov <arvidjaar@gmail.com>,
	Paulo Flabiano Smorigo <pfsmorigo@linux.vnet.ibm.com>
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
X-List-Received-Date: Fri, 24 Jul 2015 19:00:59 -0000

--001a11c1b4925901b9051ba39fe0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le 23 juil. 2015 16:11, "Paulo Flabiano Smorigo" <
pfsmorigo@linux.vnet.ibm.com> a =C3=A9crit :
>
> Updated version with the suggestions from Andrei Borzenkov.
>
> * grub-core/kern/elf.c: check and switch endianess with grub_{be,le}_to
> cpu functions.
> * grub-core/kern/elfXX.c: Likewise.
>
> Also-by: Tomohiro B Berry <tbberry@us.ibm.com>
> ---
>  grub-core/kern/elf.c   | 51 ++++++++++++++++++++++++++++++---
>  grub-core/kern/elfXX.c | 76
++++++++++++++++++++++++++++++++++++++++++++++++++
>  2 files changed, 123 insertions(+), 4 deletions(-)
>
> diff --git a/grub-core/kern/elf.c b/grub-core/kern/elf.c
> index 5f99c43..1be9c1c 100644
> --- a/grub-core/kern/elf.c
> +++ b/grub-core/kern/elf.c
> @@ -28,6 +28,11 @@
>
>  GRUB_MOD_LICENSE ("GPLv3+");
>
> +#if defined(__powerpc__) && defined(GRUB_MACHINE_IEEE1275)
> +void grub_elf32_check_endianess (grub_elf_t elf);
> +void grub_elf64_check_endianess (grub_elf_t elf);
> +#endif /* defined(__powerpc__) && defined(GRUB_MACHINE_IEEE1275) */
> +
>  /* Check if EHDR is a valid ELF header.  */
>  static grub_err_t
>  grub_elf_check_header (grub_elf_t elf)
> @@ -38,8 +43,19 @@ grub_elf_check_header (grub_elf_t elf)
>        || e->e_ident[EI_MAG1] !=3D ELFMAG1
>        || e->e_ident[EI_MAG2] !=3D ELFMAG2
>        || e->e_ident[EI_MAG3] !=3D ELFMAG3
> -      || e->e_ident[EI_VERSION] !=3D EV_CURRENT
> -      || e->e_version !=3D EV_CURRENT)
> +      || e->e_ident[EI_VERSION] !=3D EV_CURRENT)
> +    return grub_error (GRUB_ERR_BAD_OS, N_("invalid arch-independent ELF
magic"));
> +
> +#if defined(__powerpc__) && defined(GRUB_MACHINE_IEEE1275)
> +  if (grub_elf_is_elf32 (elf))
> +      grub_elf32_check_endianess (elf);
> +  else if (grub_elf_is_elf64 (elf))
> +      grub_elf64_check_endianess (elf);
> +  else
> +    return grub_error (GRUB_ERR_BAD_OS, N_("Uknown ELF class"));
> +#endif /* defined(__powerpc__) && defined(GRUB_MACHINE_IEEE1275) */
> +
> +  if (e->e_version !=3D EV_CURRENT)
>      return grub_error (GRUB_ERR_BAD_OS, N_("invalid arch-independent ELF
magic"));
>
>    return GRUB_ERR_NONE;
> @@ -116,7 +132,11 @@ grub_elf_open (const char *name)
>    return elf;
>  }
>
> -
> +#define grub_be_to_halfXX grub_be_to_cpu16
> +#define grub_le_to_halfXX grub_le_to_cpu16
> +#define grub_be_to_wordXX grub_be_to_cpu32
> +#define grub_le_to_wordXX grub_le_to_cpu32
> +
>  /* 32-bit */
>  #define ehdrXX ehdr32
>  #define ELFCLASSXX ELFCLASS32
> @@ -127,7 +147,15 @@ grub_elf_open (const char *name)
>  #define grub_elf_is_elfXX grub_elf_is_elf32
>  #define grub_elfXX_load_phdrs grub_elf32_load_phdrs
>  #define ElfXX_Phdr Elf32_Phdr
> +#define ElfXX_Ehdr Elf32_Ehdr
>  #define grub_uintXX_t grub_uint32_t
> +#define grub_be_to_addrXX grub_be_to_cpu32
> +#define grub_le_to_addrXX grub_le_to_cpu32
> +#define grub_be_to_offXX grub_be_to_cpu32
> +#define grub_le_to_offXX grub_le_to_cpu32
> +#define grub_be_to_XwordXX grub_be_to_cpu32
> +#define grub_le_to_XwordXX grub_le_to_cpu32
> +#define grub_elfXX_check_endianess grub_elf32_check_endianess
>
>  #include "elfXX.c"
>
> @@ -140,9 +168,16 @@ grub_elf_open (const char *name)
>  #undef grub_elf_is_elfXX
>  #undef grub_elfXX_load_phdrs
>  #undef ElfXX_Phdr
> +#undef ElfXX_Ehdr
>  #undef grub_uintXX_t
> +#undef grub_be_to_addrXX
> +#undef grub_le_to_addrXX
> +#undef grub_be_to_offXX
> +#undef grub_le_to_offXX
> +#undef grub_be_to_XwordXX
> +#undef grub_le_to_XwordXX
> +#undef grub_elfXX_check_endianess
>
> -
>  /* 64-bit */
>  #define ehdrXX ehdr64
>  #define ELFCLASSXX ELFCLASS64
> @@ -153,6 +188,14 @@ grub_elf_open (const char *name)
>  #define grub_elf_is_elfXX grub_elf_is_elf64
>  #define grub_elfXX_load_phdrs grub_elf64_load_phdrs
>  #define ElfXX_Phdr Elf64_Phdr
> +#define ElfXX_Ehdr Elf64_Ehdr
>  #define grub_uintXX_t grub_uint64_t
> +#define grub_be_to_addrXX grub_be_to_cpu64
> +#define grub_le_to_addrXX grub_le_to_cpu64
> +#define grub_be_to_offXX grub_be_to_cpu64
> +#define grub_le_to_offXX grub_le_to_cpu64
> +#define grub_be_to_XwordXX grub_be_to_cpu64
> +#define grub_le_to_XwordXX grub_le_to_cpu64
> +#define grub_elfXX_check_endianess grub_elf64_check_endianess
>
>  #include "elfXX.c"
> diff --git a/grub-core/kern/elfXX.c b/grub-core/kern/elfXX.c
> index 1d09971..c14e071 100644
> --- a/grub-core/kern/elfXX.c
> +++ b/grub-core/kern/elfXX.c
> @@ -31,6 +31,39 @@ grub_elfXX_load_phdrs (grub_elf_t elf)
>        return grub_errno;
>      }
>
> +#if defined(__powerpc__) && defined(GRUB_MACHINE_IEEE1275)
> +  ElfXX_Phdr *phdr;
> +  for (phdr =3D elf->phdrs;
> +       phdr && phdr < (ElfXX_Phdr *) elf->phdrs +
elf->ehdr.ehdrXX.e_phnum;
> +       phdr++)
> +    {
> +      if (elf->ehdr.ehdrXX.e_ident[EI_DATA] =3D=3D ELFDATA2LSB)
> +        {
> +          phdr->p_type =3D grub_le_to_wordXX (phdr->p_type);
> +          phdr->p_flags =3D grub_le_to_wordXX (phdr->p_flags);
> +          phdr->p_offset =3D grub_le_to_offXX (phdr->p_offset);
> +          phdr->p_vaddr =3D grub_le_to_addrXX (phdr->p_vaddr);
> +          phdr->p_paddr =3D grub_le_to_addrXX (phdr->p_paddr);
> +          phdr->p_filesz =3D grub_le_to_XwordXX (phdr->p_filesz);
> +          phdr->p_memsz =3D grub_le_to_XwordXX (phdr->p_memsz);
> +          phdr->p_align =3D grub_le_to_XwordXX (phdr->p_align);
> +        }
> +#if !defined(GRUB_CPU_WORDS_BIGENDIAN) && 0
&&0. Really. AFAICT this breaks bigendian elf support. Please test your
patch with be kernel
> +      else if (elf->ehdr.ehdrXX.e_ident[EI_DATA] =3D=3D ELFDATA2MSB)
> +        {
> +          phdr->p_type =3D grub_be_to_wordXX (phdr->p_type);
> +          phdr->p_flags =3D grub_be_to_wordXX (phdr->p_flags);
> +          phdr->p_offset =3D grub_be_to_offXX (phdr->p_offset);
> +          phdr->p_vaddr =3D grub_be_to_addrXX (phdr->p_vaddr);
> +          phdr->p_paddr =3D grub_be_to_addrXX (phdr->p_paddr);
> +          phdr->p_filesz =3D grub_be_to_XwordXX (phdr->p_filesz);
> +          phdr->p_memsz =3D grub_be_to_XwordXX (phdr->p_memsz);
> +          phdr->p_align =3D grub_be_to_XwordXX (phdr->p_align);
> +        }
> +#endif /* !defined(GRUB_CPU_WORDS_BIGENDIAN) && 0 */
> +    }
> +#endif /* defined(__powerpc__) && defined(GRUB_MACHINE_IEEE1275) */
> +
>    return GRUB_ERR_NONE;
>  }
>
> @@ -154,3 +187,46 @@ grub_elfXX_load (grub_elf_t elf, const char
*filename,
>
>    return grub_errno;
>  }
> +
> +#if defined(__powerpc__) && defined(GRUB_MACHINE_IEEE1275)
> +void
> +grub_elfXX_check_endianess (grub_elf_t elf)
> +{
> +  ElfXX_Ehdr *e =3D &(elf->ehdr.ehdrXX);
> +
> +  if (e->e_ident[EI_DATA] =3D=3D ELFDATA2LSB)
> +    {
> +      e->e_type =3D grub_le_to_halfXX (e->e_type);
This is more than just check. Please reflect it in function name for code
readability.
> +      e->e_machine =3D grub_le_to_halfXX (e->e_machine);
> +      e->e_version =3D grub_le_to_wordXX (e->e_version);
> +      e->e_entry =3D grub_le_to_addrXX (e->e_entry);
> +      e->e_phoff =3D grub_le_to_offXX (e->e_phoff);
> +      e->e_shoff =3D grub_le_to_offXX (e->e_shoff);
> +      e->e_flags =3D grub_le_to_wordXX (e->e_flags);
> +      e->e_ehsize =3D grub_le_to_halfXX (e->e_ehsize);
> +      e->e_phentsize =3D grub_le_to_halfXX (e->e_phentsize);
> +      e->e_phnum =3D grub_le_to_halfXX (e->e_phnum);
> +      e->e_shentsize =3D grub_le_to_halfXX (e->e_shentsize);
> +      e->e_shnum =3D grub_le_to_halfXX (e->e_shnum);
> +      e->e_shstrndx =3D grub_le_to_halfXX (e->e_shstrndx);
> +    }
> +#if !defined(GRUB_CPU_WORDS_BIGENDIAN) && 0
> +  else if (e->e_ident[EI_DATA] =3D=3D ELFDATA2MSB)
> +    {
> +      e->e_type =3D grub_be_to_halfXX (e->e_type);
> +      e->e_machine =3D grub_be_to_halfXX (e->e_machine);
> +      e->e_version =3D grub_be_to_wordXX (e->e_version);
> +      e->e_entry =3D grub_be_to_addrXX (e->e_entry);
> +      e->e_phoff =3D grub_be_to_offXX (e->e_phoff);
> +      e->e_shoff =3D grub_be_to_offXX (e->e_shoff);
> +      e->e_flags =3D grub_be_to_wordXX (e->e_flags);
> +      e->e_ehsize =3D grub_be_to_halfXX (e->e_ehsize);
> +      e->e_phentsize =3D grub_be_to_halfXX (e->e_phentsize);
> +      e->e_phnum =3D grub_be_to_halfXX (e->e_phnum);
> +      e->e_shentsize =3D grub_be_to_halfXX (e->e_shentsize);
> +      e->e_shnum =3D grub_be_to_halfXX (e->e_shnum);
> +      e->e_shstrndx =3D grub_be_to_halfXX (e->e_shstrndx);
> +    }
> +#endif /* !defined(GRUB_CPU_WORDS_BIGENDIAN) && 0 */
> +}
> +#endif /* defined(__powerpc__) && defined(GRUB_MACHINE_IEEE1275) */
> --
> 2.1.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--001a11c1b4925901b9051ba39fe0
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
Le=C2=A023 juil. 2015 16:11, &quot;Paulo Flabiano Smorigo&quot; &lt;<a href=
=3D"mailto:pfsmorigo@linux.vnet.ibm.com">pfsmorigo@linux.vnet.ibm.com</a>&g=
t; a =C3=A9crit=C2=A0:<br>
&gt;<br>
&gt; Updated version with the suggestions from Andrei Borzenkov.<br>
&gt;<br>
&gt; * grub-core/kern/elf.c: check and switch endianess with grub_{be,le}_t=
o<br>
&gt; cpu functions.<br>
&gt; * grub-core/kern/elfXX.c: Likewise.<br>
&gt;<br>
&gt; Also-by: Tomohiro B Berry &lt;<a href=3D"mailto:tbberry@us.ibm.com">tb=
berry@us.ibm.com</a>&gt;<br>
&gt; ---<br>
&gt; =C2=A0grub-core/kern/elf.c=C2=A0 =C2=A0| 51 ++++++++++++++++++++++++++=
++++---<br>
&gt; =C2=A0grub-core/kern/elfXX.c | 76 ++++++++++++++++++++++++++++++++++++=
++++++++++++++<br>
&gt; =C2=A02 files changed, 123 insertions(+), 4 deletions(-)<br>
&gt;<br>
&gt; diff --git a/grub-core/kern/elf.c b/grub-core/kern/elf.c<br>
&gt; index 5f99c43..1be9c1c 100644<br>
&gt; --- a/grub-core/kern/elf.c<br>
&gt; +++ b/grub-core/kern/elf.c<br>
&gt; @@ -28,6 +28,11 @@<br>
&gt;<br>
&gt; =C2=A0GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
&gt;<br>
&gt; +#if defined(__powerpc__) &amp;&amp; defined(GRUB_MACHINE_IEEE1275)<br=
>
&gt; +void grub_elf32_check_endianess (grub_elf_t elf);<br>
&gt; +void grub_elf64_check_endianess (grub_elf_t elf);<br>
&gt; +#endif /* defined(__powerpc__) &amp;&amp; defined(GRUB_MACHINE_IEEE12=
75) */<br>
&gt; +<br>
&gt; =C2=A0/* Check if EHDR is a valid ELF header.=C2=A0 */<br>
&gt; =C2=A0static grub_err_t<br>
&gt; =C2=A0grub_elf_check_header (grub_elf_t elf)<br>
&gt; @@ -38,8 +43,19 @@ grub_elf_check_header (grub_elf_t elf)<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0|| e-&gt;e_ident[EI_MAG1] !=3D ELFMAG1<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0|| e-&gt;e_ident[EI_MAG2] !=3D ELFMAG2<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0|| e-&gt;e_ident[EI_MAG3] !=3D ELFMAG3<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 || e-&gt;e_ident[EI_VERSION] !=3D EV_CURRENT<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 || e-&gt;e_version !=3D EV_CURRENT)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 || e-&gt;e_ident[EI_VERSION] !=3D EV_CURRENT)<br=
>
&gt; +=C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_OS, N_(&quot;invalid ar=
ch-independent ELF magic&quot;));<br>
&gt; +<br>
&gt; +#if defined(__powerpc__) &amp;&amp; defined(GRUB_MACHINE_IEEE1275)<br=
>
&gt; +=C2=A0 if (grub_elf_is_elf32 (elf))<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_elf32_check_endianess (elf);<br>
&gt; +=C2=A0 else if (grub_elf_is_elf64 (elf))<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_elf64_check_endianess (elf);<br>
&gt; +=C2=A0 else<br>
&gt; +=C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_OS, N_(&quot;Uknown ELF=
 class&quot;));<br>
&gt; +#endif /* defined(__powerpc__) &amp;&amp; defined(GRUB_MACHINE_IEEE12=
75) */<br>
&gt; +<br>
&gt; +=C2=A0 if (e-&gt;e_version !=3D EV_CURRENT)<br>
&gt; =C2=A0 =C2=A0 =C2=A0return grub_error (GRUB_ERR_BAD_OS, N_(&quot;inval=
id arch-independent ELF magic&quot;));<br>
&gt;<br>
&gt; =C2=A0 =C2=A0return GRUB_ERR_NONE;<br>
&gt; @@ -116,7 +132,11 @@ grub_elf_open (const char *name)<br>
&gt; =C2=A0 =C2=A0return elf;<br>
&gt; =C2=A0}<br>
&gt;<br>
&gt; - <br>
&gt; +#define grub_be_to_halfXX grub_be_to_cpu16<br>
&gt; +#define grub_le_to_halfXX grub_le_to_cpu16<br>
&gt; +#define grub_be_to_wordXX grub_be_to_cpu32<br>
&gt; +#define grub_le_to_wordXX grub_le_to_cpu32<br>
&gt; +<br>
&gt; =C2=A0/* 32-bit */<br>
&gt; =C2=A0#define ehdrXX ehdr32<br>
&gt; =C2=A0#define ELFCLASSXX ELFCLASS32<br>
&gt; @@ -127,7 +147,15 @@ grub_elf_open (const char *name)<br>
&gt; =C2=A0#define grub_elf_is_elfXX grub_elf_is_elf32<br>
&gt; =C2=A0#define grub_elfXX_load_phdrs grub_elf32_load_phdrs<br>
&gt; =C2=A0#define ElfXX_Phdr Elf32_Phdr<br>
&gt; +#define ElfXX_Ehdr Elf32_Ehdr<br>
&gt; =C2=A0#define grub_uintXX_t grub_uint32_t<br>
&gt; +#define grub_be_to_addrXX grub_be_to_cpu32<br>
&gt; +#define grub_le_to_addrXX grub_le_to_cpu32<br>
&gt; +#define grub_be_to_offXX grub_be_to_cpu32<br>
&gt; +#define grub_le_to_offXX grub_le_to_cpu32<br>
&gt; +#define grub_be_to_XwordXX grub_be_to_cpu32<br>
&gt; +#define grub_le_to_XwordXX grub_le_to_cpu32<br>
&gt; +#define grub_elfXX_check_endianess grub_elf32_check_endianess<br>
&gt;<br>
&gt; =C2=A0#include &quot;elfXX.c&quot;<br>
&gt;<br>
&gt; @@ -140,9 +168,16 @@ grub_elf_open (const char *name)<br>
&gt; =C2=A0#undef grub_elf_is_elfXX<br>
&gt; =C2=A0#undef grub_elfXX_load_phdrs<br>
&gt; =C2=A0#undef ElfXX_Phdr<br>
&gt; +#undef ElfXX_Ehdr<br>
&gt; =C2=A0#undef grub_uintXX_t<br>
&gt; +#undef grub_be_to_addrXX<br>
&gt; +#undef grub_le_to_addrXX<br>
&gt; +#undef grub_be_to_offXX<br>
&gt; +#undef grub_le_to_offXX<br>
&gt; +#undef grub_be_to_XwordXX<br>
&gt; +#undef grub_le_to_XwordXX<br>
&gt; +#undef grub_elfXX_check_endianess<br>
&gt;<br>
&gt; - <br>
&gt; =C2=A0/* 64-bit */<br>
&gt; =C2=A0#define ehdrXX ehdr64<br>
&gt; =C2=A0#define ELFCLASSXX ELFCLASS64<br>
&gt; @@ -153,6 +188,14 @@ grub_elf_open (const char *name)<br>
&gt; =C2=A0#define grub_elf_is_elfXX grub_elf_is_elf64<br>
&gt; =C2=A0#define grub_elfXX_load_phdrs grub_elf64_load_phdrs<br>
&gt; =C2=A0#define ElfXX_Phdr Elf64_Phdr<br>
&gt; +#define ElfXX_Ehdr Elf64_Ehdr<br>
&gt; =C2=A0#define grub_uintXX_t grub_uint64_t<br>
&gt; +#define grub_be_to_addrXX grub_be_to_cpu64<br>
&gt; +#define grub_le_to_addrXX grub_le_to_cpu64<br>
&gt; +#define grub_be_to_offXX grub_be_to_cpu64<br>
&gt; +#define grub_le_to_offXX grub_le_to_cpu64<br>
&gt; +#define grub_be_to_XwordXX grub_be_to_cpu64<br>
&gt; +#define grub_le_to_XwordXX grub_le_to_cpu64<br>
&gt; +#define grub_elfXX_check_endianess grub_elf64_check_endianess<br>
&gt;<br>
&gt; =C2=A0#include &quot;elfXX.c&quot;<br>
&gt; diff --git a/grub-core/kern/elfXX.c b/grub-core/kern/elfXX.c<br>
&gt; index 1d09971..c14e071 100644<br>
&gt; --- a/grub-core/kern/elfXX.c<br>
&gt; +++ b/grub-core/kern/elfXX.c<br>
&gt; @@ -31,6 +31,39 @@ grub_elfXX_load_phdrs (grub_elf_t elf)<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_errno;<br>
&gt; =C2=A0 =C2=A0 =C2=A0}<br>
&gt;<br>
&gt; +#if defined(__powerpc__) &amp;&amp; defined(GRUB_MACHINE_IEEE1275)<br=
>
&gt; +=C2=A0 ElfXX_Phdr *phdr;<br>
&gt; +=C2=A0 for (phdr =3D elf-&gt;phdrs;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0phdr &amp;&amp; phdr &lt; (ElfXX_Phdr *) e=
lf-&gt;phdrs + elf-&gt;ehdr.ehdrXX.e_phnum;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0phdr++)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (elf-&gt;ehdr.ehdrXX.e_ident[EI_DATA] =3D=3D =
ELFDATA2LSB)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 phdr-&gt;p_type =3D grub_le_to_wor=
dXX (phdr-&gt;p_type);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 phdr-&gt;p_flags =3D grub_le_to_wo=
rdXX (phdr-&gt;p_flags);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 phdr-&gt;p_offset =3D grub_le_to_o=
ffXX (phdr-&gt;p_offset);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 phdr-&gt;p_vaddr =3D grub_le_to_ad=
drXX (phdr-&gt;p_vaddr);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 phdr-&gt;p_paddr =3D grub_le_to_ad=
drXX (phdr-&gt;p_paddr);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 phdr-&gt;p_filesz =3D grub_le_to_X=
wordXX (phdr-&gt;p_filesz);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 phdr-&gt;p_memsz =3D grub_le_to_Xw=
ordXX (phdr-&gt;p_memsz);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 phdr-&gt;p_align =3D grub_le_to_Xw=
ordXX (phdr-&gt;p_align);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt; +#if !defined(GRUB_CPU_WORDS_BIGENDIAN) &amp;&amp; 0<br>
&amp;&amp;0. Really. AFAICT this breaks bigendian elf support. Please test =
your patch with be kernel<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 else if (elf-&gt;ehdr.ehdrXX.e_ident[EI_DATA] =
=3D=3D ELFDATA2MSB)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 phdr-&gt;p_type =3D grub_be_to_wor=
dXX (phdr-&gt;p_type);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 phdr-&gt;p_flags =3D grub_be_to_wo=
rdXX (phdr-&gt;p_flags);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 phdr-&gt;p_offset =3D grub_be_to_o=
ffXX (phdr-&gt;p_offset);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 phdr-&gt;p_vaddr =3D grub_be_to_ad=
drXX (phdr-&gt;p_vaddr);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 phdr-&gt;p_paddr =3D grub_be_to_ad=
drXX (phdr-&gt;p_paddr);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 phdr-&gt;p_filesz =3D grub_be_to_X=
wordXX (phdr-&gt;p_filesz);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 phdr-&gt;p_memsz =3D grub_be_to_Xw=
ordXX (phdr-&gt;p_memsz);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 phdr-&gt;p_align =3D grub_be_to_Xw=
ordXX (phdr-&gt;p_align);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt; +#endif /* !defined(GRUB_CPU_WORDS_BIGENDIAN) &amp;&amp; 0 */<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +#endif /* defined(__powerpc__) &amp;&amp; defined(GRUB_MACHINE_IEEE12=
75) */<br>
&gt; +<br>
&gt; =C2=A0 =C2=A0return GRUB_ERR_NONE;<br>
&gt; =C2=A0}<br>
&gt;<br>
&gt; @@ -154,3 +187,46 @@ grub_elfXX_load (grub_elf_t elf, const char *file=
name,<br>
&gt;<br>
&gt; =C2=A0 =C2=A0return grub_errno;<br>
&gt; =C2=A0}<br>
&gt; +<br>
&gt; +#if defined(__powerpc__) &amp;&amp; defined(GRUB_MACHINE_IEEE1275)<br=
>
&gt; +void<br>
&gt; +grub_elfXX_check_endianess (grub_elf_t elf)<br>
&gt; +{<br>
&gt; +=C2=A0 ElfXX_Ehdr *e =3D &amp;(elf-&gt;ehdr.ehdrXX);<br>
&gt; +<br>
&gt; +=C2=A0 if (e-&gt;e_ident[EI_DATA] =3D=3D ELFDATA2LSB)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 e-&gt;e_type =3D grub_le_to_halfXX (e-&gt;e_type=
);<br>
This is more than just check. Please reflect it in function name for code r=
eadability.<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 e-&gt;e_machine =3D grub_le_to_halfXX (e-&gt;e_m=
achine);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 e-&gt;e_version =3D grub_le_to_wordXX (e-&gt;e_v=
ersion);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 e-&gt;e_entry =3D grub_le_to_addrXX (e-&gt;e_ent=
ry);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 e-&gt;e_phoff =3D grub_le_to_offXX (e-&gt;e_phof=
f);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 e-&gt;e_shoff =3D grub_le_to_offXX (e-&gt;e_shof=
f);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 e-&gt;e_flags =3D grub_le_to_wordXX (e-&gt;e_fla=
gs);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 e-&gt;e_ehsize =3D grub_le_to_halfXX (e-&gt;e_eh=
size);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 e-&gt;e_phentsize =3D grub_le_to_halfXX (e-&gt;e=
_phentsize);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 e-&gt;e_phnum =3D grub_le_to_halfXX (e-&gt;e_phn=
um);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 e-&gt;e_shentsize =3D grub_le_to_halfXX (e-&gt;e=
_shentsize);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 e-&gt;e_shnum =3D grub_le_to_halfXX (e-&gt;e_shn=
um);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 e-&gt;e_shstrndx =3D grub_le_to_halfXX (e-&gt;e_=
shstrndx);<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +#if !defined(GRUB_CPU_WORDS_BIGENDIAN) &amp;&amp; 0<br>
&gt; +=C2=A0 else if (e-&gt;e_ident[EI_DATA] =3D=3D ELFDATA2MSB)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 e-&gt;e_type =3D grub_be_to_halfXX (e-&gt;e_type=
);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 e-&gt;e_machine =3D grub_be_to_halfXX (e-&gt;e_m=
achine);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 e-&gt;e_version =3D grub_be_to_wordXX (e-&gt;e_v=
ersion);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 e-&gt;e_entry =3D grub_be_to_addrXX (e-&gt;e_ent=
ry);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 e-&gt;e_phoff =3D grub_be_to_offXX (e-&gt;e_phof=
f);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 e-&gt;e_shoff =3D grub_be_to_offXX (e-&gt;e_shof=
f);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 e-&gt;e_flags =3D grub_be_to_wordXX (e-&gt;e_fla=
gs);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 e-&gt;e_ehsize =3D grub_be_to_halfXX (e-&gt;e_eh=
size);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 e-&gt;e_phentsize =3D grub_be_to_halfXX (e-&gt;e=
_phentsize);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 e-&gt;e_phnum =3D grub_be_to_halfXX (e-&gt;e_phn=
um);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 e-&gt;e_shentsize =3D grub_be_to_halfXX (e-&gt;e=
_shentsize);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 e-&gt;e_shnum =3D grub_be_to_halfXX (e-&gt;e_shn=
um);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 e-&gt;e_shstrndx =3D grub_be_to_halfXX (e-&gt;e_=
shstrndx);<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +#endif /* !defined(GRUB_CPU_WORDS_BIGENDIAN) &amp;&amp; 0 */<br>
&gt; +}<br>
&gt; +#endif /* defined(__powerpc__) &amp;&amp; defined(GRUB_MACHINE_IEEE12=
75) */<br>
&gt; --<br>
&gt; 2.1.0<br>
&gt;<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</p>

--001a11c1b4925901b9051ba39fe0--

