Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hXjq8-0002ii-Uv
	for mharc-grub-devel@gnu.org; Mon, 03 Jun 2019 06:05:16 -0400
Received: from eggs.gnu.org ([209.51.188.92]:33864)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1hXjq5-0002gx-UP
	for grub-devel@gnu.org; Mon, 03 Jun 2019 06:05:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1hXjq2-0004zz-89
	for grub-devel@gnu.org; Mon, 03 Jun 2019 06:05:13 -0400
Received: from mail-wr1-x444.google.com ([2a00:1450:4864:20::444]:42375)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1hXjq1-0004wi-SI
	for grub-devel@gnu.org; Mon, 03 Jun 2019 06:05:10 -0400
Received: by mail-wr1-x444.google.com with SMTP id o12so4237215wrj.9
	for <grub-devel@gnu.org>; Mon, 03 Jun 2019 03:05:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:content-transfer-encoding:in-reply-to
	:user-agent; bh=j2Winx4sM4F6LDAPhn+ZNFJ+foiNVwnXXPj5QjBafpY=;
	b=hhNemQkSjf2HY1ERqPh6cXOMJ+zQUwtShV0bk/Kh6i16ZP7KS9ZzGWs8dvaodmYAmV
	8Pp7CvdPqxNmBy0uCqweqHDuR2e3PkK4xqwcBKzNlmoRfJI7oUYlSDQPKK34Z7nIn+0W
	0fz+f8oZSt+oBuxjG65zgMyEcOdZ53+t0UPMbwnrNQsJhgVYhUZo1X+f9Fahs/1XOdEE
	hH/FyzHBZP5iOqsfhaH3l1Y6gprdm/ptnUWD1ldCkYXVutJFmvolsYheKt5gKcTZlukU
	7u6ELG2pmj04r6kGpR4ceiuaR9t9u0kd+K0cYgM3/wiLup+ccpRs0tj6JVeyuG7E7T1g
	9Fvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:content-transfer-encoding
	:in-reply-to:user-agent;
	bh=j2Winx4sM4F6LDAPhn+ZNFJ+foiNVwnXXPj5QjBafpY=;
	b=l5uMYwi2yqkkiCiVf0GYjkW/onOkaDnHg16bcUVEG9JKM/cmHDWE0wrNLT3U/+jggR
	31mgrJWu4PiYmm7S0FGSV1Gu+0S0vzicjXMQV4wnq6XaBd152rvsvPzk+f3tfVtrVN6R
	KJHPk4gPrWNirhhjH8JORLnlXXw3QmK6e1fKz94V0eY6gvFxn8pFWn6AwQjLkMQxltii
	LJx1PJrBBXzfEgfk5B3iuxtGiCcP1+aNajIN6M8qkUdkWdwxi3oeqecO5RGLYvazwrSo
	i6kXeynXFUxmihQtnTaXYY/F9GfpiflmUBZvYZapYKIBaFuGByaK4x3ZII1JVNVSEbUl
	NR5Q==
X-Gm-Message-State: APjAAAUHOD+UA2rmx0lyTdrM/XfiHNtalNEa/7uafDyc+mmbsTECpoKb
	oerBASA3ReFMIW5SMfS9HZ84NBtMJao=
X-Google-Smtp-Source: APXvYqw9j3AiZwuMW+ME1ZTL6QmU1NMIx+hht64HHjPboeGwdbvclVrpeeYCw3VCU8w/+QZfC01B1g==
X-Received: by 2002:adf:f909:: with SMTP id b9mr16170021wrr.119.1559556307332; 
	Mon, 03 Jun 2019 03:05:07 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	v15sm6608938wrt.25.2019.06.03.03.05.06
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Mon, 03 Jun 2019 03:05:06 -0700 (PDT)
Date: Mon, 3 Jun 2019 11:05:04 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Eric McCorkle <eric@metricspace.net>
Subject: Re: FreeBSD port work
Message-ID: <20190603100504.arsbmwrwiofoy5mk@bivouac.eciton.net>
References: <da0b5dcc-8365-6698-3024-eaec4e794e5f@metricspace.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <da0b5dcc-8365-6698-3024-eaec4e794e5f@metricspace.net>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::444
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
X-List-Received-Date: Mon, 03 Jun 2019 10:05:16 -0000

Hi Eric,

On Fri, May 31, 2019 at 07:22:26AM -0400, Eric McCorkle wrote:
> I've been doing some work to refurbish the FreeBSD port, and I may take
> over maintaining it.  I also want to modify GRUB to pass GELI keys into
> the kernel using the newer keybuf mechanism, but that's later (I posted
> about this a while back).
>=20
> Attached are some quick-and-dirty patches I created for getting the
> updated port to build in the FreeBSD ports tree.  Note: there's a
> "force-label" flag in the grub-install utility which is currently
> unimplemented; the old version used a kind of script, but the newer one
> is a C file, and I need to do more investigation to figure out how to
> implement it in the C file.
>=20
> If people think any of these patches should go into the main tree, let
> me know what I need to do, or how I need to polish them up first and
> I'll get it done

Well, feels a bit silly to deal with the other main BSDs and not
FreeBSD... (especially as it looks like it was supported at some point
in the past).

Most of the below is out of my area of knowledge, but the patch seems
to have some whitespace-only changes (pointed out individually below)
that should probably be filtered out separately, or dropped.

There are probably also some uses of the __FreeBSD__ #define that need
to be cleaned up in the codebase - like the bit in util/getroot.c that
opens with
#if defined(__NetBSD__) || defined(__OpenBSD__)
and ends with
#endif /* defined(__NetBSD__) || defined(__FreeBSD__) || #defined(__FreeBSD=
_kernel__) */

And if you could send the patches out as a series with git send-email,
threaded mode with a cover letter, that would also be helpful.

A few comments inline.

> --- build-aux/test-driver.o	2013-07-29 08:36:33.775875020 -0400
> +++ build-aux/test-driver	2013-07-29 08:35:04.085870311 -0400
> @@ -0,0 +1,127 @@
> +#! /bin/sh
> +# test-driver - basic testsuite driver script.
> +
> +scriptversion=3D2012-06-27.10; # UTC
> +
> +# Copyright (C) 2011-2013 Free Software Foundation, Inc.
> +#
> +# This program is free software; you can redistribute it and/or modify
> +# it under the terms of the GNU General Public License as published by
> +# the Free Software Foundation; either version 2, or (at your option)
> +# any later version.
> +#
> +# This program is distributed in the hope that it will be useful,
> +# but WITHOUT ANY WARRANTY; without even the implied warranty of
> +# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> +# GNU General Public License for more details.
> +#
> +# You should have received a copy of the GNU General Public License
> +# along with this program.  If not, see <http://www.gnu.org/licenses/>.
> +
> +# As a special exception to the GNU General Public License, if you
> +# distribute this file as part of a program that contains a
> +# configuration script generated by Autoconf, you may include it under
> +# the same distribution terms that you use for the rest of that program.
> +
> +# This file is maintained in Automake, please report
> +# bugs to <bug-automake@gnu.org> or send patches to
> +# <automake-patches@gnu.org>.
> +
> +# Make unconditional expansion of undefined variables an error.  This
> +# helps a lot in preventing typo-related bugs.
> +set -u
> +
> +usage_error ()
> +{
> +  echo "$0: $*" >&2
> +  print_usage >&2
> +  exit 2
> +}
> +
> +print_usage ()
> +{
> +  cat <<END
> +Usage:
> +  test-driver --test-name=3DNAME --log-file=3DPATH --trs-file=3DPATH
> +              [--expect-failure=3D{yes|no}] [--color-tests=3D{yes|no}]
> +              [--enable-hard-errors=3D{yes|no}] [--] TEST-SCRIPT
> +The '--test-name', '--log-file' and '--trs-file' options are mandatory.
> +END
> +}
> +
> +# TODO: better error handling in option parsing (in particular, ensure
> +# TODO: $log_file, $trs_file and $test_name are defined).
> +test_name=3D # Used for reporting.
> +log_file=3D  # Where to save the output of the test script.
> +trs_file=3D  # Where to save the metadata of the test run.
> +expect_failure=3Dno
> +color_tests=3Dno
> +enable_hard_errors=3Dyes
> +while test $# -gt 0; do
> +  case $1 in
> +  --help) print_usage; exit $?;;
> +  --version) echo "test-driver $scriptversion"; exit $?;;
> +  --test-name) test_name=3D$2; shift;;
> +  --log-file) log_file=3D$2; shift;;
> +  --trs-file) trs_file=3D$2; shift;;
> +  --color-tests) color_tests=3D$2; shift;;
> +  --expect-failure) expect_failure=3D$2; shift;;
> +  --enable-hard-errors) enable_hard_errors=3D$2; shift;;
> +  --) shift; break;;
> +  -*) usage_error "invalid option: '$1'";;
> +  esac
> +  shift
> +done
> +
> +if test $color_tests =3D yes; then
> +  # Keep this in sync with 'lib/am/check.am:$(am__tty_colors)'.
> +  red=3D'=1B[0;31m' # Red.
> +  grn=3D'=1B[0;32m' # Green.
> +  lgn=3D'=1B[1;32m' # Light green.
> +  blu=3D'=1B[1;34m' # Blue.
> +  mgn=3D'=1B[0;35m' # Magenta.
> +  std=3D'=1B[m'     # No color.
> +else
> +  red=3D grn=3D lgn=3D blu=3D mgn=3D std=3D
> +fi
> +
> +do_exit=3D'rm -f $log_file $trs_file; (exit $st); exit $st'
> +trap "st=3D129; $do_exit" 1
> +trap "st=3D130; $do_exit" 2
> +trap "st=3D141; $do_exit" 13
> +trap "st=3D143; $do_exit" 15
> +
> +# Test script is run here.
> +"$@" >$log_file 2>&1
> +estatus=3D$?
> +if test $enable_hard_errors =3D no && test $estatus -eq 99; then
> +  estatus=3D1
> +fi
> +
> +case $estatus:$expect_failure in
> +  0:yes) col=3D$red res=3DXPASS recheck=3Dyes gcopy=3Dyes;;
> +  0:*)   col=3D$grn res=3DPASS  recheck=3Dno  gcopy=3Dno;;
> +  77:*)  col=3D$blu res=3DSKIP  recheck=3Dno  gcopy=3Dyes;;
> +  99:*)  col=3D$mgn res=3DERROR recheck=3Dyes gcopy=3Dyes;;
> +  *:yes) col=3D$lgn res=3DXFAIL recheck=3Dno  gcopy=3Dyes;;
> +  *:*)   col=3D$red res=3DFAIL  recheck=3Dyes gcopy=3Dyes;;
> +esac
> +
> +# Report outcome to console.
> +echo "${col}${res}${std}: $test_name"
> +
> +# Register the test result, and other relevant metadata.
> +echo ":test-result: $res" > $trs_file
> +echo ":global-test-result: $res" >> $trs_file
> +echo ":recheck: $recheck" >> $trs_file
> +echo ":copy-in-global-log: $gcopy" >> $trs_file
> +
> +# Local Variables:
> +# mode: shell-script
> +# sh-indentation: 2
> +# eval: (add-hook 'write-file-hooks 'time-stamp)
> +# time-stamp-start: "scriptversion=3D"
> +# time-stamp-format: "%:y-%02m-%02d.%02H"
> +# time-stamp-time-zone: "UTC"
> +# time-stamp-end: "; # UTC"
> +# End:

> --- configure.ac.orig	2017-04-24 07:30:15.000000000 -0400
> +++ configure.ac	2019-05-27 13:03:39.615962000 -0400
> @@ -1787,19 +1787,26 @@
> =20
>  if test x"$libzfs_excuse" =3D x ; then
>    # Only check for system headers if libzfs support has not been disable=
d.
> -  AC_CHECK_HEADERS(libzfs.h libnvpair.h)
> +  AC_CHECK_HEADERS(libzfs.h libnvpair.h, [], [], [
> +#include <stdint.h>
> +
> +typedef unsigned int uint_t;
> +typedef uint64_t hrtime_t;
> +typedef unsigned char uchar_t;
> +typedef int boolean_t;

I see these four lines repeated a couple of times below as well, but I
don't see any code in the tree making use of them. What are they
needed for? Is there some common header (i.e. grub/cpu/freebsd.h)
where they could go?

> +])
>  fi
> =20
>  if test x"$libzfs_excuse" =3D x ; then
>    AC_CHECK_LIB([zfs], [libzfs_init],
>                 [],
> -               [libzfs_excuse=3D"need zfs library"])
> +               [libzfs_excuse=3D"need zfs library"], [-lavl -lnvpair -lu=
util -lm])
>  fi
> =20
>  if test x"$libzfs_excuse" =3D x ; then
>    AC_CHECK_LIB([nvpair], [nvlist_lookup_string],
>                 [],
> -               [libzfs_excuse=3D"need nvpair library"])
> +               [libzfs_excuse=3D"need nvpair library"], [-lavl -lnvpair =
-luutil -lm])
>  fi
> =20
>  if test x"$enable_libzfs" =3D xyes && test x"$libzfs_excuse" !=3D x ; th=
en
> @@ -1812,6 +1819,9 @@
>    AC_DEFINE([HAVE_LIBZFS], [1],
>              [Define to 1 if you have the ZFS library.])
>    LIBNVPAIR=3D"-lnvpair"
> +  if test x$host_kernel =3D xkfreebsd; then
> +    LIBNVPAIR=3D"$LIBNVPAIR -lavl -luutil -lm"
> +  fi
>    AC_DEFINE([HAVE_LIBNVPAIR], [1],
>              [Define to 1 if you have the NVPAIR library.])
>  fi

> --- grub-core/gnulib/argp-fmtstream.c.orig
> +++ grub-core/gnulib/argp-fmtstream.c
> @@ -47,7 +47,11 @@
>  #endif
> =20
>  #define INIT_BUF_SIZE 200
> +#ifdef __FreeBSD__
> +#define PRINTF_SIZE_GUESS 32767
> +#else
>  #define PRINTF_SIZE_GUESS 150
> +#endif
>  =0C
>  /* Return an argp_fmtstream that outputs to STREAM, and which prefixes l=
ines
>     written on it with LMARGIN spaces and limits them to RMARGIN columns

> --- grub-core/gnulib/Makefile.am.orig	2019-05-27 11:52:29.110850000 -0400
> +++ grub-core/gnulib/Makefile.am	2019-05-27 11:52:58.816985000 -0400
> @@ -394,7 +394,7 @@
>  	  case '$(host_os)' in \
>  	    darwin[56]*) \
>  	      need_charset_alias=3Dtrue ;; \
> -	    darwin* | cygwin* | mingw* | pw32* | cegcc*) \
> +	    darwin* | cygwin* | mingw* | pw32* | cegcc* | freebsd*) \
>  	      need_charset_alias=3Dfalse ;; \
>  	    *) \
>  	      need_charset_alias=3Dtrue ;; \

> --- grub-core/lib/libgcrypt_wrap/cipher_wrap.h.orig	2019-05-27 20:34:31.4=
65879000 -0400
> +++ grub-core/lib/libgcrypt_wrap/cipher_wrap.h	2019-05-27 20:34:45.184492=
000 -0400
> @@ -41,6 +41,8 @@
> =20
>  #define CIPHER_INFO_NO_WEAK_KEY    1
> =20
> +typedef uint64_t u64;
> +
>  #define HAVE_U64_TYPEDEF 1
> =20
>  /* Selftests are in separate modules.  */

> --- grub-core/osdep/unix/getroot.c.orig	2019-05-27 20:10:57.082707000 -04=
00
> +++ grub-core/osdep/unix/getroot.c	2019-05-27 20:11:08.847003000 -0400
> @@ -57,6 +57,11 @@
>  #include <sys/sysmacros.h>
>  #endif
> =20
> +typedef unsigned int uint_t;
> +typedef unsigned char uchar_t;
> +typedef int boolean_t;
> +typedef uint64_t hrtime_t;
> +
>  #if defined(HAVE_LIBZFS) && defined(HAVE_LIBNVPAIR)
>  # include <grub/util/libzfs.h>
>  # include <grub/util/libnvpair.h>
>=20

> --- include/grub/util/libzfs.h.orig
> +++ include/grub/util/libzfs.h
> @@ -22,6 +22,9 @@
>  #include <config.h>
> =20
>  #ifdef HAVE_LIBZFS_H
> +#ifdef __FreeBSD__
> +typedef int boolean_t;
> +#endif
>  #include <libzfs.h>
>  #else /* ! HAVE_LIBZFS_H */
> =20

> --- po/POTFILES.in.orig	2017-04-24 07:30:19.000000000 -0400
> +++ po/POTFILES.in	2019-05-27 12:18:39.807865000 -0400
> @@ -195,6 +195,7 @@
>  ./grub-core/fs/zfs/zfs_fletcher.c
>  ./grub-core/fs/zfs/zfs_lz4.c
>  ./grub-core/fs/zfs/zfs_lzjb.c
> +./grub-core/fs/zfs/zfs_lz4.c

This seems to add a file already existing 2 lines up.

>  ./grub-core/fs/zfs/zfs_sha256.c
>  ./grub-core/fs/zfs/zfscrypt.c
>  ./grub-core/fs/zfs/zfsinfo.c

> --- util/getroot.c.orig	2019-05-27 20:08:06.552358000 -0400
> +++ util/getroot.c	2019-05-27 20:08:26.241007000 -0400
> @@ -47,6 +47,11 @@
> =20
>  #include <sys/types.h>
> =20
> +typedef unsigned int uint_t;
> +typedef unsigned char uchar_t;
> +typedef int boolean_t;
> +typedef uint64_t hrtime_t;
> +
>  #if defined(HAVE_LIBZFS) && defined(HAVE_LIBNVPAIR)
>  # include <grub/util/libzfs.h>
>  # include <grub/util/libnvpair.h>

> --- util/grub-install.c.orig	2019-05-27 19:38:03.316491000 -0400
> +++ util/grub-install.c	2019-05-27 19:48:33.778506000 -0400
> @@ -45,6 +45,8 @@
> =20
>  #include <string.h>
> =20
> +#include <sys/utsname.h>
> +
>  #pragma GCC diagnostic ignored "-Wmissing-prototypes"
>  #pragma GCC diagnostic ignored "-Wmissing-declarations"
>  #include <argp.h>
> @@ -63,6 +65,7 @@
>  static char *bootdir =3D NULL;
>  static int allow_floppy =3D 0;
>  static int force_file_id =3D 0;
> +static int force_fs_label =3D 0;
>  static char *disk_module =3D NULL;
>  static char *efidir =3D NULL;
>  static char *macppcdir =3D NULL;
> @@ -86,17 +89,18 @@
>      OPTION_ROOT_DIRECTORY,
>      OPTION_TARGET,
>      OPTION_SETUP,
> -    OPTION_MKRELPATH,=20
> -    OPTION_MKDEVICEMAP,=20
> -    OPTION_PROBE,=20
> -    OPTION_EDITENV,=20
> -    OPTION_ALLOW_FLOPPY,=20
> -    OPTION_RECHECK,=20
> +    OPTION_MKRELPATH,
> +    OPTION_MKDEVICEMAP,
> +    OPTION_PROBE,
> +    OPTION_EDITENV,
> +    OPTION_ALLOW_FLOPPY,
> +    OPTION_RECHECK,

Getting rid of trailing whitespace is always good, but it should be a
separate patch. Same applies to rest of this file.

>      OPTION_FeORCE,
>      OPTION_FORCE_FILE_ID,
> -    OPTION_NO_NVRAM,=20
> -    OPTION_REMOVABLE,=20
> -    OPTION_BOOTLOADER_ID,=20
> +    OPTION_FORCE_LABEL,
> +    OPTION_NO_NVRAM,
> +    OPTION_REMOVABLE,
> +    OPTION_BOOTLOADER_ID,
>      OPTION_EFI_DIRECTORY,
>      OPTION_FONT,
>      OPTION_DEBUG,
> @@ -114,13 +118,16 @@
> =20
>  static int fs_probe =3D 1;
> =20
> -static error_t=20
> +static error_t
>  argp_parser (int key, char *arg, struct argp_state *state)
>  {
>    if (grub_install_parse (key, arg))
>      return 0;
>    switch (key)
>      {
> +    case OPTION_FORCE_LABEL:
> +      force_fs_label =3D 1;
> +      return 0;
>      case OPTION_FORCE_FILE_ID:
>        force_file_id =3D 1;
>        return 0;
> @@ -272,6 +279,8 @@
>     N_("install even if problems are detected"), 2},
>    {"force-file-id", OPTION_FORCE_FILE_ID, 0, 0,
>     N_("use identifier file even if UUID is available"), 2},
> +  {"force-label", OPTION_FORCE_LABEL, 0, 0,
> +   N_("use filesystem label even if UUID is available"), 2},
>    {"disk-module", OPTION_DISK_MODULE, N_("MODULE"), 0,
>     N_("disk module to use (biosdisk or native). "
>        "This option is only available on BIOS target."), 2},
> @@ -362,7 +371,7 @@
>    N_("Install GRUB on your drive.")"\v"
>    N_("INSTALL_DEVICE must be system device filename.\n"
>       "%s copies GRUB images into %s.  On some platforms, it"
> -     " may also install GRUB into the boot sector."),=20
> +     " may also install GRUB into the boot sector."),
>    NULL, help_filter, NULL
>  };
> =20
> @@ -389,13 +398,20 @@
>  push_partmap_module (const char *map, void *data __attribute__ ((unused)=
))
>  {
>    char buf[50];
> +  struct utsname name;
> =20
> -  if (strcmp (map, "openbsd") =3D=3D 0 || strcmp (map, "netbsd") =3D=3D =
0)
> +  if (strcmp (map, "openbsd") =3D=3D 0 || strcmp (map, "netbsd") =3D=3D =
0 ||
> +      strcmp (map, "freebsd") =3D=3D 0)

Why is both this

>      {
>        grub_install_push_module ("part_bsd");
>        return;
>      }
> =20
> +  if (uname (&name) =3D=3D 0 && strcmp (name.sysname, "FreeBSD") =3D=3D =
0)

and this needed?

> +    {
> +      grub_install_push_module ("part_bsd");
> +    }
> +

And if we match on sysname, why fall through instead of returning?

/
    Leif

>    snprintf (buf, sizeof (buf), "part_%s", map);
>    grub_install_push_module (buf);
>  }
>=20





> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


