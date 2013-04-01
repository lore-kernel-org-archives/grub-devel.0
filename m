Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UMTXx-0002Vi-SK
	for mharc-grub-devel@gnu.org; Sun, 31 Mar 2013 21:28:29 -0400
Received: from eggs.gnu.org ([208.118.235.92]:58309)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UMTXt-0002UX-0N
	for grub-devel@gnu.org; Sun, 31 Mar 2013 21:28:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UMTXo-0001rd-Sn
	for grub-devel@gnu.org; Sun, 31 Mar 2013 21:28:24 -0400
Received: from mail-ee0-f44.google.com ([74.125.83.44]:63355)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UMTXo-0001r9-JX
	for grub-devel@gnu.org; Sun, 31 Mar 2013 21:28:20 -0400
Received: by mail-ee0-f44.google.com with SMTP id l10so890035eei.31
	for <grub-devel@gnu.org>; Sun, 31 Mar 2013 18:28:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=YBaJRxnPewh7wDSxMZlKEtbCfmRHput/O3tcJVx6BpY=;
	b=frzvzfeK6XnwDiwgNNpFLTi2UwE4ezwfbqEd8kq15NDK7Ju40U/exlJYcGz5UZ4Wds
	Q0RK5OIU4WCNbRTNyfSzS7luyoeQnmkmUuFIO/cgDl7WRK8i1DPGNTpOP6mB3HkwYJjd
	CwmIPyJ4mobU/TZcdX4+R4ZjOBgW3MhxTqhkO0qIFFtlddx5bi86e1ms8TbWH8CvcEeB
	o+PYzqaDqK1RH2YoLTG9sTKFcO/WGBExeihxcB4EqRH80ilvWVoZZf3L9G1aOk4Nycsq
	Q1Bw9cTcG7dN+q8RsKighj45N/yQpKyLszeNKS/Yy29o0aDwN29zHR3/8fwjlFSzuqng
	7W9Q==
X-Received: by 10.14.3.133 with SMTP id 5mr31892321eeh.43.1364779699595;
	Sun, 31 Mar 2013 18:28:19 -0700 (PDT)
Received: from debian.x201.phnet (245-188.1-85.cust.bluewin.ch. [85.1.188.245])
	by mx.google.com with ESMTPS id h5sm18526279eem.1.2013.03.31.18.28.18
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 31 Mar 2013 18:28:18 -0700 (PDT)
Message-ID: <5158E2B1.4040505@gmail.com>
Date: Mon, 01 Apr 2013 03:28:17 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.12) Gecko/20130116 Icedove/10.0.12
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 2/7] Initial support for ARMv7 architecture
References: <CAF7UmSxf2JAP9tGmCrbxii6953nXjGFswie=ybUUbUO1N+fN=A@mail.gmail.com>
In-Reply-To: <CAF7UmSxf2JAP9tGmCrbxii6953nXjGFswie=ybUUbUO1N+fN=A@mail.gmail.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig2F4F9E990CF9EABF438D438D"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 74.125.83.44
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
X-List-Received-Date: Mon, 01 Apr 2013 01:28:28 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig2F4F9E990CF9EABF438D438D
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

> =3D=3D=3D added directory 'grub-core/kern/arm'

> =3D=3D=3D added file 'grub-core/kern/arm/cache.S'
> --- grub-core/kern/arm/cache.S	1970-01-01 00:00:00 +0000
> +++ grub-core/kern/arm/cache.S	2013-03-24 12:56:20 +0000
> @@ -0,0 +1,251 @@
> +/*
> + *  GRUB  --  GRand Unified Bootloader
> + *  Copyright (C) 2013  Free Software Foundation, Inc.
> + *
> + *  GRUB is free software: you can redistribute it and/or modify
> + *  it under the terms of the GNU General Public License as published =
by
> + *  the Free Software Foundation, either version 3 of the License, or
> + *  (at your option) any later version.
> + *
> + *  GRUB is distributed in the hope that it will be useful,
> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> + *  GNU General Public License for more details.
> + *
> + *  You should have received a copy of the GNU General Public License
> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> + */
> +
> +#include <grub/symbol.h>
> +#include <grub/dl.h>
> +
> +	.file	"cache.S"
> +	.text
> +	.syntax	unified
> +#if !defined (__thumb2__)
> +	.arm
> +#define ARM(x...)	x
> +#define THUMB(x...)
> +#else
> +	.thumb
> +#define THUMB(x...)	x
> +#define ARM(x...)
> +#endif

What are THUMB/ARM macros for? I don't see any use of them

> +
> +	.align	2
> +
> +/*
> + * Simple cache maintenance functions
> + */
> +
> +@ r0 - *beg (inclusive)
> +@ r1 - *end (exclusive)=09
> +clean_dcache_range:
> +	@ Clean data cache range for range to point-of-unification
> +	ldr	r2, dlinesz
> +1:	cmp	r0, r1
> +	bge	2f
> +#ifdef DEBUG
> +	push	{r0-r2, lr}
> +	mov	r1, r2
> +	mov	r2, r0
> +	ldr	r0, =3Ddcstr
> +	bl	EXT_C(grub_printf)
> +	pop	{r0-r2, lr}
> +#endif

Could you use grub_dprintf framework for debug messages which are still
useful and remove the rest?

> +#ifdef DEBUG
> +	push	{r0-r2, lr}
> +	mov	r1, r2
> +	mov	r2, r0
> +	ldr	r0, =3Dicstr
> +	bl	EXT_C(grub_printf)
> +	pop	{r0-r2, lr}
> +#endif

Ditto
> +@void __wrap___clear_cache(char *beg, char *end);

> +FUNCTION(__wrap___clear_cache)

Now that we removed all nested functions would it be possible to remove
this function in order to make linker fail if any nested functions appear=
?

Can't really review cache flushing due to my very limited ARM experience.=


> +#ifdef GRUB_UTIL
> +# include <grub/util/misc.h>
> +#else

Ditto. Use grub_dprintf

> +# if !defined(__thumb2__)
> +#  error "Relocations not implemented for A32 ("ARM") instruction set =
yet!"
> +# endif
> +
> +grub_err_t reloc_jump24 (grub_uint32_t *addr, Elf32_Addr sym_addr);
> +grub_err_t reloc_thm_call (grub_uint16_t *addr, Elf32_Addr sym_addr);
> +grub_err_t reloc_thm_jump19 (grub_uint16_t *addr, Elf32_Addr sym_addr)=
;
> +
> +#ifdef DL_DEBUG
> +static const char *symstrtab;
> +
> +/*
> + * This is a bit of a hack, setting the symstrtab pointer to the last =
STRTAB
> + * section in the module (which is where symbol names are in the objec=
ts I've
> + * inspected manually).=20
> + */
> +static void
> +set_symstrtab (Elf_Ehdr * e)
> +{
> +  int i;
> +  Elf_Shdr *s;
> +
> +  symstrtab =3D NULL;
> +
> +  for (i =3D 0, s =3D (Elf_Shdr *) ((grub_uint32_t) e + e->e_shoff);
> +       i < e->e_shnum;
> +       i++, s =3D (Elf_Shdr *) ((grub_uint32_t) s + e->e_shentsize))
> +    if (s->sh_type =3D=3D SHT_STRTAB)
> +      symstrtab =3D (void *) ((grub_addr_t) e + s->sh_offset);
> +}
> +
> +static const char *
> +get_symbolname (Elf_Sym * sym)
> +{
> +  const char *symbolname =3D symstrtab + sym->st_name;
> +
> +  return (*symbolname ? symbolname : NULL);
> +}
> +#endif /* DL_DEBUG */

This would need to be platform-independent. I don't see how this would
be ARM-specific.

> +  tmp =3D *target;
> +  tmp +=3D sym_addr;
> +  *target =3D tmp;


Why not *target +=3D sym_addr and put it inline?

> +grub_err_t
> +reloc_thm_call (grub_uint16_t *target, Elf32_Addr sym_addr)
> +{
> +  grub_int32_t offset, offset_low, offset_high;
> +  grub_uint32_t sign, j1, j2, is_blx;
> +  grub_uint32_t insword, insmask;
> +
> +  /* Extract instruction word in alignment-safe manner */
> +  insword =3D (*target << 16) | (*(target + 1));

Why not use grub_get_unaligned32

> +  insmask =3D 0xf800d000;
> +
> +  /* B.W/BL or BLX? Affects range and expected target state */
> +  if (((insword >> 12) & 0xd) =3D=3D 0xc)
> +    is_blx =3D 1;
> +  else
> +    is_blx =3D 0;
> +
> +  /* If BLX, target symbol must be ARM (target address LSB =3D=3D 0) *=
/
> +  if (is_blx && (sym_addr & 1))
> +    {
> +#ifndef GRUB_UTIL
> +      return grub_error
> +	(GRUB_ERR_BUG, N_("Relocation targeting wrong execution state"));

This would be GRUB_ERR_BAD_MODULE

> +
> +  offset_low =3D -16777216;
> +  offset_high =3D is_blx ? 16777212 : 16777214;

Why not write these values in hex?

> +
> +  /* Extract bitfields from instruction words */
> +  sign =3D (insword >> 26) & 1;
> +  j1 =3D (insword >> 13) & 1;
> +  j2 =3D (insword >> 11) & 1;
> +  offset =3D (sign << 24) | ((~(j1 ^ sign) & 1) << 23) |
> +    ((~(j2 ^ sign) & 1) << 22) |
> +    ((insword & 0x03ff0000) >> 4) | ((insword & 0x000007ff) << 1);
> +
> +  /* Sign adjust and calculate offset */
> +  if (offset & (1 << 24))
> +    offset -=3D (1 << 25);
> +#ifdef GRUB_UTIL
> +  grub_util_info ("    sym_addr =3D 0x%08x", sym_addr);
> +#endif
> +#ifdef GRUB_UTIL
> +  offset +=3D sym_addr;
> +#else
> +  offset +=3D sym_addr - (grub_uint32_t) target;
> +#endif

What is this target? Why is it dependent whether we're in util or not

> +  if ((offset < offset_low) || (offset > offset_high))
> +    {
> +#ifdef GRUB_UTIL
> +      grub_util_error ("Relocation out of range");
> +#else
> +      return grub_error
> +	(GRUB_ERR_OUT_OF_RANGE, N_("THM_CALL Relocation out of range."));

ERR_BAD_MODULE ditto

> +#ifdef GRUB_UTIL
> +#pragma GCC diagnostic ignored "-Wcast-align"
> +  grub_util_info ("    *target =3D 0x%08x", *((unsigned int *)target))=
;
> +#endif

grub_get_unaligned.

> +  *addr =3D insword >> 16;
> +  *(addr + 1) =3D insword & 0xffff;

Use grub_set_unaligned+

> +/*************************************************
> + * Runtime dynamic linker with helper functions. *
> + *************************************************/
> +#ifndef GRUB_UTIL
> +/*
> + * find_segment(): finds a module segment matching sh_info
> + */
> +static grub_dl_segment_t
> +find_segment (grub_dl_segment_t seg, Elf32_Word sh_info)
> +{
> +  for (; seg; seg =3D seg->next)
> +    if (seg->section =3D=3D sh_info)
> +      return seg;
> +
> +  return NULL;
> +}
> +

Could you just put this directly in the code?

> +/*
> + * grub_arch_dl_relocate_symbols():
> + *   Only externally visible function in this file.
> + *   Locates the relocations section of the ELF object, and calls
> + *   do_relocations() to deal with it.
> + */
> +grub_err_t
> +grub_arch_dl_relocate_symbols (grub_dl_t mod, void *ehdr)
> +{
> +  Elf_Ehdr *e =3D ehdr;
> +  Elf_Shdr *s;
> +  unsigned i;
> +
> +  if (!has_symtab (e))
> +    return grub_error (GRUB_ERR_BAD_MODULE, N_("no symbol table"));
> +
> +#ifdef DL_DEBUG
> +  set_symstrtab (e);
> +#endif
> +
> +#define FIRST_SHDR(x) ((Elf_Shdr *) ((grub_addr_t)(x) + (x)->e_shoff))=

> +#define NEXT_SHDR(x, y) ((Elf_Shdr *) ((grub_addr_t)(y) + (x)->e_shent=
size))
> +
> +  for (i =3D 0, s =3D FIRST_SHDR (e); i < e->e_shnum; i++, s =3D NEXT_=
SHDR (e, s))
> +    {
> +      grub_err_t ret;
> +
> +      switch (s->sh_type)
> +	{
> +	case SHT_REL:
> +	  {
> +	    /* Relocations, no addends */
> +	    ret =3D do_relocations (s, e, mod);
> +	    if (ret !=3D GRUB_ERR_NONE)
> +	      return ret;
> +	  }
> +	  break;
> +	case SHT_NULL:
> +	case SHT_PROGBITS:
> +	case SHT_SYMTAB:
> +	case SHT_STRTAB:
> +	case SHT_NOBITS:
> +	case SHT_ARM_ATTRIBUTES:
> +	  break;
> +	case SHT_RELA:
> +	default:
> +	  {
> +	    grub_printf ("unhandled section_type: %d (0x%08x)\n",
> +			 s->sh_type, s->sh_type);
> +	    return GRUB_ERR_NOT_IMPLEMENTED_YET;
> +	  };
> +	}
> +    }


Why is this file much bigger and very different from similar file for
other architectures? Perhaps you should make dl.c malloc in single chunk
like already done for ia64 and ppc. It may simplify the code but
additionally will solve few problems with relocation overflows.

> +
> +#if defined (__arm__)
> +void EXPORT_FUNC (__aeabi_idiv) (void);
> +void EXPORT_FUNC (__aeabi_idivmod) (void);

Are these for all or only 64-bit divisions?

> =3D=3D=3D modified file 'include/grub/symbol.h'
> --- include/grub/symbol.h	2012-05-28 15:49:18 +0000
> +++ include/grub/symbol.h	2013-03-24 12:56:20 +0000
> @@ -29,7 +29,11 @@
> =20
>  #if HAVE_ASM_USCORE
>  #ifdef ASM_FILE
> -# define EXT_C(sym)	_ ## sym
> +# ifndef (__arm__)
> +#  define EXT_C(sym)	_ ## sym
> +# else
> +#  define EXT_C(sym)	% ## sym

Why % ? Shouldn't configure tests adjusted as well?


--------------enig2F4F9E990CF9EABF438D438D
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlFY4rEACgkQNak7dOguQgn1JwEAwXuP8PU7jz2utshic8aKnjEP
1ha+FgTqLZLglwzKybMBAI85pzanvueD5A+rfsNgo7N+nEj1Vkz4amtMBi2xpelo
=he/i
-----END PGP SIGNATURE-----

--------------enig2F4F9E990CF9EABF438D438D--

