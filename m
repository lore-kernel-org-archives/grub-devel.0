Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Z9x4R-0000Pr-97
	for mharc-grub-devel@gnu.org; Tue, 30 Jun 2015 11:03:35 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58998)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Z9x4J-0000HI-L1
	for grub-devel@gnu.org; Tue, 30 Jun 2015 11:03:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Z9x4F-00033z-7d
	for grub-devel@gnu.org; Tue, 30 Jun 2015 11:03:27 -0400
Received: from mail-la0-x234.google.com ([2a00:1450:4010:c03::234]:36506)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Z9x4E-00033g-Rw
	for grub-devel@gnu.org; Tue, 30 Jun 2015 11:03:23 -0400
Received: by lagc2 with SMTP id c2so17304400lag.3
	for <grub-devel@gnu.org>; Tue, 30 Jun 2015 08:03:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=content-type:mime-version:subject:from:in-reply-to:date:cc
	:content-transfer-encoding:message-id:references:to;
	bh=zpqfbtjyWHsJhF56kstuiIQyrgzloFhqp45rjbwYIUY=;
	b=FOj92v+1Bdw/subUpMTLMl6L24QnqwHkWayoEJAkr4LpFMuDwq3QJZ2SpfQlGP2rGM
	dA0bpJAuBR591WyG3almdc2f7AlobJ6vRg8ascNIY5RkU+V9h+qjio58X1uvzoVgfygF
	Ev4qxji+DqAEJtp7y3Kdx7dHhQX5srU7yBK/OfZ/QeuHxBFRfP8MvGoJ119H1iZL/WLn
	4AwApM38uiBVTDL0B3VgQOIQIyFk7AjTHkaCnDsyMk6fgQ09bbhA+W/YPyoEDUPGztiy
	R4VDHGTAZJboo4E0BnuyNFmBDXG3w1AgQfsn43kZLH5Vl0qLvEKSjiLEflavlUOb4sGI
	3/nA==
X-Received: by 10.152.23.167 with SMTP id n7mr20203243laf.108.1435676602014;
	Tue, 30 Jun 2015 08:03:22 -0700 (PDT)
Received: from [10.35.210.57] ([185.79.100.102])
	by mx.google.com with ESMTPSA id
	fb5sm11728793lbc.35.2015.06.30.08.03.20
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 30 Jun 2015 08:03:21 -0700 (PDT)
Content-Type: text/plain;
	charset=koi8-r
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH 2/2] Suport for bi-endianess in elf file
From: Andrei Borzenkov <arvidjaar@gmail.com>
X-Mailer: iPhone Mail (12F70)
In-Reply-To: <1435669013-3741-3-git-send-email-pfsmorigo@linux.vnet.ibm.com>
Date: Tue, 30 Jun 2015 18:03:20 +0300
Content-Transfer-Encoding: quoted-printable
Message-Id: <0C55C7C2-351A-45C3-AA16-D5A9853A4AEA@gmail.com>
References: <1435669013-3741-1-git-send-email-pfsmorigo@linux.vnet.ibm.com>
	<1435669013-3741-3-git-send-email-pfsmorigo@linux.vnet.ibm.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::234
Cc: Paulo Flabiano Smorigo <pfsmorigo@linux.vnet.ibm.com>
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
X-List-Received-Date: Tue, 30 Jun 2015 15:03:34 -0000

Did you intentionally ignore my comments to previous version?

=EF=D4=D0=D2=C1=D7=CC=C5=CE=CF =D3 iPhone

> 30 =C9=C0=CE=D1 2015 =C7., =D7 15:56, Paulo Flabiano Smorigo <pfsmorigo@li=
nux.vnet.ibm.com> =CE=C1=D0=C9=D3=C1=CC(=C1):
>=20
> * grub-core/kern/elf.c: check and switch endianess with grub_{be,le}_to
> cpu functions.
> * grub-core/kern/elfXX.c: Likewise.
>=20
> Also-by: Tomohiro B Berry <tbberry@us.ibm.com>
> ---
> grub-core/kern/elf.c   | 60 +++++++++++++++++++++++++++++++++++++++--
> grub-core/kern/elfXX.c | 73 ++++++++++++++++++++++++++++++++++++++++++++++=
++++
> 2 files changed, 131 insertions(+), 2 deletions(-)
>=20
> diff --git a/grub-core/kern/elf.c b/grub-core/kern/elf.c
> index 5f99c43..de90811 100644
> --- a/grub-core/kern/elf.c
> +++ b/grub-core/kern/elf.c
> @@ -28,6 +28,11 @@
>=20
> GRUB_MOD_LICENSE ("GPLv3+");
>=20
> +void grub_elf32_check_endianess (grub_elf_t elf);
> +void grub_elf64_check_endianess (grub_elf_t elf);
> +grub_err_t grub_elf32_check_version (grub_elf_t elf);
> +grub_err_t grub_elf64_check_version (grub_elf_t elf);
> +
> /* Check if EHDR is a valid ELF header.  */
> static grub_err_t
> grub_elf_check_header (grub_elf_t elf)
> @@ -38,10 +43,22 @@ grub_elf_check_header (grub_elf_t elf)
>       || e->e_ident[EI_MAG1] !=3D ELFMAG1
>       || e->e_ident[EI_MAG2] !=3D ELFMAG2
>       || e->e_ident[EI_MAG3] !=3D ELFMAG3
> -      || e->e_ident[EI_VERSION] !=3D EV_CURRENT
> -      || e->e_version !=3D EV_CURRENT)
> +      || e->e_ident[EI_VERSION] !=3D EV_CURRENT)
>     return grub_error (GRUB_ERR_BAD_OS, N_("invalid arch-independent ELF m=
agic"));
>=20
> +  if (grub_elf_is_elf32 (elf))
> +    {
> +      grub_elf32_check_endianess (elf);
> +      grub_elf32_check_version (elf);
> +    }
> +  else if (grub_elf_is_elf64 (elf))
> +    {
> +      grub_elf64_check_endianess (elf);
> +      grub_elf64_check_version (elf);
> +    }
> +  else
> +    return grub_error (GRUB_ERR_BAD_OS, N_("invalid arch-dependent ELF ma=
gic"));
> +
>   return GRUB_ERR_NONE;
> }
>=20
> @@ -127,7 +144,20 @@ grub_elf_open (const char *name)
> #define grub_elf_is_elfXX grub_elf_is_elf32
> #define grub_elfXX_load_phdrs grub_elf32_load_phdrs
> #define ElfXX_Phdr Elf32_Phdr
> +#define ElfXX_Ehdr Elf32_Ehdr
> #define grub_uintXX_t grub_uint32_t
> +#define grub_be_to_halfXX grub_be_to_cpu16
> +#define grub_be_to_wordXX grub_be_to_cpu32
> +#define grub_be_to_addrXX grub_be_to_cpu32
> +#define grub_be_to_offXX grub_be_to_cpu32
> +#define grub_be_to_XwordXX grub_be_to_wordXX
> +#define grub_le_to_halfXX grub_le_to_cpu16
> +#define grub_le_to_wordXX grub_le_to_cpu32
> +#define grub_le_to_addrXX grub_le_to_cpu32
> +#define grub_le_to_offXX grub_le_to_cpu32
> +#define grub_le_to_XwordXX grub_le_to_wordXX
> +#define grub_elfXX_check_endianess grub_elf32_check_endianess
> +#define grub_elfXX_check_version grub_elf32_check_version
>=20
> #include "elfXX.c"
>=20
> @@ -140,7 +170,20 @@ grub_elf_open (const char *name)
> #undef grub_elf_is_elfXX
> #undef grub_elfXX_load_phdrs
> #undef ElfXX_Phdr
> +#undef ElfXX_Ehdr
> #undef grub_uintXX_t
> +#undef grub_be_to_halfXX
> +#undef grub_be_to_wordXX
> +#undef grub_be_to_addrXX
> +#undef grub_be_to_offXX
> +#undef grub_be_to_XwordXX
> +#undef grub_le_to_halfXX
> +#undef grub_le_to_wordXX
> +#undef grub_le_to_addrXX
> +#undef grub_le_to_offXX
> +#undef grub_le_to_XwordXX
> +#undef grub_elfXX_check_endianess
> +#undef grub_elfXX_check_version
>=20
> =0C
> /* 64-bit */
> @@ -153,6 +196,19 @@ grub_elf_open (const char *name)
> #define grub_elf_is_elfXX grub_elf_is_elf64
> #define grub_elfXX_load_phdrs grub_elf64_load_phdrs
> #define ElfXX_Phdr Elf64_Phdr
> +#define ElfXX_Ehdr Elf64_Ehdr
> #define grub_uintXX_t grub_uint64_t
> +#define grub_be_to_halfXX grub_be_to_cpu16
> +#define grub_be_to_wordXX grub_be_to_cpu32
> +#define grub_be_to_addrXX grub_be_to_cpu64
> +#define grub_be_to_offXX grub_be_to_cpu64
> +#define grub_be_to_XwordXX grub_be_to_cpu64
> +#define grub_le_to_halfXX grub_le_to_cpu16
> +#define grub_le_to_wordXX grub_le_to_cpu32
> +#define grub_le_to_addrXX grub_le_to_cpu64
> +#define grub_le_to_offXX grub_le_to_cpu64
> +#define grub_le_to_XwordXX grub_le_to_cpu64
> +#define grub_elfXX_check_endianess grub_elf64_check_endianess
> +#define grub_elfXX_check_version grub_elf64_check_version
>=20
> #include "elfXX.c"
> diff --git a/grub-core/kern/elfXX.c b/grub-core/kern/elfXX.c
> index 1d09971..ecf9df6 100644
> --- a/grub-core/kern/elfXX.c
> +++ b/grub-core/kern/elfXX.c
> @@ -154,3 +154,76 @@ grub_elfXX_load (grub_elf_t elf, const char *filename=
,
>=20
>   return grub_errno;
> }
> +
> +void
> +grub_elfXX_check_endianess (grub_elf_t elf)
> +{
> +  ElfXX_Ehdr *e =3D &(elf->ehdr.ehdrXX);
> +  ElfXX_Phdr *phdr;
> +
> +  if (e->e_ident[EI_DATA] =3D=3D ELFDATA2MSB)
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
> +
> +      FOR_ELFXX_PHDRS (elf,phdr)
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
> +    }
> +  else if (e->e_ident[EI_DATA] =3D=3D ELFDATA2LSB)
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
> +
> +      FOR_ELFXX_PHDRS (elf,phdr)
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
> +    }
> +}
> +
> +grub_err_t
> +grub_elfXX_check_version (grub_elf_t elf)
> +{
> +  if (elf->ehdr.ehdrXX.e_version !=3D EV_CURRENT)
> +    return grub_error (GRUB_ERR_BAD_OS, N_("invalid arch-independent ELF m=
agic"));
> +
> +  return GRUB_ERR_NONE;
> +}
> --=20
> 2.1.0
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

