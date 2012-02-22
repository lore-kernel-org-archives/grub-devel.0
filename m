Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S0Fnk-0005wv-0t
	for mharc-grub-devel@gnu.org; Wed, 22 Feb 2012 12:16:24 -0500
Received: from eggs.gnu.org ([140.186.70.92]:56482)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S0Fne-0005we-O3
	for grub-devel@gnu.org; Wed, 22 Feb 2012 12:16:22 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S0FnZ-0000IX-7H
	for grub-devel@gnu.org; Wed, 22 Feb 2012 12:16:18 -0500
Received: from physclub.uwaterloo.ca ([129.97.134.17]:43475
	helo=caffeine.csclub.uwaterloo.ca)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S0FnZ-0000I9-00
	for grub-devel@gnu.org; Wed, 22 Feb 2012 12:16:13 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 2C5B2C044; Wed, 22 Feb 2012 12:16:12 -0500 (EST)
Date: Wed, 22 Feb 2012 12:16:12 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Lists and aliasing (Re: Freeze on 27 February)
Message-ID: <20120222171612.GL24235@caffeine.csclub.uwaterloo.ca>
References: <4F43CFD0.3010703@gmail.com>
	<20120221184627.GK27742@caffeine.csclub.uwaterloo.ca>
	<20120221195838.GA24235@caffeine.csclub.uwaterloo.ca>
	<4F43FE94.3040401@gmail.com>
	<20120222153418.GE24235@caffeine.csclub.uwaterloo.ca>
	<20120222155041.GF24235@caffeine.csclub.uwaterloo.ca>
	<4F451057.5080404@gmail.com>
	<20120222161854.GG24235@caffeine.csclub.uwaterloo.ca>
	<20120222162522.GH24235@caffeine.csclub.uwaterloo.ca>
	<4F451CD7.9080106@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <4F451CD7.9080106@gmail.com>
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
X-List-Received-Date: Wed, 22 Feb 2012 17:16:22 -0000

On Wed, Feb 22, 2012 at 05:50:31PM +0100, Vladimir '=CF=86-coder/phcoder' S=
erbinenko wrote:
> =3D=3D=3D modified file 'conf/Makefile.common'
> --- conf/Makefile.common	2012-02-22 15:27:39 +0000
> +++ conf/Makefile.common	2012-02-22 16:29:31 +0000
> @@ -104,7 +104,7 @@
>  CFLAGS_GCRY =3D -Wno-error -Wno-missing-field-initializers
>  CPPFLAGS_GCRY =3D -I$(top_srcdir)/grub-core/lib/libgcrypt_wrap
> =20
> -CFLAGS_GNULIB =3D -Wno-undef -Wno-sign-compare -Wno-unused -Wno-unused-p=
arameter -Wno-redundant-decls -Wno-unreachable-code -Wno-conversion -Wno-ol=
d-style-definition
> +CFLAGS_GNULIB =3D -Wno-undef -Wno-sign-compare -Wno-unused -Wno-unused-p=
arameter -Wno-redundant-decls -Wno-unreachable-code -Wno-conversion -Wno-ol=
d-style-definition -Wno-unsafe-loop-optimisations
>  CPPFLAGS_GNULIB =3D -I$(top_builddir)/grub-core/gnulib -I$(top_srcdir)/g=
rub-core/gnulib
> =20
>  CFLAGS_POSIX =3D -fno-builtin
>=20
> =3D=3D=3D modified file 'configure.ac'
> --- configure.ac	2012-02-22 03:56:45 +0000
> +++ configure.ac	2012-02-22 16:32:32 +0000
> @@ -377,7 +377,7 @@
>  LIBS=3D""
> =20
>  # debug flags.
> -WARN_FLAGS=3D"-Wall -W -Wshadow -Wold-style-declaration -Wold-style-defi=
nition -Wpointer-arith -Wundef -Wextra -Waddress -Warray-bounds -Wattribute=
s -Wbuiltin-macro-redefined -Wcast-align -Wchar-subscripts -Wclobbered -Wco=
mment -Wcoverage-mismatch -Wdeprecated -Wdeprecated-declarations -Wdisabled=
-optimization -Wdiv-by-zero -Wempty-body -Wendif-labels -Wfloat-equal -Wfor=
mat-contains-nul -Wformat-extra-args -Wformat-security -Wformat-y2k -Wignor=
ed-qualifiers -Wimplicit -Wimplicit-function-declaration -Wimplicit-int -Wi=
nit-self -Wint-to-pointer-cast -Winvalid-pch -Wunsafe-loop-optimizations -W=
logical-op -Wmain -Wmissing-braces -Wmissing-field-initializers -Wmissing-f=
ormat-attribute -Wmissing-noreturn -Wmudflap -Wmultichar -Wnonnull -Woverfl=
ow -Wpacked-bitfield-compat -Wparentheses -Wpointer-arith -Wpointer-to-int-=
cast -Wreturn-type -Wsequence-point -Wshadow -Wsign-compare -Wstrict-aliasi=
ng -Wswitch -Wsync-nand -Wtrigraphs  -Wtype-limits -Wundef -Wuninitialized =
-Wunknown-pragmas -Wunused -Wunused-function -Wunused-label -Wunused-parame=
ter -Wunused-value  -Wunused-variable -Wvariadic-macros -Wvolatile-register=
-var -Wwrite-strings -Wmissing-declarations -Wmissing-parameter-type  -Wmis=
sing-prototypes -Wnested-externs -Wstrict-prototypes -Wpointer-sign"
> +WARN_FLAGS=3D"-Wall -W -Wshadow -Wold-style-declaration -Wold-style-defi=
nition -Wpointer-arith -Wundef -Wextra -Waddress -Warray-bounds -Wattribute=
s -Wbuiltin-macro-redefined -Wcast-align -Wchar-subscripts -Wclobbered -Wco=
mment -Wcoverage-mismatch -Wdeprecated -Wdeprecated-declarations -Wdisabled=
-optimization -Wdiv-by-zero -Wempty-body -Wendif-labels -Wfloat-equal -Wfor=
mat-contains-nul -Wformat-extra-args -Wformat-security -Wformat-y2k -Wignor=
ed-qualifiers -Wimplicit -Wimplicit-function-declaration -Wimplicit-int -Wi=
nit-self -Wint-to-pointer-cast -Winvalid-pch -Wunsafe-loop-optimizations -W=
logical-op -Wmain -Wmissing-braces -Wmissing-field-initializers -Wmissing-f=
ormat-attribute -Wmissing-noreturn -Wmudflap -Wmultichar -Wnonnull -Woverfl=
ow -Wpacked-bitfield-compat -Wparentheses -Wpointer-arith -Wpointer-to-int-=
cast -Wreturn-type -Wsequence-point -Wshadow -Wsign-compare -Wstrict-aliasi=
ng -Wswitch -Wsync-nand -Wtrigraphs  -Wtype-limits -Wundef -Wuninitialized =
-Wunknown-pragmas -Wunused -Wunused-function -Wunused-label -Wunused-parame=
ter -Wunused-value  -Wunused-variable -Wvariadic-macros -Wvolatile-register=
-var -Wwrite-strings -Wmissing-declarations -Wmissing-parameter-type -Wnest=
ed-externs -Wstrict-prototypes -Wpointer-sign"
>  HOST_CFLAGS=3D"$HOST_CFLAGS $WARN_FLAGS"
>  TARGET_CFLAGS=3D"$TARGET_CFLAGS $WARN_FLAGS -g -Wredundant-decls -Wmissi=
ng-prototypes"
>  TARGET_CCASFLAGS=3D"$TARGET_CCASFLAGS -g"
[snip]


OK I checked out the latest bzr tree, and applied this patch.

I now get:
=2E./../grub-core/gnulib/argp.h:610:1: warning: no previous declaration for=
 'argp_usage' [-Wmissing-declarations]
=2E./../grub-core/gnulib/argp.h:616:1: warning: no previous declaration for=
 '_option_is_short' [-Wmissing-declarations]
=2E./../grub-core/gnulib/argp.h:628:1: warning: no previous declaration for=
 '_option_is_end' [-Wmissing-declarations]

instead of the missing prototypes.

Other than that we are down to:
=2E./../grub-core/disk/ldm.c:834: warning: 'res_lv' may be used uninitializ=
ed in this function
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons"
=2E./../grub-core/lib/minilzo/minilzo.c:4187: warning: logical '&&' with no=
n-zero constant will always evaluate as true
=2E./../grub-core/lib/minilzo/minilzo.c:4526: warning: logical '&&' with no=
n-zero constant will always evaluate as true
grub_script.tab.c:2134: warning: cannot optimize loop, the loop counter may=
 overflow
=2E./../grub-core/lib/libgcrypt-grub/cipher/serpent.c:591: warning: compari=
son between signed and unsigned integer expressions
=2E./../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:173: warning: compar=
ison between signed and unsigned integer expressions
=2E./../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:324: warning: derefe=
rencing type-punned pointer will break strict-aliasing rules
=2E./../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:324: warning: derefe=
rencing type-punned pointer will break strict-aliasing rules
=2E./../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:347: warning: derefe=
rencing type-punned pointer will break strict-aliasing rules
=2E./../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:371: warning: derefe=
rencing type-punned pointer will break strict-aliasing rules
=2E./../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:515: warning: derefe=
rencing type-punned pointer will break strict-aliasing rules
=2E./../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:539: warning: derefe=
rencing type-punned pointer will break strict-aliasing rules
=2E./../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:562: warning: derefe=
rencing type-punned pointer will break strict-aliasing rules
=2E./../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:582: warning: derefe=
rencing type-punned pointer will break strict-aliasing rules
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons"
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons"
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons"
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons"
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons"
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons"
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons"
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons"
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons"
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons"
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons"
=2E./../util/grub-mkfont.c:720: warning: cannot optimize possibly infinite =
loops
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons"
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons"
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons"
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons"
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons"
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons"
=2E./../../grub-core/gnulib/regexec.c:2802: warning: cannot optimize possib=
ly infinite loops
=2E./../../grub-core/gnulib/regexec.c:2443: warning: cannot optimize possib=
ly infinite loops
=2E./../../grub-core/gnulib/regcomp.c:2588: warning: cannot optimize possib=
ly infinite loops
=2E./../../grub-core/gnulib/regcomp.c:2554: warning: cannot optimize possib=
ly infinite loops
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons"
=2E./../../grub-core/normal/charset.c:737: warning: cannot optimize possibl=
y infinite loops
grub_script.tab.c:2134: warning: cannot optimize loop, the loop counter may=
 overflow
=2E./../../grub-core/net/net.c:621: warning: cannot optimize possibly infin=
ite loops
=2E./../../grub-core/commands/legacycfg.c:567: warning: cannot optimize loo=
p, the loop counter may overflow
=2E./../../grub-core/lib/minilzo/minilzo.c:4187: warning: logical '&&' with=
 non-zero constant will always evaluate as true
=2E./../../grub-core/lib/minilzo/minilzo.c:4526: warning: logical '&&' with=
 non-zero constant will always evaluate as true
=2E./../../grub-core/lib/libgcrypt-grub/cipher/serpent.c:591: warning: comp=
arison between signed and unsigned integer expressions
=2E./../../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:173: warning: com=
parison between signed and unsigned integer expressions
grub.po: warning: Charset "CHARSET" is not a portable encoding name.
=2E./../grub-core/disk/ldm.c:834: warning: 'res_lv' may be used uninitializ=
ed in this function
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons"
=2E./../grub-core/lib/minilzo/minilzo.c:4187: warning: logical '&&' with no=
n-zero constant will always evaluate as true
=2E./../grub-core/lib/minilzo/minilzo.c:4526: warning: logical '&&' with no=
n-zero constant will always evaluate as true
grub_script.tab.c:2134: warning: cannot optimize loop, the loop counter may=
 overflow
=2E./../grub-core/lib/libgcrypt-grub/cipher/serpent.c:591: warning: compari=
son between signed and unsigned integer expressions
=2E./../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:173: warning: compar=
ison between signed and unsigned integer expressions
=2E./../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:324: warning: derefe=
rencing type-punned pointer will break strict-aliasing rules
=2E./../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:324: warning: derefe=
rencing type-punned pointer will break strict-aliasing rules
=2E./../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:347: warning: derefe=
rencing type-punned pointer will break strict-aliasing rules
=2E./../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:371: warning: derefe=
rencing type-punned pointer will break strict-aliasing rules
=2E./../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:515: warning: derefe=
rencing type-punned pointer will break strict-aliasing rules
=2E./../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:539: warning: derefe=
rencing type-punned pointer will break strict-aliasing rules
=2E./../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:562: warning: derefe=
rencing type-punned pointer will break strict-aliasing rules
=2E./../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:582: warning: derefe=
rencing type-punned pointer will break strict-aliasing rules
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons"
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons"
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons"
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons"
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons"
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons"
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons"
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons"
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons"
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons"
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons"
=2E./../util/grub-mkfont.c:720: warning: cannot optimize possibly infinite =
loops
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons"
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons"
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons"
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons"
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons"
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons"
=2E./../../grub-core/gnulib/regexec.c:2802: warning: cannot optimize possib=
ly infinite loops
=2E./../../grub-core/gnulib/regexec.c:2443: warning: cannot optimize possib=
ly infinite loops
=2E./../../grub-core/gnulib/regcomp.c:2588: warning: cannot optimize possib=
ly infinite loops
=2E./../../grub-core/gnulib/regcomp.c:2554: warning: cannot optimize possib=
ly infinite loops
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons"
=2E./../../grub-core/normal/charset.c:737: warning: cannot optimize possibl=
y infinite loops
grub_script.tab.c:2134: warning: cannot optimize loop, the loop counter may=
 overflow
=2E./../../grub-core/net/net.c:621: warning: cannot optimize possibly infin=
ite loops
=2E./../../grub-core/lib/minilzo/minilzo.c:4187: warning: logical '&&' with=
 non-zero constant will always evaluate as true
=2E./../../grub-core/lib/minilzo/minilzo.c:4526: warning: logical '&&' with=
 non-zero constant will always evaluate as true
=2E./../../grub-core/lib/libgcrypt-grub/cipher/serpent.c:591: warning: comp=
arison between signed and unsigned integer expressions
=2E./../../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:173: warning: com=
parison between signed and unsigned integer expressions

Apparently gcc 4.4 doesn't like -Wno-unsafe-loop-optimisations.  Neither do=
es gcc 4.6:
=2E./../grub-core/disk/ldm.c:850:6: warning: 'res_lv' may be used uninitial=
ized in this function [-Wuninitialized]
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons" [enabled by default]
=2E./../grub-core/lib/libgcrypt-grub/cipher/serpent.c:591:17: warning: comp=
arison between signed and unsigned integer expressions [-Wsign-compare]
=2E./../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:173:21: warning: com=
parison between signed and unsigned integer expressions [-Wsign-compare]
=2E./../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:324:3: warning: dere=
ferencing type-punned pointer will break strict-aliasing rules [-Wstrict-al=
iasing]
=2E./../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:324:3: warning: dere=
ferencing type-punned pointer will break strict-aliasing rules [-Wstrict-al=
iasing]
=2E./../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:347:7: warning: dere=
ferencing type-punned pointer will break strict-aliasing rules [-Wstrict-al=
iasing]
=2E./../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:371:3: warning: dere=
ferencing type-punned pointer will break strict-aliasing rules [-Wstrict-al=
iasing]
=2E./../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:515:3: warning: dere=
ferencing type-punned pointer will break strict-aliasing rules [-Wstrict-al=
iasing]
=2E./../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:539:7: warning: dere=
ferencing type-punned pointer will break strict-aliasing rules [-Wstrict-al=
iasing]
=2E./../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:562:3: warning: dere=
ferencing type-punned pointer will break strict-aliasing rules [-Wstrict-al=
iasing]
=2E./../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:582:3: warning: dere=
ferencing type-punned pointer will break strict-aliasing rules [-Wstrict-al=
iasing]
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons" [enabled by default]
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons" [enabled by default]
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons" [enabled by default]
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons" [enabled by default]
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons" [enabled by default]
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons" [enabled by default]
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons" [enabled by default]
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons" [enabled by default]
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons" [enabled by default]
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons" [enabled by default]
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons" [enabled by default]
=2E./../util/grub-mkfont.c:720:7: warning: cannot optimize possibly infinit=
e loops [-Wunsafe-loop-optimizations]
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons" [enabled by default]
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons" [enabled by default]
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons" [enabled by default]
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons" [enabled by default]
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons" [enabled by default]
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons" [enabled by default]
=2E./../../grub-core/normal/charset.c:737:6: warning: cannot optimize possi=
bly infinite loops [-Wunsafe-loop-optimizations]
=2E./../../grub-core/commands/legacycfg.c:567:3: warning: cannot optimize l=
oop, the loop counter may overflow [-Wunsafe-loop-optimizations]
=2E./../../grub-core/lib/libgcrypt-grub/cipher/serpent.c:591:17: warning: c=
omparison between signed and unsigned integer expressions [-Wsign-compare]
=2E./../../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:173:21: warning: =
comparison between signed and unsigned integer expressions [-Wsign-compare]
grub.po: warning: Charset "CHARSET" is not a portable encoding name.
=2E./../grub-core/disk/ldm.c:850:6: warning: 'res_lv' may be used uninitial=
ized in this function [-Wuninitialized]
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons" [enabled by default]
=2E./../grub-core/lib/libgcrypt-grub/cipher/serpent.c:591:17: warning: comp=
arison between signed and unsigned integer expressions [-Wsign-compare]
=2E./../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:173:21: warning: com=
parison between signed and unsigned integer expressions [-Wsign-compare]
=2E./../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:324:3: warning: dere=
ferencing type-punned pointer will break strict-aliasing rules [-Wstrict-al=
iasing]
=2E./../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:324:3: warning: dere=
ferencing type-punned pointer will break strict-aliasing rules [-Wstrict-al=
iasing]
=2E./../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:347:7: warning: dere=
ferencing type-punned pointer will break strict-aliasing rules [-Wstrict-al=
iasing]
=2E./../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:371:3: warning: dere=
ferencing type-punned pointer will break strict-aliasing rules [-Wstrict-al=
iasing]
=2E./../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:515:3: warning: dere=
ferencing type-punned pointer will break strict-aliasing rules [-Wstrict-al=
iasing]
=2E./../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:539:7: warning: dere=
ferencing type-punned pointer will break strict-aliasing rules [-Wstrict-al=
iasing]
=2E./../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:562:3: warning: dere=
ferencing type-punned pointer will break strict-aliasing rules [-Wstrict-al=
iasing]
=2E./../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:582:3: warning: dere=
ferencing type-punned pointer will break strict-aliasing rules [-Wstrict-al=
iasing]
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons" [enabled by default]
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons" [enabled by default]
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons" [enabled by default]
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons" [enabled by default]
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons" [enabled by default]
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons" [enabled by default]
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons" [enabled by default]
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons" [enabled by default]
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons" [enabled by default]
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons" [enabled by default]
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons" [enabled by default]
=2E./../util/grub-mkfont.c:720:7: warning: cannot optimize possibly infinit=
e loops [-Wunsafe-loop-optimizations]
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons" [enabled by default]
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons" [enabled by default]
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons" [enabled by default]
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons" [enabled by default]
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons" [enabled by default]
cc1: warning: unrecognized command line option "-Wno-unsafe-loop-optimisati=
ons" [enabled by default]
=2E./../../grub-core/normal/charset.c:737:6: warning: cannot optimize possi=
bly infinite loops [-Wunsafe-loop-optimizations]
=2E./../../grub-core/lib/libgcrypt-grub/cipher/serpent.c:591:17: warning: c=
omparison between signed and unsigned integer expressions [-Wsign-compare]
=2E./../../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:173:21: warning: =
comparison between signed and unsigned integer expressions [-Wsign-compare]

I don't think -Wno-unsafe-loop-optimisations is valid.  One has to remove
-Wunsafe-loop-optimisations instead, which is currently in WARN_FLAGS.

--=20
Len Sorensen

