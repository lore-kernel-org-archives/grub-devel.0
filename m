Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S0F0b-0004u6-Kg
	for mharc-grub-devel@gnu.org; Wed, 22 Feb 2012 11:25:37 -0500
Received: from eggs.gnu.org ([140.186.70.92]:45404)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S0F0T-0004tm-S0
	for grub-devel@gnu.org; Wed, 22 Feb 2012 11:25:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S0F0N-0006Hr-P3
	for grub-devel@gnu.org; Wed, 22 Feb 2012 11:25:29 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:47998)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S0F0N-0006Hm-HR
	for grub-devel@gnu.org; Wed, 22 Feb 2012 11:25:23 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 958BFA065; Wed, 22 Feb 2012 11:25:22 -0500 (EST)
Date: Wed, 22 Feb 2012 11:25:22 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Lists and aliasing (Re: Freeze on 27 February)
Message-ID: <20120222162522.GH24235@caffeine.csclub.uwaterloo.ca>
References: <4F43C25C.2040106@gmail.com>
	<20120221161943.GI27742@caffeine.csclub.uwaterloo.ca>
	<4F43CFD0.3010703@gmail.com>
	<20120221184627.GK27742@caffeine.csclub.uwaterloo.ca>
	<20120221195838.GA24235@caffeine.csclub.uwaterloo.ca>
	<4F43FE94.3040401@gmail.com>
	<20120222153418.GE24235@caffeine.csclub.uwaterloo.ca>
	<20120222155041.GF24235@caffeine.csclub.uwaterloo.ca>
	<4F451057.5080404@gmail.com>
	<20120222161854.GG24235@caffeine.csclub.uwaterloo.ca>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20120222161854.GG24235@caffeine.csclub.uwaterloo.ca>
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
X-List-Received-Date: Wed, 22 Feb 2012 16:25:35 -0000

On Wed, Feb 22, 2012 at 11:18:54AM -0500, Lennart Sorensen wrote:
> Well it is in WARN_FLAGS and TARGET_CFLAGS in configure.
>=20
> And during build:
> gcc-4.4 -DHAVE_CONFIG_H -I. -I../..  -Wall -W -I./include -DGRUB_UTIL=3D1=
 -DGRUB_LIBDIR=3D\"/usr/lib/grub\" -DLOCALEDIR=3D\"/usr/share/locale\"  -DG=
RUB_MACHINE_EMU=3D1 -DGRUB_MACHINE=3DPOWERPC_EMU -DGRUB_TARGET_CPU_POWERPC=
=3D1 -DGRUB_FILE=3D\"util/grub-mkimage.c\" -I. -I../.. -I. -I../.. -I../../=
include -I./include -I./grub-core/gnulib -I../../grub-core/gnulib -DGRUB_PK=
GLIBROOTDIR=3D\"/usr/lib/grub\"   -g -Wall -O2 -Wall -W -Wshadow -Wold-styl=
e-declaration -Wold-style-definition -Wpointer-arith -Wundef -Wextra -Waddr=
ess -Warray-bounds -Wattributes -Wbuiltin-macro-redefined -Wcast-align -Wch=
ar-subscripts -Wclobbered -Wcomment -Wcoverage-mismatch -Wdeprecated -Wdepr=
ecated-declarations -Wdisabled-optimization -Wdiv-by-zero -Wempty-body -Wen=
dif-labels -Wfloat-equal -Wformat-contains-nul -Wformat-extra-args -Wformat=
-security -Wformat-y2k -Wignored-qualifiers -Wimplicit -Wimplicit-function-=
declaration -Wimplicit-int -Winit-self -Wint-to-pointer-cast -Winvalid-pch =
-Wunsafe-loop-optimizations -Wlogical-op -Wmain -Wmissing-braces -W
> missing-field-initializers -Wmissing-format-attribute -Wmissing-noreturn =
-Wmudflap -Wmultichar -Wnonnull -Woverflow -Wpacked-bitfield-compat -Wparen=
theses -Wpointer-arith -Wpointer-to-int-cast -Wreturn-type -Wsequence-point=
 -Wshadow -Wsign-compare -Wstrict-aliasing -Wswitch -Wsync-nand -Wtrigraphs=
  -Wtype-limits -Wundef -Wuninitialized -Wunknown-pragmas -Wunused -Wunused=
-function -Wunused-label -Wunused-parameter -Wunused-result -Wunused-value =
 -Wunused-variable -Wvariadic-macros -Wvolatile-register-var -Wwrite-string=
s -Wmissing-declarations -Wmissing-parameter-type  -Wmissing-prototypes -Wn=
ested-externs -Wstrict-prototypes -Wpointer-sign -Wno-undef -Wno-sign-compa=
re -Wno-unused -Wno-unused-parameter -Wno-redundant-decls -Wno-unreachable-=
code -Wno-conversion -Wno-old-style-definition   -c -o util/grub_mkimage-gr=
ub-mkimage.o `test -f 'util/grub-mkimage.c' || echo '../../'`util/grub-mkim=
age.c
> In file included from ../../util/grub-mkimage.c:45:
> ../../grub-core/gnulib/argp.h:610: warning: no previous prototype for 'ar=
gp_usage'
> ../../grub-core/gnulib/argp.h:616: warning: no previous prototype for '_o=
ption_is_short'
> ../../grub-core/gnulib/argp.h:628: warning: no previous prototype for '_o=
ption_is_end'
>=20
> So something sure adds it.

That actually looks like a mistake.

HOST_CFLAGS=3D"$HOST_CFLAGS $WARN_FLAGS"
TARGET_CFLAGS=3D"$TARGET_CFLAGS $WARN_FLAGS -g -Wredundant-decls -Wmissing-=
prototypes"

but WARN_FLAGS=3D"-Wall -W -Wshadow -Wold-style-declaration -Wold-style-def=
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
nter-sign"

So by having -Wmissing-prototypes in WARN_FLAGS it gets set twice in
TARGET_CFLAGS and also set once in HOST_CFLAGS.  Perhaps that was
not meant to be in there and should only have been in TARGET_CFLAGS.

--=20
Len Sorensen

