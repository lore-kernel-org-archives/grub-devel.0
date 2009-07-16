Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MRTkt-0003Vm-CL
	for mharc-grub-devel@gnu.org; Thu, 16 Jul 2009 12:24:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MRTkr-0003V3-PO
	for grub-devel@gnu.org; Thu, 16 Jul 2009 12:24:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MRTkn-0003SF-Qb
	for grub-devel@gnu.org; Thu, 16 Jul 2009 12:24:21 -0400
Received: from [199.232.76.173] (port=49279 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MRTkn-0003S0-HY
	for grub-devel@gnu.org; Thu, 16 Jul 2009 12:24:17 -0400
Received: from mail-ew0-f217.google.com ([209.85.219.217]:55552)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MRTkl-0007EI-Vn
	for grub-devel@gnu.org; Thu, 16 Jul 2009 12:24:16 -0400
Received: by ewy17 with SMTP id 17so112230ewy.42
	for <grub-devel@gnu.org>; Thu, 16 Jul 2009 09:24:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=7eKu6ckK/yj8s8VS+XUiRANjmEw7LRqLpPqzcncRK8s=;
	b=fKDyF7Qt+AlhxWZsIJqfL3FAVQDrr2IUdE8WvmiccVPt2QIRMj473kYyi0L6t08ITA
	dEyms7eaDztL/tzsWnnSq0xdfPcjpmUn2Yc+G8u+9tj7Vfy5ZMQZCU0TJlAJ8IR9JwLU
	rIJ+bxOeBvB6oYYaDx7K+k1PiGYRDA/umhcFk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=KGBgI57wtWtCuP/UQIkrdZvtDi/ZCRyaZHmVKaLmeaZ3cZZu99nAd+kfOPi1wDd3Hv
	JZFymt+jKE5+h7enWCWU0/ronkYtvu8vsC8JAKeYo2kOBcUvNwg4damdarqYYDn3311S
	5oIeh8h2u8z84Tjy8/9DQo2QuUGiaJZ7bBI34=
MIME-Version: 1.0
Received: by 10.211.195.3 with SMTP id x3mr2666570ebp.33.1247761454509; Thu, 
	16 Jul 2009 09:24:14 -0700 (PDT)
In-Reply-To: <20090715234045.31016.49690.stgit@mj.roinet.com>
References: <20090715234038.31016.40532.stgit@mj.roinet.com>
	<20090715234045.31016.49690.stgit@mj.roinet.com>
Date: Thu, 16 Jul 2009 18:24:14 +0200
Message-ID: <d7ead6de0907160924i4ed9f791q2905353794368de3@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH 2/2] Disable lzo compression, lzma is doing its job just 
	fine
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
X-List-Received-Date: Thu, 16 Jul 2009 16:24:22 -0000

On Thu, Jul 16, 2009 at 1:40 AM, Pavel Roskin<proski@gnu.org> wrote:
> ChangeLog:
>
> =A0 =A0 =A0 =A0* Makefile.in: Remove LIBLZO and enable_lzo.
> =A0 =A0 =A0 =A0* conf/i386-pc.rmk: Remove lzo support.
> =A0 =A0 =A0 =A0* configure.ac: Remove checks for lzo, don't define ENABLE=
_LZMA.
> =A0 =A0 =A0 =A0* include/grub/i386/pc/kernel.h: Define ENABLE_LZMA. =A0Re=
move lzo
> =A0 =A0 =A0 =A0support.
> =A0 =A0 =A0 =A0* kern/i386/pc/lzo1x.S: Remove.
> =A0 =A0 =A0 =A0* kern/i386/pc/startup.S: Remove lzo support.
> =A0 =A0 =A0 =A0* util/i386/pc/grub-mkimage.c: Likewise.
Is there a reason to remove lzo? I know that lzma performs much better
in terms of compression but afaik lzo doesn't create any problems nor
is compiled by default and may be desirable for some users
> ---
> =A0Makefile.in =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 | =A0 =A02
> =A0conf/i386-pc.rmk =A0 =A0 =A0 =A0 =A0 =A0 =A0| =A0 =A06 -
> =A0configure.ac =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0| =A0 26 ---
> =A0include/grub/i386/pc/kernel.h | =A0 =A07 -
> =A0kern/i386/pc/lzo1x.S =A0 =A0 =A0 =A0 =A0| =A0315 ---------------------=
--------------------
> =A0kern/i386/pc/startup.S =A0 =A0 =A0 =A0| =A0 19 --
> =A0util/i386/pc/grub-mkimage.c =A0 | =A0 54 -------
> =A07 files changed, 8 insertions(+), 421 deletions(-)
> =A0delete mode 100644 kern/i386/pc/lzo1x.S
>
> diff --git a/Makefile.in b/Makefile.in
> index 3d208e7..29e347a 100644
> --- a/Makefile.in
> +++ b/Makefile.in
> @@ -94,7 +94,6 @@ HELP2MAN :=3D LANG=3DC $(HELP2MAN) --no-info --source=
=3DFSF
> =A0endif
> =A0AWK =3D @AWK@
> =A0LIBCURSES =3D @LIBCURSES@
> -LIBLZO =3D @LIBLZO@
> =A0YACC =3D @YACC@
> =A0UNIFONT_BDF =3D @UNIFONT_BDF@
>
> @@ -103,7 +102,6 @@ enable_grub_emu =3D @enable_grub_emu@
> =A0enable_grub_emu_usb =3D @enable_grub_emu_usb@
> =A0enable_grub_fstest =3D @enable_grub_fstest@
> =A0enable_grub_pe2elf =3D @enable_grub_pe2elf@
> -enable_lzo =3D @enable_lzo@
> =A0enable_grub_mkfont =3D @enable_grub_mkfont@
> =A0freetype_cflags =3D @freetype_cflags@
> =A0freetype_libs =3D @freetype_libs@
> diff --git a/conf/i386-pc.rmk b/conf/i386-pc.rmk
> index f1915b6..f5bded2 100644
> --- a/conf/i386-pc.rmk
> +++ b/conf/i386-pc.rmk
> @@ -89,14 +89,8 @@ sbin_UTILITIES +=3D grub-emu
> =A0endif
>
> =A0# For grub-mkimage.
> -ifeq ($(enable_lzo), yes)
> -grub_mkimage_SOURCES =3D util/i386/pc/grub-mkimage.c util/misc.c \
> - =A0 =A0 =A0 util/resolve.c
> -grub_mkimage_LDFLAGS =3D $(LIBLZO)
> -else
> =A0grub_mkimage_SOURCES =3D util/i386/pc/grub-mkimage.c util/misc.c \
> =A0 =A0 =A0 =A0util/resolve.c lib/LzmaEnc.c lib/LzFind.c
> -endif
> =A0grub_mkimage_CFLAGS =3D -DGRUB_KERNEL_MACHINE_LINK_ADDR=3D$(GRUB_KERNE=
L_MACHINE_LINK_ADDR)
> =A0util/i386/pc/grub-mkimage.c_DEPENDENCIES =3D Makefile
>
> diff --git a/configure.ac b/configure.ac
> index 8b12c58..66f2b59 100644
> --- a/configure.ac
> +++ b/configure.ac
> @@ -171,32 +171,6 @@ if test x$grub_cv_apple_cc =3D xyes ; then
> =A0 ASFLAGS=3D"$ASFLAGS -DAPPLE_CC=3D1"
> =A0fi
>
> -# Check LZO when compiling for the i386-pc.
> -if test "$target_cpu"-"$platform" =3D i386-pc; then
> - =A0AC_ARG_ENABLE([lzo],
> - =A0 =A0 =A0 =A0 =A0 =A0 [AS_HELP_STRING([--enable-lzo],
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 [use lzo to com=
press kernel (default is lzma)])])
> - =A0[if [ x"$enable_lzo" =3D xyes ]; then
> - =A0 =A0# There are three possibilities. LZO version 2 installed with th=
e name
> - =A0 =A0# liblzo2, with the name liblzo, and LZO version 1.]
> - =A0 =A0AC_DEFINE([ENABLE_LZO], [1], [Use lzo compression])
> - =A0 =A0AC_CHECK_LIB([lzo2], [__lzo_init_v2], [LIBLZO=3D"-llzo2"],
> - =A0 =A0 =A0[AC_CHECK_LIB([lzo], [__lzo_init_v2], [LIBLZO=3D"-llzo"],
> - =A0 =A0 =A0 =A0[AC_CHECK_LIB([lzo], [__lzo_init2], [LIBLZO=3D"-llzo"],
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0[AC_MSG_ERROR([LZO library version 1.02 or l=
ater is required])])])])
> - =A0 =A0AC_SUBST([LIBLZO])
> - =A0 =A0[LIBS=3D"$LIBS $LIBLZO"]
> - =A0 =A0AC_CHECK_FUNC([lzo1x_999_compress], ,
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 [AC_MSG_ERROR([LZO1X-999 must be enabled])]=
)
> -
> - =A0 =A0[# LZO version 2 uses lzo/lzo1x.h, while LZO version 1 uses lzo1=
x.h.]
> - =A0 =A0AC_CHECK_HEADERS([lzo/lzo1x.h lzo1x.h])
> - =A0[else]
> - =A0 =A0AC_DEFINE([ENABLE_LZMA], [1], [Use lzma compression])
> - =A0[fi]
> - =A0AC_SUBST([enable_lzo])
> -fi
> -
> =A0# Check for functions.
> =A0AC_CHECK_FUNCS(posix_memalign memalign asprintf)
>
> diff --git a/include/grub/i386/pc/kernel.h b/include/grub/i386/pc/kernel.=
h
> index 5b9d8dc..e830afa 100644
> --- a/include/grub/i386/pc/kernel.h
> +++ b/include/grub/i386/pc/kernel.h
> @@ -41,11 +41,10 @@
> =A0#define GRUB_KERNEL_MACHINE_DATA_END =A0 =A0 =A0 =A0 =A0 0x5c
>
> =A0/* The size of the first region which won't be compressed. =A0*/
> -#if defined(ENABLE_LZO)
> -#define GRUB_KERNEL_MACHINE_RAW_SIZE =A0 =A0 =A0 =A0 =A0 (GRUB_KERNEL_MA=
CHINE_DATA_END + 0x450)
> -#elif defined(ENABLE_LZMA)
> =A0#define GRUB_KERNEL_MACHINE_RAW_SIZE =A0 =A0 =A0 =A0 =A0 (GRUB_KERNEL_=
MACHINE_DATA_END + 0x5F0)
> -#endif
> +
> +/* Enable LZMA compression */
> +#define ENABLE_LZMA =A0 =A01
>
> =A0#ifndef ASM_FILE
>
> diff --git a/kern/i386/pc/lzo1x.S b/kern/i386/pc/lzo1x.S
> deleted file mode 100644
> index 49ba8cc..0000000
> --- a/kern/i386/pc/lzo1x.S
> +++ /dev/null
> @@ -1,315 +0,0 @@
> -/*
> - * =A0GRUB =A0-- =A0GRand Unified Bootloader
> - * =A0Copyright (C) 1996-2002 Markus Franz Xaver Johannes Oberhumer
> - * =A0Copyright (C) 2003,2007 =A0Free Software Foundation, Inc.
> - *
> - * =A0GRUB is free software: you can redistribute it and/or modify
> - * =A0it under the terms of the GNU General Public License as published =
by
> - * =A0the Free Software Foundation, either version 3 of the License, or
> - * =A0(at your option) any later version.
> - *
> - * =A0GRUB is distributed in the hope that it will be useful,
> - * =A0but WITHOUT ANY WARRANTY; without even the implied warranty of
> - * =A0MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. =A0See the
> - * =A0GNU General Public License for more details.
> - *
> - * =A0You should have received a copy of the GNU General Public License
> - * =A0along with GRUB. =A0If not, see <http://www.gnu.org/licenses/>.
> - */
> -
> -/*
> - * This code was stolen from the files enter.sh, leave.sh, lzo1x_d.sh,
> - * lzo1x_f.s and lzo_asm.h in LZO version 1.08, and was heavily modified
> - * to adapt it to GRUB's requirement.
> - *
> - * See <http://www.oberhumer.com/opensource/lzo/>, for more information
> - * about LZO.
> - */
> -
> -#define INP =A0 =A04+16(%esp)
> -#define INS =A0 =A08+16(%esp)
> -#define OUTP =A0 12+16(%esp)
> -#define NN =A0 =A0 3
> -#define N_3 =A0 =A0%ebp
> -#define N_255 =A0$255
> -#define LODSB =A0movb (%esi), %al ; =A0incl %esi
> -#define NOTL_3(r) =A0 =A0 =A0xorl N_3, r
> -#define MOVSL(r1,r2,x) movl (r1), x ; addl $4, r1 ; movl x, (r2) ; addl =
$4, r2
> -#define COPYL_C(r1,r2,x,rc) =A0 =A09: MOVSL(r1,r2,x) ; decl rc ; jnz 9b
> -#define COPYL(r1,r2,x) COPYL_C(r1,r2,x,%ecx)
> -
> -lzo1x_decompress:
> - =A0 =A0 =A0 pushl =A0 %ebp
> - =A0 =A0 =A0 pushl =A0 %edi
> - =A0 =A0 =A0 pushl =A0 %esi
> - =A0 =A0 =A0 pushl =A0 %ebx
> -
> - =A0 =A0 =A0 cld
> -
> - =A0 =A0 =A0 movl =A0 =A0INP, %esi
> - =A0 =A0 =A0 movl =A0 =A0OUTP, %edi
> - =A0 =A0 =A0 movl =A0 =A0$3, %ebp
> -
> -
> - =A0 =A0 =A0 xorl =A0 =A0%eax, %eax
> - =A0 =A0 =A0 xorl =A0 =A0%ebx, %ebx =A0 =A0 =A0/* high bits 9-32 stay 0 =
*/
> - =A0 =A0 =A0 lodsb
> - =A0 =A0 =A0 cmpb =A0 =A0$17, %al
> - =A0 =A0 =A0 jbe =A0 =A0 .L01
> - =A0 =A0 =A0 subb =A0 =A0$17-NN, %al
> - =A0 =A0 =A0 jmp =A0 =A0 .LFLR
> -
> -
> -/***********************************************************************
> -// literal run
> -************************************************************************=
/
> -
> -0: =A0 =A0 addl =A0 =A0N_255, %eax
> -1: =A0 =A0 movb =A0 =A0(%esi), %bl
> - =A0 =A0 =A0 incl =A0 =A0%esi
> - =A0 =A0 =A0 orb =A0 =A0 %bl, %bl
> - =A0 =A0 =A0 jz =A0 =A0 =A00b
> - =A0 =A0 =A0 leal =A0 =A018+NN(%eax,%ebx), %eax
> - =A0 =A0 =A0 jmp =A0 =A0 3f
> -
> -
> -.L00:
> - =A0 =A0 =A0 LODSB
> -.L01:
> - =A0 =A0 =A0 cmpb =A0 =A0$16, %al
> - =A0 =A0 =A0 jae =A0 =A0 .LMATCH
> -
> - =A0 =A0 =A0 /* a literal run */
> - =A0 =A0 =A0 orb =A0 =A0 %al, %al
> - =A0 =A0 =A0 jz =A0 =A0 =A01b
> - =A0 =A0 =A0 addl =A0 =A0$3+NN, %eax
> -3:
> -.LFLR:
> - =A0 =A0 =A0 movl =A0 =A0%eax, %ecx
> - =A0 =A0 =A0 NOTL_3(%eax)
> - =A0 =A0 =A0 shrl =A0 =A0$2, %ecx
> - =A0 =A0 =A0 andl =A0 =A0N_3, %eax
> - =A0 =A0 =A0 COPYL(%esi,%edi,%edx)
> - =A0 =A0 =A0 subl =A0 =A0%eax, %esi
> - =A0 =A0 =A0 subl =A0 =A0%eax, %edi
> -
> - =A0 =A0 =A0 LODSB
> - =A0 =A0 =A0 cmpb =A0 =A0$16, %al
> - =A0 =A0 =A0 jae =A0 =A0 .LMATCH
> -
> -
> -/***********************************************************************
> -// R1
> -************************************************************************=
/
> -
> - =A0 =A0 =A0 shrl =A0 =A0$2, %eax
> - =A0 =A0 =A0 movb =A0 =A0(%esi), %bl
> - =A0 =A0 =A0 leal =A0 =A0-0x801(%edi), %edx
> - =A0 =A0 =A0 leal =A0 =A0(%eax,%ebx,4), %eax
> - =A0 =A0 =A0 incl =A0 =A0%esi
> - =A0 =A0 =A0 subl =A0 =A0%eax, %edx
> - =A0 =A0 =A0 movl =A0 =A0(%edx), %ecx
> - =A0 =A0 =A0 movl =A0 =A0%ecx, (%edi)
> - =A0 =A0 =A0 addl =A0 =A0N_3, %edi
> - =A0 =A0 =A0 jmp =A0 =A0 .LMDONE
> -
> -
> -/***********************************************************************
> -// M2
> -************************************************************************=
/
> -
> -.LMATCH:
> - =A0 =A0 =A0 cmpb =A0 =A0$64, %al
> - =A0 =A0 =A0 jb =A0 =A0 =A0.LM3MATCH
> -
> - =A0 =A0 =A0 /* a M2 match */
> - =A0 =A0 =A0 movl =A0 =A0%eax, %ecx
> - =A0 =A0 =A0 shrl =A0 =A0$2, %eax
> - =A0 =A0 =A0 leal =A0 =A0-1(%edi), %edx
> - =A0 =A0 =A0 andl =A0 =A0$7, %eax
> - =A0 =A0 =A0 movb =A0 =A0(%esi), %bl
> - =A0 =A0 =A0 shrl =A0 =A0$5, %ecx
> - =A0 =A0 =A0 leal =A0 =A0(%eax,%ebx,8), %eax
> - =A0 =A0 =A0 incl =A0 =A0%esi
> - =A0 =A0 =A0 subl =A0 =A0%eax, %edx
> -
> - =A0 =A0 =A0 addl =A0 =A0$1+3, %ecx
> -
> - =A0 =A0 =A0 cmpl =A0 =A0N_3, %eax
> - =A0 =A0 =A0 jae =A0 =A0 .LCOPYLONG
> - =A0 =A0 =A0 jmp =A0 =A0 .LCOPYBYTE
> -
> -
> -/***********************************************************************
> -// M3
> -************************************************************************=
/
> -
> -0: =A0 =A0 addl =A0 =A0N_255, %eax
> -1: =A0 =A0 movb =A0 =A0(%esi), %bl
> - =A0 =A0 =A0 incl =A0 =A0%esi
> - =A0 =A0 =A0 orb =A0 =A0 %bl, %bl
> - =A0 =A0 =A0 jz =A0 =A0 =A00b
> - =A0 =A0 =A0 leal =A0 =A033+NN(%eax,%ebx), %ecx
> - =A0 =A0 =A0 xorl =A0 =A0%eax, %eax
> - =A0 =A0 =A0 jmp =A0 =A0 3f
> -
> -
> -.LM3MATCH:
> - =A0 =A0 =A0 cmpb =A0 =A0$32, %al
> - =A0 =A0 =A0 jb =A0 =A0 =A0.LM4MATCH
> -
> - =A0 =A0 =A0 /* a M3 match */
> - =A0 =A0 =A0 andl =A0 =A0$31, %eax
> - =A0 =A0 =A0 jz =A0 =A0 =A01b
> - =A0 =A0 =A0 lea =A0 =A0 2+NN(%eax), %ecx
> -3:
> - =A0 =A0 =A0 movw =A0 =A0(%esi), %ax
> - =A0 =A0 =A0 leal =A0 =A0-1(%edi), %edx
> - =A0 =A0 =A0 shrl =A0 =A0$2, %eax
> - =A0 =A0 =A0 addl =A0 =A0$2, %esi
> - =A0 =A0 =A0 subl =A0 =A0%eax, %edx
> -
> - =A0 =A0 =A0 cmpl =A0 =A0N_3, %eax
> - =A0 =A0 =A0 jb =A0 =A0 =A0.LCOPYBYTE
> -
> -
> -/***********************************************************************
> -// copy match
> -************************************************************************=
/
> -
> -.LCOPYLONG: =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 /* copy match using =
longwords */
> - =A0 =A0 =A0 leal =A0 =A0-3(%edi,%ecx), %eax
> - =A0 =A0 =A0 shrl =A0 =A0$2, %ecx
> - =A0 =A0 =A0 COPYL(%edx,%edi,%ebx)
> - =A0 =A0 =A0 movl =A0 =A0%eax, %edi
> - =A0 =A0 =A0 xorl =A0 =A0%ebx, %ebx
> -
> -.LMDONE:
> - =A0 =A0 =A0 movb =A0 =A0-2(%esi), %al
> - =A0 =A0 =A0 andl =A0 =A0N_3, %eax
> - =A0 =A0 =A0 jz =A0 =A0 =A0.L00
> -.LFLR3:
> - =A0 =A0 =A0 movl =A0 =A0(%esi), %edx
> - =A0 =A0 =A0 addl =A0 =A0%eax, %esi
> - =A0 =A0 =A0 movl =A0 =A0%edx, (%edi)
> - =A0 =A0 =A0 addl =A0 =A0%eax, %edi
> -
> - =A0 =A0 =A0 LODSB
> - =A0 =A0 =A0 jmp =A0 =A0 .LMATCH
> -
> -
> -.LCOPYBYTE: =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 /* copy match using =
bytes */
> - =A0 =A0 =A0 xchgl =A0 %edx,%esi
> - =A0 =A0 =A0 subl =A0 =A0N_3,%ecx
> -
> - =A0 =A0 =A0 rep
> - =A0 =A0 =A0 movsb
> - =A0 =A0 =A0 movl =A0 =A0%edx, %esi
> - =A0 =A0 =A0 jmp =A0 =A0 .LMDONE
> -
> -
> -/***********************************************************************
> -// M4
> -************************************************************************=
/
> -
> -0: =A0 =A0 addl =A0 =A0N_255, %ecx
> -1: =A0 =A0 movb =A0 =A0(%esi), %bl
> - =A0 =A0 =A0 incl =A0 =A0%esi
> - =A0 =A0 =A0 orb =A0 =A0 %bl, %bl
> - =A0 =A0 =A0 jz =A0 =A0 =A00b
> - =A0 =A0 =A0 leal =A0 =A09+NN(%ebx,%ecx), %ecx
> - =A0 =A0 =A0 jmp =A0 =A0 3f
> -
> -
> -.LM4MATCH:
> - =A0 =A0 =A0 cmpb =A0 =A0$16, %al
> - =A0 =A0 =A0 jb =A0 =A0 =A0.LM1MATCH
> -
> - =A0 =A0 =A0 /* a M4 match */
> - =A0 =A0 =A0 movl =A0 =A0%eax, %ecx
> - =A0 =A0 =A0 andl =A0 =A0$8, %eax
> - =A0 =A0 =A0 shll =A0 =A0$13, %eax =A0 =A0 =A0 /* save in bit 16 */
> - =A0 =A0 =A0 andl =A0 =A0$7, %ecx
> - =A0 =A0 =A0 jz =A0 =A0 =A01b
> - =A0 =A0 =A0 addl =A0 =A0$2+NN, %ecx
> -3:
> - =A0 =A0 =A0 movw =A0 =A0(%esi), %ax
> - =A0 =A0 =A0 addl =A0 =A0$2, %esi
> - =A0 =A0 =A0 leal =A0 =A0-0x4000(%edi), %edx
> - =A0 =A0 =A0 shrl =A0 =A0$2, %eax
> - =A0 =A0 =A0 jz =A0 =A0 =A0.LEOF
> - =A0 =A0 =A0 subl =A0 =A0%eax, %edx
> - =A0 =A0 =A0 jmp =A0 =A0 .LCOPYLONG
> -
> -
> -/***********************************************************************
> -// M1
> -************************************************************************=
/
> -
> -.LM1MATCH:
> - =A0 =A0 =A0 /* a M1 match */
> - =A0 =A0 =A0 shrl =A0 =A0$2, %eax
> - =A0 =A0 =A0 movb =A0 =A0(%esi), %bl
> - =A0 =A0 =A0 leal =A0 =A0-1(%edi), %edx
> - =A0 =A0 =A0 leal =A0 =A0(%eax,%ebx,4), %eax
> - =A0 =A0 =A0 incl =A0 =A0%esi
> - =A0 =A0 =A0 subl =A0 =A0%eax, %edx
> -
> - =A0 =A0 =A0 movb =A0 =A0(%edx), %al =A0 =A0 /* we must use this because=
 edx can be edi-1 */
> - =A0 =A0 =A0 movb =A0 =A0%al, (%edi)
> - =A0 =A0 =A0 movb =A0 =A01(%edx), %bl
> - =A0 =A0 =A0 movb =A0 =A0%bl, 1(%edi)
> - =A0 =A0 =A0 addl =A0 =A0$2, %edi
> - =A0 =A0 =A0 jmp =A0 =A0 .LMDONE
> -
> -
> -/***********************************************************************
> -//
> -************************************************************************=
/
> -
> -.LEOF:
> -/**** =A0xorl =A0 =A0%eax,%eax =A0 =A0 =A0 =A0 =A0eax=3D0 from above */
> -
> - =A0 =A0 =A0 cmpl =A0 =A0$3+NN, %ecx =A0 =A0 /* ecx must be 3/6 */
> - =A0 =A0 =A0 setnz =A0 %al
> -
> - =A0 =A0 =A0 /* check compressed size */
> - =A0 =A0 =A0 movl =A0 =A0INP, %edx
> - =A0 =A0 =A0 addl =A0 =A0INS, %edx
> - =A0 =A0 =A0 cmpl =A0 =A0%edx, %esi =A0 =A0 =A0 /* check compressed size=
 */
> - =A0 =A0 =A0 ja =A0 =A0 =A0.L_input_overrun
> - =A0 =A0 =A0 jb =A0 =A0 =A0.L_input_not_consumed
> -
> -.L_leave:
> - =A0 =A0 =A0 negl =A0 =A0%eax
> - =A0 =A0 =A0 jnz =A0 =A0 1f
> -
> - =A0 =A0 =A0 subl =A0 =A0OUTP, %edi =A0 =A0 =A0 /* write back the uncomp=
ressed size */
> - =A0 =A0 =A0 movl =A0 =A0%edi, %eax
> -
> -1: =A0 =A0 popl =A0 =A0%ebx
> - =A0 =A0 =A0 popl =A0 =A0%esi
> - =A0 =A0 =A0 popl =A0 =A0%edi
> - =A0 =A0 =A0 popl =A0 =A0%ebp
> - =A0 =A0 =A0 ret
> -
> -.L_input_not_consumed:
> - =A0 =A0 =A0 =A0movl =A0 =A0$8, %eax =A0 =A0 =A0 =A0 /* LZO_E_INPUT_NOT_=
CONSUMED */
> - =A0 =A0 =A0 =A0jmp =A0 =A0 .L_leave
> -
> -.L_input_overrun:
> - =A0 =A0 =A0 =A0movl =A0 =A0$4, %eax =A0 =A0 =A0 =A0 /* LZO_E_INPUT_OVER=
RUN */
> - =A0 =A0 =A0 =A0jmp =A0 =A0 .L_leave
> -
> -#undef INP
> -#undef INS
> -#undef OUTP
> -#undef NN
> -#undef NN
> -#undef N_3
> -#undef N_255
> -#undef LODSB
> -#undef NOTL_3
> -#undef MOVSL
> -#undef COPYL_C
> -#undef COPYL
> diff --git a/kern/i386/pc/startup.S b/kern/i386/pc/startup.S
> index 171fbea..be258fb 100644
> --- a/kern/i386/pc/startup.S
> +++ b/kern/i386/pc/startup.S
> @@ -210,20 +210,7 @@ codestart:
> =A0 =A0 =A0 =A0incl =A0 =A0%eax
> =A0 =A0 =A0 =A0call =A0 =A0EXT_C(grub_gate_a20)
>
> -#if defined(ENABLE_LZO)
> - =A0 =A0 =A0 /* decompress the compressed part and put the result at 1MB=
 */
> - =A0 =A0 =A0 movl =A0 =A0$GRUB_MEMORY_MACHINE_DECOMPRESSION_ADDR, %esi
> - =A0 =A0 =A0 movl =A0 =A0$(_start + GRUB_KERNEL_MACHINE_RAW_SIZE), %edi
> -
> - =A0 =A0 =A0 pushl =A0 %esi
> - =A0 =A0 =A0 pushl =A0 EXT_C(grub_compressed_size)
> - =A0 =A0 =A0 pushl =A0 %edi
> - =A0 =A0 =A0 call =A0 =A0lzo1x_decompress
> - =A0 =A0 =A0 addl =A0 =A0$12, %esp
> -
> - =A0 =A0 =A0 movl =A0 =A0%eax, %ecx
> - =A0 =A0 =A0 cld
> -#elif defined(ENABLE_LZMA)
> +#ifdef ENABLE_LZMA
> =A0 =A0 =A0 =A0movl =A0 =A0$GRUB_MEMORY_MACHINE_DECOMPRESSION_ADDR, %edi
> =A0 =A0 =A0 =A0movl =A0 =A0$(_start + GRUB_KERNEL_MACHINE_RAW_SIZE), %esi
> =A0 =A0 =A0 =A0pushl =A0 %edi
> @@ -451,9 +438,7 @@ gate_a20_check_state:
> =A0 =A0 =A0 =A0popl =A0 =A0%ebx
> =A0 =A0 =A0 =A0ret
>
> -#if defined(ENABLE_LZO)
> -#include "lzo1x.S"
> -#elif defined(ENABLE_LZMA)
> +#ifdef ENABLE_LZMA
> =A0#include "lzma_decode.S"
> =A0#endif
>
> diff --git a/util/i386/pc/grub-mkimage.c b/util/i386/pc/grub-mkimage.c
> index ee1af82..b81392c 100644
> --- a/util/i386/pc/grub-mkimage.c
> +++ b/util/i386/pc/grub-mkimage.c
> @@ -36,57 +36,9 @@
> =A0#define _GNU_SOURCE =A0 =A01
> =A0#include <getopt.h>
>
> -#if defined(ENABLE_LZO)
> -
> -#if defined(HAVE_LZO_LZO1X_H)
> -# include <lzo/lzo1x.h>
> -#elif defined(HAVE_LZO1X_H)
> -# include <lzo1x.h>
> -#endif
> -
> -#elif defined(ENABLE_LZMA)
> -
> +#ifdef ENABLE_LZMA
> =A0#include <grub/lib/LzmaEnc.h>
>
> -#endif
> -
> -#if defined(ENABLE_LZO)
> -
> -static void
> -compress_kernel (char *kernel_img, size_t kernel_size,
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0char **core_img, size_t *core_size)
> -{
> - =A0lzo_uint size;
> - =A0char *wrkmem;
> -
> - =A0if (kernel_size < GRUB_KERNEL_MACHINE_RAW_SIZE)
> - =A0 =A0grub_util_error ("the core image is too small");
> -
> - =A0if (lzo_init () !=3D LZO_E_OK)
> - =A0 =A0grub_util_error ("cannot initialize LZO");
> -
> - =A0*core_img =3D xmalloc (kernel_size + kernel_size / 64 + 16 + 3);
> - =A0wrkmem =3D xmalloc (LZO1X_999_MEM_COMPRESS);
> -
> - =A0memcpy (*core_img, kernel_img, GRUB_KERNEL_MACHINE_RAW_SIZE);
> -
> - =A0grub_util_info ("compressing the core image");
> - =A0if (lzo1x_999_compress ((const lzo_byte *) (kernel_img
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0=
 =A0 =A0 =A0 =A0 + GRUB_KERNEL_MACHINE_RAW_SIZE),
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 kernel_size - GRUB_KERN=
EL_MACHINE_RAW_SIZE,
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 (lzo_byte *) (*core_img
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0=
 =A0 + GRUB_KERNEL_MACHINE_RAW_SIZE),
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 &size, wrkmem)
> - =A0 =A0 =A0!=3D LZO_E_OK)
> - =A0 =A0grub_util_error ("cannot compress the kernel image");
> -
> - =A0free (wrkmem);
> -
> - =A0*core_size =3D (size_t) size + GRUB_KERNEL_MACHINE_RAW_SIZE;
> -}
> -
> -#elif defined(ENABLE_LZMA)
> -
> =A0static void *SzAlloc(void *p, size_t size) { p =3D p; return xmalloc(s=
ize); }
> =A0static void SzFree(void *p, void *address) { p =3D p; free(address); }
> =A0static ISzAlloc g_Alloc =3D { SzAlloc, SzFree };
> @@ -124,7 +76,7 @@ compress_kernel (char *kernel_img, size_t kernel_size,
> =A0 *core_size +=3D GRUB_KERNEL_MACHINE_RAW_SIZE;
> =A0}
>
> -#else
> +#else =A0/* No lzma compression */
>
> =A0static void
> =A0compress_kernel (char *kernel_img, size_t kernel_size,
> @@ -135,7 +87,7 @@ compress_kernel (char *kernel_img, size_t kernel_size,
> =A0 *core_size =3D kernel_size;
> =A0}
>
> -#endif
> +#endif /* No lzma compression */
>
> =A0static void
> =A0generate_image (const char *dir, char *prefix, FILE *out, char *mods[]=
,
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


