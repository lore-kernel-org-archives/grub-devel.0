Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S0GVp-00067k-Sl
	for mharc-grub-devel@gnu.org; Wed, 22 Feb 2012 13:01:57 -0500
Received: from eggs.gnu.org ([140.186.70.92]:54105)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S0GVi-00066x-Ms
	for grub-devel@gnu.org; Wed, 22 Feb 2012 13:01:56 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S0GVa-0000uB-7F
	for grub-devel@gnu.org; Wed, 22 Feb 2012 13:01:50 -0500
Received: from physclub.uwaterloo.ca ([129.97.134.17]:39806
	helo=caffeine.csclub.uwaterloo.ca)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S0GVa-0000u6-0o
	for grub-devel@gnu.org; Wed, 22 Feb 2012 13:01:42 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 14CDB81199; Wed, 22 Feb 2012 13:01:41 -0500 (EST)
Date: Wed, 22 Feb 2012 13:01:41 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Lists and aliasing (Re: Freeze on 27 February)
Message-ID: <20120222180141.GP24235@caffeine.csclub.uwaterloo.ca>
References: <20120222153418.GE24235@caffeine.csclub.uwaterloo.ca>
	<20120222155041.GF24235@caffeine.csclub.uwaterloo.ca>
	<4F451057.5080404@gmail.com>
	<20120222161854.GG24235@caffeine.csclub.uwaterloo.ca>
	<20120222162522.GH24235@caffeine.csclub.uwaterloo.ca>
	<4F451CD7.9080106@gmail.com>
	<20120222171612.GL24235@caffeine.csclub.uwaterloo.ca>
	<4F452775.9070900@gmail.com>
	<20120222174156.GN24235@caffeine.csclub.uwaterloo.ca>
	<20120222174614.GO24235@caffeine.csclub.uwaterloo.ca>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20120222174614.GO24235@caffeine.csclub.uwaterloo.ca>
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
X-List-Received-Date: Wed, 22 Feb 2012 18:01:56 -0000

On Wed, Feb 22, 2012 at 12:46:14PM -0500, Lennart Sorensen wrote:
> Hmm.
>=20
> gcc-4.4 -DHAVE_CONFIG_H -I. -I../..  -Wall -W -I./include -DGRUB_UTIL=3D1=
 -DGRUB_LIBDIR=3D\"/usr/lib/grub\" -DLOCALEDIR=3D\"/usr/share/locale\"  -DG=
RUB_MACHINE_EMU=3D1 -DGRUB_MACHINE=3DPOWERPC_EMU -DGRUB_TARGET_CPU_POWERPC=
=3D1 -DGRUB_FILE=3D\"util/grub-mkfont.c\" -I. -I../.. -I. -I../.. -I../../i=
nclude -I./include -I./grub-core/gnulib -I../../grub-core/gnulib   -g -Wall=
 -O2 -Wall -W -Wshadow -Wold-style-declaration -Wold-style-definition -Wpoi=
nter-arith -Wundef -Wextra -Waddress -Warray-bounds -Wattributes -Wbuiltin-=
macro-redefined -Wcast-align -Wchar-subscripts -Wclobbered -Wcomment -Wcove=
rage-mismatch -Wdeprecated -Wdeprecated-declarations -Wdisabled-optimizatio=
n -Wdiv-by-zero -Wempty-body -Wendif-labels -Wfloat-equal -Wformat-contains=
-nul -Wformat-extra-args -Wformat-security -Wformat-y2k -Wignored-qualifier=
s -Wimplicit -Wimplicit-function-declaration -Wimplicit-int -Winit-self -Wi=
nt-to-pointer-cast -Winvalid-pch -Wunsafe-loop-optimizations -Wlogical-op -=
Wmain -Wmissing-braces -Wmissing-field-initializers -Wmissing-for
> mat-attribute -Wmissing-noreturn -Wmudflap -Wmultichar -Wnonnull -Woverfl=
ow -Wpacked-bitfield-compat -Wparentheses -Wpointer-arith -Wpointer-to-int-=
cast -Wreturn-type -Wsequence-point -Wshadow -Wsign-compare -Wstrict-aliasi=
ng -Wswitch -Wsync-nand -Wtrigraphs  -Wtype-limits -Wundef -Wuninitialized =
-Wunknown-pragmas -Wunused -Wunused-function -Wunused-label -Wunused-parame=
ter -Wunused-value  -Wunused-variable -Wvariadic-macros -Wvolatile-register=
-var -Wwrite-strings -Wmissing-parameter-type -Wnested-externs -Wstrict-pro=
totypes -Wpointer-sign -Wno-undef -Wno-sign-compare -Wno-unused -Wno-unused=
-parameter -Wno-redundant-decls -Wno-unreachable-code -Wno-conversion -Wno-=
old-style-definition -Wno-unsafe-loop-optimizations -I/usr/include/freetype=
2   -c -o util/grub_mkfont-grub-mkfont.o `test -f 'util/grub-mkfont.c' || e=
cho '../../'`util/grub-mkfont.c
> ../../util/grub-mkfont.c: In function 'main':
> ../../util/grub-mkfont.c:722: error: cannot optimize possibly infinite lo=
ops
>=20
> That was unexpected.  --disable-werror didn't prevent that from failing.

gcc 4.6 on the other hand now seems to compile with -Werror enabled.

--=20
Len Sorensen

