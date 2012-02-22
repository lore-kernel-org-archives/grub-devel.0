Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S0EuK-0003aq-HH
	for mharc-grub-devel@gnu.org; Wed, 22 Feb 2012 11:19:08 -0500
Received: from eggs.gnu.org ([140.186.70.92]:39056)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S0EuD-0003ZU-Jc
	for grub-devel@gnu.org; Wed, 22 Feb 2012 11:19:07 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S0Eu7-00052h-LP
	for grub-devel@gnu.org; Wed, 22 Feb 2012 11:19:01 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:40640)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S0Eu7-00052Z-EX
	for grub-devel@gnu.org; Wed, 22 Feb 2012 11:18:55 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 97E48820E; Wed, 22 Feb 2012 11:18:54 -0500 (EST)
Date: Wed, 22 Feb 2012 11:18:54 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Lists and aliasing (Re: Freeze on 27 February)
Message-ID: <20120222161854.GG24235@caffeine.csclub.uwaterloo.ca>
References: <4F43C25C.2040106@gmail.com>
	<20120221161943.GI27742@caffeine.csclub.uwaterloo.ca>
	<4F43CFD0.3010703@gmail.com>
	<20120221184627.GK27742@caffeine.csclub.uwaterloo.ca>
	<20120221195838.GA24235@caffeine.csclub.uwaterloo.ca>
	<4F43FE94.3040401@gmail.com>
	<20120222153418.GE24235@caffeine.csclub.uwaterloo.ca>
	<20120222155041.GF24235@caffeine.csclub.uwaterloo.ca>
	<4F451057.5080404@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <4F451057.5080404@gmail.com>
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
X-List-Received-Date: Wed, 22 Feb 2012 16:19:07 -0000

On Wed, Feb 22, 2012 at 04:57:11PM +0100, Vladimir '=CF=86-coder/phcoder' S=
erbinenko wrote:
>=20
> >So with this patch, gcc 4.4 is down to 201 warnings, and gcc 4.6 has 175.
>=20
> > 102 of those warnings are about missing prototypes for argp_usage
> > _option_is_short and _option_is_end in argp.h which leaves 99 warnings
> > for gcc 4.4 and 73 for gcc 4.6.
>=20
> Hm we don't add -Wmissing-prototypes for utils

Well it is in WARN_FLAGS and TARGET_CFLAGS in configure.

And during build:
gcc-4.4 -DHAVE_CONFIG_H -I. -I../..  -Wall -W -I./include -DGRUB_UTIL=3D1 -=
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
eclarations -Wmissing-parameter-type  -Wmissing-prototypes -Wnested-externs=
 -Wstrict-prototypes -Wpointer-sign -Wno-undef -Wno-sign-compare -Wno-unuse=
d -Wno-unused-parameter -Wno-redundant-decls -Wno-unreachable-code -Wno-con=
version -Wno-old-style-definition   -c -o util/grub_mkimage-grub-mkimage.o =
`test -f 'util/grub-mkimage.c' || echo '../../'`util/grub-mkimage.c
In file included from ../../util/grub-mkimage.c:45:
=2E./../grub-core/gnulib/argp.h:610: warning: no previous prototype for 'ar=
gp_usage'
=2E./../grub-core/gnulib/argp.h:616: warning: no previous prototype for '_o=
ption_is_short'
=2E./../grub-core/gnulib/argp.h:628: warning: no previous prototype for '_o=
ption_is_end'

So something sure adds it.

--=20
Len Sorensen

