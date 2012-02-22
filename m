Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S0FIF-0000wg-Q3
	for mharc-grub-devel@gnu.org; Wed, 22 Feb 2012 11:43:51 -0500
Received: from eggs.gnu.org ([140.186.70.92]:44113)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S0FI8-0000s4-W1
	for grub-devel@gnu.org; Wed, 22 Feb 2012 11:43:50 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S0FI1-0001MF-Qa
	for grub-devel@gnu.org; Wed, 22 Feb 2012 11:43:44 -0500
Received: from physclub.uwaterloo.ca ([129.97.134.17]:35687
	helo=caffeine.csclub.uwaterloo.ca)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S0FI1-0001M1-KY
	for grub-devel@gnu.org; Wed, 22 Feb 2012 11:43:37 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 62929464D; Wed, 22 Feb 2012 11:43:36 -0500 (EST)
Date: Wed, 22 Feb 2012 11:43:36 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Lists and aliasing (Re: Freeze on 27 February)
Message-ID: <20120222164336.GI24235@caffeine.csclub.uwaterloo.ca>
References: <20120221161943.GI27742@caffeine.csclub.uwaterloo.ca>
	<4F43CFD0.3010703@gmail.com>
	<20120221184627.GK27742@caffeine.csclub.uwaterloo.ca>
	<20120221195838.GA24235@caffeine.csclub.uwaterloo.ca>
	<4F43FE94.3040401@gmail.com>
	<20120222153418.GE24235@caffeine.csclub.uwaterloo.ca>
	<20120222155041.GF24235@caffeine.csclub.uwaterloo.ca>
	<4F451057.5080404@gmail.com>
	<20120222161854.GG24235@caffeine.csclub.uwaterloo.ca>
	<20120222162522.GH24235@caffeine.csclub.uwaterloo.ca>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20120222162522.GH24235@caffeine.csclub.uwaterloo.ca>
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
X-List-Received-Date: Wed, 22 Feb 2012 16:43:50 -0000

On Wed, Feb 22, 2012 at 11:25:22AM -0500, Lennart Sorensen wrote:
> That actually looks like a mistake.
>=20
> HOST_CFLAGS=3D"$HOST_CFLAGS $WARN_FLAGS"
> TARGET_CFLAGS=3D"$TARGET_CFLAGS $WARN_FLAGS -g -Wredundant-decls -Wmissin=
g-prototypes"
>=20
> but WARN_FLAGS=3D"-Wall -W -Wshadow -Wold-style-declaration -Wold-style-d=
efinition -Wpointer-arith -Wundef -Wextra -Waddress -Warray-bounds -Wattrib=
utes -Wbuiltin-macro-redefined -Wcast-align -Wchar-subscripts -Wclobbered -=
Wcomment -Wcoverage-mismatch -Wdeprecated -Wdeprecated-declarations -Wdisab=
led-optimization -Wdiv-by-zero -Wempty-body -Wendif-labels -Wfloat-equal -W=
format-contains-nul -Wformat-extra-args -Wformat-security -Wformat-y2k -Wig=
nored-qualifiers -Wimplicit -Wimplicit-function-declaration -Wimplicit-int =
-Winit-self -Wint-to-pointer-cast -Winvalid-pch -Wunsafe-loop-optimizations=
 -Wlogical-op -Wmain -Wmissing-braces -Wmissing-field-initializers -Wmissin=
g-format-attribute -Wmissing-noreturn -Wmudflap -Wmultichar -Wnonnull -Wove=
rflow -Wpacked-bitfield-compat -Wparentheses -Wpointer-arith -Wpointer-to-i=
nt-cast -Wreturn-type -Wsequence-point -Wshadow -Wsign-compare -Wstrict-ali=
asing -Wswitch -Wsync-nand -Wtrigraphs  -Wtype-limits -Wundef -Wuninitializ=
ed -Wunknown-pragmas -Wunused -Wunused-function -Wun
> used-label -Wunused-parameter -Wunused-result -Wunused-value  -Wunused-va=
riable -Wvariadic-macros -Wvolatile-register-var -Wwrite-strings -Wmissing-=
declarations -Wmissing-parameter-type  -Wmissing-prototypes -Wnested-extern=
s -Wstrict-prototypes -Wpointer-sign"
>=20
> So by having -Wmissing-prototypes in WARN_FLAGS it gets set twice in
> TARGET_CFLAGS and also set once in HOST_CFLAGS.  Perhaps that was
> not meant to be in there and should only have been in TARGET_CFLAGS.

So I removed -Wmissing-prototypes from configure.ac, and now instead I get:

gcc-4.6 -DHAVE_CONFIG_H -I. -I../..  -Wall -W -I./include -DGRUB_UTIL=3D1 -=
DGRUB_LIBDIR=3D\"/usr/lib/grub\" -DLOCALEDIR=3D\"/usr/share/locale\"  -DGRU=
B_MACHINE_EMU=3D1 -DGRUB_MACHINE=3DPOWERPC_EMU -DGRUB_TARGET_CPU_POWERPC=3D=
1 -DGRUB_FILE=3D\"util/grub-mkimage.c\" -I. -I../.. -I. -I../.. -I../../inc=
lude -I./include -I./grub-core/gnulib -I../../grub-core/gnulib -DGRUB_PKGLI=
BROOTDIR=3D\"/usr/lib/grub\"   -g -Wall -O2 -Wall -W -Wshadow -Wold-style-d=
eclaration -Wold-style-definition -Wpointer-arith -Wundef -Wextra -Waddress=
 -Warray-bounds -Wattributes -Wbuiltin-macro-redefined -Wcast-align -Wchar-=
subscripts -Wclobbered -Wcomment -Wcoverage-mismatch -Wdeprecated -Wdepreca=
ted-declarations -Wdisabled-optimization -Wdiv-by-zero -Wempty-body -Wendif=
-labels -Wfloat-equal -Wformat-contains-nul -Wformat-extra-args -Wformat-se=
curity -Wformat-y2k -Wignored-qualifiers -Wimplicit -Wimplicit-function-dec=
laration -Wimplicit-int -Winit-self -Wint-to-pointer-cast -Winvalid-pch -Wu=
nsafe-loop-optimizations -Wlogical-op -Wmain -Wmissing-braces -Wmissing-fie=
ld-initializers -Wmissing-format-attribute -Wmissing-noreturn -Wmudflap -Wm=
ultichar -Wnonnull -Woverflow -Wpacked-bitfield-compat -Wparentheses -Wpoin=
ter-arith -Wpointer-to-int-cast -Wreturn-type -Wsequence-point -Wshadow -Ws=
ign-compare -Wstrict-aliasing -Wswitch -Wsync-nand -Wtrigraphs  -Wtype-limi=
ts -Wundef -Wuninitialized -Wunknown-pragmas -Wunused -Wunused-function -Wu=
nused-label -Wunused-parameter -Wunused-result -Wunused-value  -Wunused-var=
iable -Wvariadic-macros -Wvolatile-register-var -Wwrite-strings -Wmissing-d=
eclarations -Wmissing-parameter-type -Wnested-externs -Wstrict-prototypes -=
Wpointer-sign -Wno-undef -Wno-sign-compare -Wno-unused -Wno-unused-paramete=
r -Wno-redundant-decls -Wno-unreachable-code -Wno-conversion -Wno-old-style=
-definition   -c -o util/grub_mkimage-grub-mkimage.o `test -f 'util/grub-mk=
image.c' || echo '../../'`util/grub-mkimage.c
In file included from ../../util/grub-mkimage.c:45:0:
=2E./../grub-core/gnulib/argp.h:610:1: warning: no previous declaration for=
 'argp_usage' [-Wmissing-declarations]
=2E./../grub-core/gnulib/argp.h:616:1: warning: no previous declaration for=
 '_option_is_short' [-Wmissing-declarations]
=2E./../grub-core/gnulib/argp.h:628:1: warning: no previous declaration for=
 '_option_is_end' [-Wmissing-declarations]

Does -Wmissing-declarations have to go too?

--=20
Len Sorensen

