Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZIi1I-0001ua-JY
	for mharc-grub-devel@gnu.org; Fri, 24 Jul 2015 14:48:32 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59955)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZIi1G-0001rD-6o
	for grub-devel@gnu.org; Fri, 24 Jul 2015 14:48:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZIi1C-0000rX-0K
	for grub-devel@gnu.org; Fri, 24 Jul 2015 14:48:30 -0400
Received: from mail-lb0-x236.google.com ([2a00:1450:4010:c04::236]:35987)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZIi1B-0000qD-J1
	for grub-devel@gnu.org; Fri, 24 Jul 2015 14:48:25 -0400
Received: by lbbqi7 with SMTP id qi7so20620898lbb.3
	for <grub-devel@gnu.org>; Fri, 24 Jul 2015 11:48:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=ioJJ+6MI0Z3TsFlwI7DJmO4Bk9LTu3fLk7Wycc1MkBU=;
	b=hauOjuEG+zbKhr89qg4gK4feRPVUpZXMX4OtCkVQkwIEox5YvZ/jyfxVLZq7Sk6fBO
	dPlliYLD0XtndzaZqjwZ0UmlIspC7raJxihqD2zOveqFloBpWLyiOwbImuqzbp5NZOXd
	sWfM6bwdMT1niNoz+jY2RYj/FmqI588ii4Fq5gsWkfy80dddKvIHxJec7nNbpJKjYkXQ
	GFGUpH3ngAHtbAmCrVJYfvlnnNmaulsY6yXmt/beqnjfQXugtO5xT4MVnyOF6qENigay
	A4owh+l++YkK/yT9ULEH43xa1VenBzl/6bG0F+WttwuUmZXZxeBZLGLB/4VFxVA8oc+j
	K4Tw==
X-Received: by 10.152.36.7 with SMTP id m7mr14777198laj.87.1437763704478;
	Fri, 24 Jul 2015 11:48:24 -0700 (PDT)
Received: from opensuse.site (ppp91-76-6-204.pppoe.mtu-net.ru. [91.76.6.204])
	by smtp.gmail.com with ESMTPSA id
	oq2sm1976559lbb.34.2015.07.24.11.48.23
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 24 Jul 2015 11:48:23 -0700 (PDT)
Date: Fri, 24 Jul 2015 21:48:22 +0300
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: Paulo Flabiano Smorigo <pfsmorigo@linux.vnet.ibm.com>
Subject: Re: [PATCH v2] Suport for bi-endianess in elf file
Message-ID: <20150724214822.391a7814@opensuse.site>
In-Reply-To: <1437660636-4027-1-git-send-email-pfsmorigo@linux.vnet.ibm.com>
References: <1437660636-4027-1-git-send-email-pfsmorigo@linux.vnet.ibm.com>
X-Mailer: Claws Mail 3.11.0 (GTK+ 2.24.28; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::236
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Fri, 24 Jul 2015 18:48:31 -0000

=D0=92 Thu, 23 Jul 2015 11:10:36 -0300
Paulo Flabiano Smorigo <pfsmorigo@linux.vnet.ibm.com> =D0=BF=D0=B8=D1=88=D0=
=B5=D1=82:

> Updated version with the suggestions from Andrei Borzenkov.
>=20
> * grub-core/kern/elf.c: check and switch endianess with grub_{be,le}_to
> cpu functions.
> * grub-core/kern/elfXX.c: Likewise.
>=20

Could you add a bit more verbose description that it currently applies
to ppc only when committing.

> Also-by: Tomohiro B Berry <tbberry@us.ibm.com>
> ---
>  grub-core/kern/elf.c   | 51 ++++++++++++++++++++++++++++++---
>  grub-core/kern/elfXX.c | 76 ++++++++++++++++++++++++++++++++++++++++++++=
++++++
>  2 files changed, 123 insertions(+), 4 deletions(-)
>=20
> diff --git a/grub-core/kern/elf.c b/grub-core/kern/elf.c
> index 5f99c43..1be9c1c 100644
> --- a/grub-core/kern/elf.c
> +++ b/grub-core/kern/elf.c
> @@ -28,6 +28,11 @@
> =20
>  GRUB_MOD_LICENSE ("GPLv3+");
> =20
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
> +    return grub_error (GRUB_ERR_BAD_OS, N_("invalid arch-independent ELF=
 magic"));
> +
> +#if defined(__powerpc__) && defined(GRUB_MACHINE_IEEE1275)
> +  if (grub_elf_is_elf32 (elf))
> +      grub_elf32_check_endianess (elf);
> +  else if (grub_elf_is_elf64 (elf))
> +      grub_elf64_check_endianess (elf);
> +  else
> +    return grub_error (GRUB_ERR_BAD_OS, N_("Uknown ELF class"));

Other places are using "invalid arch-dependent ELF magic" in this case,
it is better to reuse translation string. Otherwise fine for me.=20

> +#endif /* defined(__powerpc__) && defined(GRUB_MACHINE_IEEE1275) */
> +
> +  if (e->e_version !=3D EV_CURRENT)
>      return grub_error (GRUB_ERR_BAD_OS, N_("invalid arch-independent ELF=
 magic"));
> =20
>    return GRUB_ERR_NONE;
> @@ -116,7 +132,11 @@ grub_elf_open (const char *name)
>    return elf;
>  }
> =20
> -=0C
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
> =20
>  #include "elfXX.c"
> =20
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
> =20
> -=0C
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
> =20
>  #include "elfXX.c"
> diff --git a/grub-core/kern/elfXX.c b/grub-core/kern/elfXX.c
> index 1d09971..c14e071 100644
> --- a/grub-core/kern/elfXX.c
> +++ b/grub-core/kern/elfXX.c
> @@ -31,6 +31,39 @@ grub_elfXX_load_phdrs (grub_elf_t elf)
>        return grub_errno;
>      }
> =20
> +#if defined(__powerpc__) && defined(GRUB_MACHINE_IEEE1275)
> +  ElfXX_Phdr *phdr;
> +  for (phdr =3D elf->phdrs;
> +       phdr && phdr < (ElfXX_Phdr *) elf->phdrs + elf->ehdr.ehdrXX.e_phn=
um;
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
> =20
> @@ -154,3 +187,46 @@ grub_elfXX_load (grub_elf_t elf, const char *filenam=
e,
> =20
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


