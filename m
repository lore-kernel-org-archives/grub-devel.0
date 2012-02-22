Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S0EDA-0007A1-K6
	for mharc-grub-devel@gnu.org; Wed, 22 Feb 2012 10:34:32 -0500
Received: from eggs.gnu.org ([140.186.70.92]:59539)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S0ED3-0006tN-VJ
	for grub-devel@gnu.org; Wed, 22 Feb 2012 10:34:31 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S0ECx-0005Qk-I6
	for grub-devel@gnu.org; Wed, 22 Feb 2012 10:34:25 -0500
Received: from physclub.uwaterloo.ca ([129.97.134.17]:33667
	helo=caffeine.csclub.uwaterloo.ca)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S0ECx-0005Qf-EX
	for grub-devel@gnu.org; Wed, 22 Feb 2012 10:34:19 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 52741ED80; Wed, 22 Feb 2012 10:34:18 -0500 (EST)
Date: Wed, 22 Feb 2012 10:34:18 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Lists and aliasing (Re: Freeze on 27 February)
Message-ID: <20120222153418.GE24235@caffeine.csclub.uwaterloo.ca>
References: <4F43C25C.2040106@gmail.com>
	<20120221161943.GI27742@caffeine.csclub.uwaterloo.ca>
	<4F43CFD0.3010703@gmail.com>
	<20120221184627.GK27742@caffeine.csclub.uwaterloo.ca>
	<20120221195838.GA24235@caffeine.csclub.uwaterloo.ca>
	<4F43FE94.3040401@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <4F43FE94.3040401@gmail.com>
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
X-List-Received-Date: Wed, 22 Feb 2012 15:34:31 -0000

On Tue, Feb 21, 2012 at 09:29:08PM +0100, Vladimir '=CF=86-coder/phcoder' S=
erbinenko wrote:
> diff --exclude Makefile.util.am --exclude Makefile.in --exclude grub.info=
 --exclude configure --exclude aclocal.m4 --exclude '*autom4te.cache*' -ur =
mainline/configure.ac mainline-mod/configure.ac
> --- mainline/configure.ac	2012-02-21 14:29:15.000000000 +0100
> +++ mainline-mod/configure.ac	2012-02-21 20:18:57.327763779 +0100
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
cast -Wreturn-type -Wsequence-point -Wshadow -Wsign-compare -Wstack-protect=
or -Wstrict-aliasing -Wswitch -Wsync-nand -Wtrigraphs  -Wtype-limits -Wunde=
f -Wuninitialized -Wunknown-pragmas -Wunreachable-code -Wunused -Wunused-fu=
nction -Wunused-label -Wunused-parameter -Wunused-result -Wunused-value  -W=
unused-variable -Wvariadic-macros -Wvolatile-register-var -Wwrite-strings -=
Wmissing-declarations -Wmissing-parameter-type  -Wmissing-prototypes -Wnest=
ed-externs -Wstrict-prototypes -Wpointer-sign"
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
ter -Wunused-result -Wunused-value  -Wunused-variable -Wvariadic-macros -Wv=
olatile-register-var -Wwrite-strings -Wmissing-declarations -Wmissing-param=
eter-type  -Wmissing-prototypes -Wnested-externs -Wstrict-prototypes -Wpoin=
ter-sign"
>  HOST_CFLAGS=3D"$HOST_CFLAGS $WARN_FLAGS"
>  TARGET_CFLAGS=3D"$TARGET_CFLAGS $WARN_FLAGS -g -Wredundant-decls -Wmissi=
ng-prototypes"
>  TARGET_CCASFLAGS=3D"$TARGET_CCASFLAGS -g"
> diff --exclude Makefile.util.am --exclude Makefile.in --exclude grub.info=
 --exclude configure --exclude aclocal.m4 --exclude '*autom4te.cache*' -ur =
mainline/grub-core/commands/testload.c mainline-mod/grub-core/commands/test=
load.c
> --- mainline/grub-core/commands/testload.c	2012-02-08 00:13:14.000000000 =
+0100
> +++ mainline-mod/grub-core/commands/testload.c	2012-02-21 20:57:08.003762=
787 +0100
> @@ -100,7 +100,10 @@
>      {
>        char sector[GRUB_DISK_SECTOR_SIZE];
> =20
> -      pos -=3D GRUB_DISK_SECTOR_SIZE;
> +      if (pos >=3D GRUB_DISK_SECTOR_SIZE)
> +	pos -=3D GRUB_DISK_SECTOR_SIZE;
[snip]

OK, still seeing things like:

gcc-4.4 -DHAVE_CONFIG_H -I. -I../..  -Wall -W -I./include -DGRUB_UTIL=3D1 -=
DGRUB_LIBDIR=3D\"/usr/lib/grub\" -DLOCALEDIR=3D\"/usr/share/locale\"  -DGRU=
B_MACHINE_EMU=3D1 -DGRUB_MACHINE=3DPOWERPC_EMU -DGRUB_TARGET_CPU_POWERPC=3D=
1 -DGRUB_FILE=3D\"grub-core/disk/ldm.c\" -I. -I../.. -I. -I../.. -I../../in=
clude -I./include  -I./grub-core/gnulib -I../../grub-core/gnulib           =
     -g -Wall -O2 -Wall -W -Wshadow -Wold-style-declaration -Wold-style-def=
inition -Wpointer-arith -Wundef -Wextra -Waddress -Warray-bounds -Wattribut=
es -Wbuiltin-macro-redefined -Wcast-align -Wchar-subscripts -Wclobbered -Wc=
omment -Wcoverage-mismatch -Wdeprecated -Wdeprecated-declarations -Wdisable=
d-optimization -Wdiv-by-zero -Wempty-body -Wendif-labels -Wfloat-equal -Wfo=
rmat-contains-nul -Wformat-extra-args -Wformat-security -Wformat-y2k -Wigno=
red-qualifiers -Wimplicit -Wimplicit-function-declaration -Wimplicit-int -W=
init-self -Wint-to-pointer-cast -Winvalid-pch -Wunsafe-loop-optimizations -=
Wlogical-op -Wmain -Wmissing-braces -Wmissing-field-initializers -Wmissing-=
format-attribute -Wmissing-noreturn -Wmudflap -Wmultichar -Wnonnull -Woverf=
low -Wpacked-bitfield-compat -Wparentheses -Wpointer-arith -Wpointer-to-int=
-cast -Wreturn-type -Wsequence-point -Wshadow -Wsign-compare -Wstrict-alias=
ing -Wswitch -Wsync-nand -Wtrigraphs  -Wtype-limits -Wundef -Wuninitialized=
 -Wunknown-pragmas -Wunused -Wunused-function -Wunused-label -Wunused-param=
eter -Wunused-result -Wunused-value  -Wunused-variable -Wvariadic-macros -W=
volatile-register-var -Wwrite-strings -Wmissing-declarations -Wmissing-para=
meter-type  -Wmissing-prototypes -Wnested-externs -Wstrict-prototypes -Wpoi=
nter-sign -Werror  -Wno-undef -Wno-sign-compare -Wno-unused -Wno-unused-par=
ameter -Wno-redundant-decls -Wno-unreachable-code -Wno-conversion -Wno-old-=
style-definition                -c -o grub-core/disk/libgrubkern_a-ldm.o `t=
est -f 'grub-core/disk/ldm.c' || echo '../../'`grub-core/disk/ldm.c
cc1: warnings being treated as errors
=2E./../grub-core/disk/ldm.c: In function 'grub_util_get_ldm':
=2E./../grub-core/disk/ldm.c:834: error: 'res' may be used uninitialized in=
 this function

I will do a build with werror disabled to grab any remaining warnings.

--=20
Len Sorensen

