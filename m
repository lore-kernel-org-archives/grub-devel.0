Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S0L1H-0001hd-A1
	for mharc-grub-devel@gnu.org; Wed, 22 Feb 2012 17:50:43 -0500
Received: from eggs.gnu.org ([140.186.70.92]:51257)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S0L1E-0001gr-F8
	for grub-devel@gnu.org; Wed, 22 Feb 2012 17:50:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S0L1C-0001Lm-Ox
	for grub-devel@gnu.org; Wed, 22 Feb 2012 17:50:40 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:52129)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S0L1C-0001Lg-LW
	for grub-devel@gnu.org; Wed, 22 Feb 2012 17:50:38 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 65F5B169A; Wed, 22 Feb 2012 17:50:37 -0500 (EST)
Date: Wed, 22 Feb 2012 17:50:37 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Lists and aliasing (Re: Freeze on 27 February)
Message-ID: <20120222225037.GB13612@caffeine.csclub.uwaterloo.ca>
References: <20120222162522.GH24235@caffeine.csclub.uwaterloo.ca>
	<4F451CD7.9080106@gmail.com>
	<20120222171612.GL24235@caffeine.csclub.uwaterloo.ca>
	<4F452775.9070900@gmail.com>
	<20120222174156.GN24235@caffeine.csclub.uwaterloo.ca>
	<20120222174614.GO24235@caffeine.csclub.uwaterloo.ca>
	<20120222180141.GP24235@caffeine.csclub.uwaterloo.ca>
	<20120222182806.GQ24235@caffeine.csclub.uwaterloo.ca>
	<20120222184104.GS24235@caffeine.csclub.uwaterloo.ca>
	<4F453B66.4040406@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <4F453B66.4040406@gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.17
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
X-List-Received-Date: Wed, 22 Feb 2012 22:50:41 -0000

On Wed, Feb 22, 2012 at 08:00:54PM +0100, Vladimir '=CF=86-coder/phcoder' S=
erbinenko wrote:
> Alternative is to add a condition which will ensure the loop
> termination but don't interfere with it other wise by using the fact
> that min (UINT_MAX, r)=3Dr if r is unsigned int.
>=20
>=20
> --=20
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko
>=20

> =3D=3D=3D modified file 'conf/Makefile.common'
> --- conf/Makefile.common	2012-02-22 15:27:39 +0000
> +++ conf/Makefile.common	2012-02-22 17:26:03 +0000
> @@ -104,7 +104,7 @@
>  CFLAGS_GCRY =3D -Wno-error -Wno-missing-field-initializers
>  CPPFLAGS_GCRY =3D -I$(top_srcdir)/grub-core/lib/libgcrypt_wrap
> =20
> -CFLAGS_GNULIB =3D -Wno-undef -Wno-sign-compare -Wno-unused -Wno-unused-p=
arameter -Wno-redundant-decls -Wno-unreachable-code -Wno-conversion -Wno-ol=
d-style-definition
> +CFLAGS_GNULIB =3D -Wno-undef -Wno-sign-compare -Wno-unused -Wno-unused-p=
arameter -Wno-redundant-decls -Wno-unreachable-code -Wno-conversion -Wno-ol=
d-style-definition -Wno-unsafe-loop-optimizations
>  CPPFLAGS_GNULIB =3D -I$(top_builddir)/grub-core/gnulib -I$(top_srcdir)/g=
rub-core/gnulib
> =20
>  CFLAGS_POSIX =3D -fno-builtin
>=20
> =3D=3D=3D modified file 'configure.ac'
> --- configure.ac	2012-02-22 03:56:45 +0000
> +++ configure.ac	2012-02-22 16:51:06 +0000
> @@ -377,9 +377,9 @@
>  LIBS=3D""
[snip]

Now I get:

gcc-4.6 -DHAVE_CONFIG_H -I. -I../../../grub-core -I..  -Wall -W -I../../../=
include -I../include  -DGRUB_MACHINE_EMU=3D1 -DGRUB_MACHINE=3DPOWERPC_EMU -=
DGRUB_TARGET_CPU_POWERPC=3D1 -m32 -DGRUB_FILE=3D\"normal/charset.c\" -I. -I=
=2E./../../grub-core -I.. -I../../.. -I../../../include -I../include   -I..=
/../../grub-core/lib/posix_wrap   -Os -Wall -W -Wshadow -Wold-style-declara=
tion -Wold-style-definition -Wpointer-arith -Wundef -Wextra -Waddress -Warr=
ay-bounds -Wattributes -Wbuiltin-macro-redefined -Wcast-align -Wchar-subscr=
ipts -Wclobbered -Wcomment -Wcoverage-mismatch -Wdeprecated -Wdeprecated-de=
clarations -Wdisabled-optimization -Wdiv-by-zero -Wempty-body -Wendif-label=
s -Wfloat-equal -Wformat-contains-nul -Wformat-extra-args -Wformat-security=
 -Wformat-y2k -Wignored-qualifiers -Wimplicit -Wimplicit-function-declarati=
on -Wimplicit-int -Winit-self -Wint-to-pointer-cast -Winvalid-pch -Wunsafe-=
loop-optimizations -Wlogical-op -Wmain -Wmissing-braces -Wmissing-field-ini=
tializers -Wmissing-format-attribute -Wmissing-noreturn -Wmudflap -Wmultich=
ar -Wnonnull -Woverflow -Wpacked-bitfield-compat -Wparentheses -Wpointer-ar=
ith -Wpointer-to-int-cast -Wreturn-type -Wsequence-point -Wshadow -Wsign-co=
mpare -Wstrict-aliasing -Wswitch -Wsync-nand -Wtrigraphs  -Wtype-limits -Wu=
ndef -Wuninitialized -Wunknown-pragmas -Wunused -Wunused-function -Wunused-=
label -Wunused-parameter -Wunused-value  -Wunused-variable -Wvariadic-macro=
s -Wvolatile-register-var -Wwrite-strings -Wmissing-parameter-type -Wnested=
-externs -Wstrict-prototypes -Wpointer-sign -g -Wredundant-decls -Wmissing-=
prototypes -Wmissing-declarations -fno-dwarf2-cfi-asm -fno-asynchronous-unw=
ind-tables -m32 -fno-stack-protector -Werror -Wno-trampolines -DUSE_ASCII_F=
AILBACK=3D1 -DHAVE_UNIFONT_WIDTHSPEC=3D1         -ffreestanding -fno-builti=
n -Wno-redundant-decls   -c -o normal/normal_module-charset.o `test -f 'nor=
mal/charset.c' || echo '../../../grub-core/'`normal/charset.c
=2E./../../grub-core/normal/charset.c: In function 'bidi_line_wrap':
=2E./../../grub-core/normal/charset.c:737:55: error: comparison between sig=
ned and unsigned integer expressions [-Werror=3Dsign-compare]
cc1: all warnings being treated as errors

--=20
Len Sorensen

