Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S14NS-0006n1-Np
	for mharc-grub-devel@gnu.org; Fri, 24 Feb 2012 18:16:38 -0500
Received: from eggs.gnu.org ([208.118.235.92]:53268)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S14NO-0006l4-UG
	for grub-devel@gnu.org; Fri, 24 Feb 2012 18:16:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S14NN-0006sW-KK
	for grub-devel@gnu.org; Fri, 24 Feb 2012 18:16:34 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:36052)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S14NN-0006sS-FU
	for grub-devel@gnu.org; Fri, 24 Feb 2012 18:16:33 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 7F95B109F; Fri, 24 Feb 2012 18:16:32 -0500 (EST)
Date: Fri, 24 Feb 2012 18:16:32 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Lists and aliasing (Re: Freeze on 27 February)
Message-ID: <20120224231632.GN13612@caffeine.csclub.uwaterloo.ca>
References: <20120222174156.GN24235@caffeine.csclub.uwaterloo.ca>
	<20120222174614.GO24235@caffeine.csclub.uwaterloo.ca>
	<20120222180141.GP24235@caffeine.csclub.uwaterloo.ca>
	<20120222182806.GQ24235@caffeine.csclub.uwaterloo.ca>
	<20120222184104.GS24235@caffeine.csclub.uwaterloo.ca>
	<4F453B66.4040406@gmail.com>
	<20120222225037.GB13612@caffeine.csclub.uwaterloo.ca>
	<20120222230307.GC13612@caffeine.csclub.uwaterloo.ca>
	<4F45DA0D.10901@gmail.com>
	<20120223174308.GG13612@caffeine.csclub.uwaterloo.ca>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20120223174308.GG13612@caffeine.csclub.uwaterloo.ca>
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
X-List-Received-Date: Fri, 24 Feb 2012 23:16:36 -0000

On Thu, Feb 23, 2012 at 12:43:08PM -0500, Lennart Sorensen wrote:
> gcc-4.6 -DHAVE_CONFIG_H -I. -I../..  -Wall -W -I./include -DGRUB_UTIL=3D1=
 -DGRUB_LIBDIR=3D\"/usr/lib/grub\" -DLOCALEDIR=3D\"/usr/share/locale\"  -DG=
RUB_MACHINE_EMU=3D1 -DGRUB_MACHINE=3DPOWERPC_EMU -DGRUB_TARGET_CPU_POWERPC=
=3D1 -DGRUB_FILE=3D\"grub-core/disk/diskfilter.c\" -I. -I../.. -I. -I../.. =
-I../../include -I./include  -I./grub-core/gnulib -I../../grub-core/gnulib =
               -g -Wall -O2 -Wall -W -Wshadow -Wold-style-declaration -Wold=
-style-definition -Wpointer-arith -Wundef -Wextra -Waddress -Warray-bounds =
-Wattributes -Wbuiltin-macro-redefined -Wcast-align -Wchar-subscripts -Wclo=
bbered -Wcomment -Wcoverage-mismatch -Wdeprecated -Wdeprecated-declarations=
 -Wdisabled-optimization -Wdiv-by-zero -Wempty-body -Wendif-labels -Wfloat-=
equal -Wformat-contains-nul -Wformat-extra-args -Wformat-security -Wformat-=
y2k -Wignored-qualifiers -Wimplicit -Wimplicit-function-declaration -Wimpli=
cit-int -Winit-self -Wint-to-pointer-cast -Winvalid-pch -Wunsafe-loop-optim=
izations -Wlogical-op -Wmain -Wmissing-braces -Wmissing-field-ini
> tializers -Wmissing-format-attribute -Wmissing-noreturn -Wmudflap -Wmulti=
char -Wnonnull -Woverflow -Wpacked-bitfield-compat -Wparentheses -Wpointer-=
arith -Wpointer-to-int-cast -Wreturn-type -Wsequence-point -Wshadow -Wsign-=
compare -Wstrict-aliasing -Wswitch -Wsync-nand -Wtrigraphs  -Wtype-limits -=
Wundef -Wuninitialized -Wunknown-pragmas -Wunused -Wunused-function -Wunuse=
d-label -Wunused-parameter -Wunused-value  -Wunused-variable -Wvariadic-mac=
ros -Wvolatile-register-var -Wwrite-strings -Wmissing-parameter-type -Wnest=
ed-externs -Wstrict-prototypes -Wpointer-sign -Werror  -Wno-undef -Wno-sign=
-compare -Wno-unused -Wno-unused-parameter -Wno-redundant-decls -Wno-unreac=
hable-code -Wno-conversion -Wno-old-style-definition -Wno-unsafe-loop-optim=
izations                -c -o grub-core/disk/libgrubkern_a-diskfilter.o `te=
st -f 'grub-core/disk/diskfilter.c' || echo '../../'`grub-core/disk/diskfil=
ter.c
> ../../grub-core/disk/diskfilter.c: In function 'insert_array':
> ../../grub-core/disk/diskfilter.c:975:14: error: declaration of 'disk' sh=
adows a parameter [-Werror=3Dshadow]
> ../../grub-core/disk/diskfilter.c:953:27: error: shadowed declaration is =
here [-Werror=3Dshadow]

OK just as an update, with a current bzr checkout I get:

gcc-4.4 -DHAVE_CONFIG_H -I. -I../../../grub-core -I..  -Wall -W -I../../../=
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
ind-tables -m32 -fno-stack-protector -Werror -DUSE_ASCII_FAILBACK=3D1 -DHAV=
E_UNIFONT_WIDTHSPEC=3D1         -ffreestanding -fno-builtin -Wno-redundant-=
decls   -c -o normal/normal_module-charset.o `test -f 'normal/charset.c' ||=
 echo '../../../grub-core/'`normal/charset.c
cc1: warnings being treated as errors
=2E./../../grub-core/normal/charset.c: In function 'grub_bidi_line_logical_=
to_visual':
=2E./../../grub-core/normal/charset.c:737: error: cannot optimize possibly =
infinite loops

--=20
Len Sorensen

