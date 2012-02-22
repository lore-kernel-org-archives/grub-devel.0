Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S0GGq-0007sb-Q9
	for mharc-grub-devel@gnu.org; Wed, 22 Feb 2012 12:46:28 -0500
Received: from eggs.gnu.org ([140.186.70.92]:39667)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S0GGj-0007sH-Iy
	for grub-devel@gnu.org; Wed, 22 Feb 2012 12:46:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S0GGd-0006El-7h
	for grub-devel@gnu.org; Wed, 22 Feb 2012 12:46:21 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:58558)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S0GGd-0006Eh-5J
	for grub-devel@gnu.org; Wed, 22 Feb 2012 12:46:15 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id AC6BBD2A4; Wed, 22 Feb 2012 12:46:14 -0500 (EST)
Date: Wed, 22 Feb 2012 12:46:14 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Lists and aliasing (Re: Freeze on 27 February)
Message-ID: <20120222174614.GO24235@caffeine.csclub.uwaterloo.ca>
References: <4F43FE94.3040401@gmail.com>
	<20120222153418.GE24235@caffeine.csclub.uwaterloo.ca>
	<20120222155041.GF24235@caffeine.csclub.uwaterloo.ca>
	<4F451057.5080404@gmail.com>
	<20120222161854.GG24235@caffeine.csclub.uwaterloo.ca>
	<20120222162522.GH24235@caffeine.csclub.uwaterloo.ca>
	<4F451CD7.9080106@gmail.com>
	<20120222171612.GL24235@caffeine.csclub.uwaterloo.ca>
	<4F452775.9070900@gmail.com>
	<20120222174156.GN24235@caffeine.csclub.uwaterloo.ca>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20120222174156.GN24235@caffeine.csclub.uwaterloo.ca>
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
X-List-Received-Date: Wed, 22 Feb 2012 17:46:27 -0000

On Wed, Feb 22, 2012 at 12:41:56PM -0500, Lennart Sorensen wrote:
> On Wed, Feb 22, 2012 at 06:35:49PM +0100, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> > > I don't think -Wno-unsafe-loop-optimisations is valid. One has to
> > remove -Wunsafe-loop-optimisations instead, which is currently in
> > WARN_FLAGS.
> > It's just a question of spelling.
> > Also note that warnings from gnulib and minilzo are -Wno-error
>=20
> Oh OK.
>=20
> Building now.

Hmm.

gcc-4.4 -DHAVE_CONFIG_H -I. -I../..  -Wall -W -I./include -DGRUB_UTIL=3D1 -=
DGRUB_LIBDIR=3D\"/usr/lib/grub\" -DLOCALEDIR=3D\"/usr/share/locale\"  -DGRU=
B_MACHINE_EMU=3D1 -DGRUB_MACHINE=3DPOWERPC_EMU -DGRUB_TARGET_CPU_POWERPC=3D=
1 -DGRUB_FILE=3D\"util/grub-mkfont.c\" -I. -I../.. -I. -I../.. -I../../incl=
ude -I./include -I./grub-core/gnulib -I../../grub-core/gnulib   -g -Wall -O=
2 -Wall -W -Wshadow -Wold-style-declaration -Wold-style-definition -Wpointe=
r-arith -Wundef -Wextra -Waddress -Warray-bounds -Wattributes -Wbuiltin-mac=
ro-redefined -Wcast-align -Wchar-subscripts -Wclobbered -Wcomment -Wcoverag=
e-mismatch -Wdeprecated -Wdeprecated-declarations -Wdisabled-optimization -=
Wdiv-by-zero -Wempty-body -Wendif-labels -Wfloat-equal -Wformat-contains-nu=
l -Wformat-extra-args -Wformat-security -Wformat-y2k -Wignored-qualifiers -=
Wimplicit -Wimplicit-function-declaration -Wimplicit-int -Winit-self -Wint-=
to-pointer-cast -Winvalid-pch -Wunsafe-loop-optimizations -Wlogical-op -Wma=
in -Wmissing-braces -Wmissing-field-initializers -Wmissing-format-attribute=
 -Wmissing-noreturn -Wmudflap -Wmultichar -Wnonnull -Woverflow -Wpacked-bit=
field-compat -Wparentheses -Wpointer-arith -Wpointer-to-int-cast -Wreturn-t=
ype -Wsequence-point -Wshadow -Wsign-compare -Wstrict-aliasing -Wswitch -Ws=
ync-nand -Wtrigraphs  -Wtype-limits -Wundef -Wuninitialized -Wunknown-pragm=
as -Wunused -Wunused-function -Wunused-label -Wunused-parameter -Wunused-va=
lue  -Wunused-variable -Wvariadic-macros -Wvolatile-register-var -Wwrite-st=
rings -Wmissing-parameter-type -Wnested-externs -Wstrict-prototypes -Wpoint=
er-sign -Wno-undef -Wno-sign-compare -Wno-unused -Wno-unused-parameter -Wno=
-redundant-decls -Wno-unreachable-code -Wno-conversion -Wno-old-style-defin=
ition -Wno-unsafe-loop-optimizations -I/usr/include/freetype2   -c -o util/=
grub_mkfont-grub-mkfont.o `test -f 'util/grub-mkfont.c' || echo '../../'`ut=
il/grub-mkfont.c
=2E./../util/grub-mkfont.c: In function 'main':
=2E./../util/grub-mkfont.c:722: error: cannot optimize possibly infinite lo=
ops

That was unexpected.  --disable-werror didn't prevent that from failing.

--=20
Len Sorensen

