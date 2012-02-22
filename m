Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S0ETA-0001Ap-F2
	for mharc-grub-devel@gnu.org; Wed, 22 Feb 2012 10:51:04 -0500
Received: from eggs.gnu.org ([140.186.70.92]:47223)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S0ET0-00017e-QH
	for grub-devel@gnu.org; Wed, 22 Feb 2012 10:51:02 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S0ESp-00005P-Kp
	for grub-devel@gnu.org; Wed, 22 Feb 2012 10:50:54 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:60408)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S0ESo-00005I-Vy
	for grub-devel@gnu.org; Wed, 22 Feb 2012 10:50:43 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id C317CD2A7; Wed, 22 Feb 2012 10:50:41 -0500 (EST)
Date: Wed, 22 Feb 2012 10:50:41 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Lists and aliasing (Re: Freeze on 27 February)
Message-ID: <20120222155041.GF24235@caffeine.csclub.uwaterloo.ca>
References: <4F43C25C.2040106@gmail.com>
	<20120221161943.GI27742@caffeine.csclub.uwaterloo.ca>
	<4F43CFD0.3010703@gmail.com>
	<20120221184627.GK27742@caffeine.csclub.uwaterloo.ca>
	<20120221195838.GA24235@caffeine.csclub.uwaterloo.ca>
	<4F43FE94.3040401@gmail.com>
	<20120222153418.GE24235@caffeine.csclub.uwaterloo.ca>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20120222153418.GE24235@caffeine.csclub.uwaterloo.ca>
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
X-List-Received-Date: Wed, 22 Feb 2012 15:51:02 -0000

On Wed, Feb 22, 2012 at 10:34:18AM -0500, Lennart Sorensen wrote:
> OK, still seeing things like:
>=20
> gcc-4.4 -DHAVE_CONFIG_H -I. -I../..  -Wall -W -I./include -DGRUB_UTIL=3D1=
 -DGRUB_LIBDIR=3D\"/usr/lib/grub\" -DLOCALEDIR=3D\"/usr/share/locale\"  -DG=
RUB_MACHINE_EMU=3D1 -DGRUB_MACHINE=3DPOWERPC_EMU -DGRUB_TARGET_CPU_POWERPC=
=3D1 -DGRUB_FILE=3D\"grub-core/disk/ldm.c\" -I. -I../.. -I. -I../.. -I../..=
/include -I./include  -I./grub-core/gnulib -I../../grub-core/gnulib        =
        -g -Wall -O2 -Wall -W -Wshadow -Wold-style-declaration -Wold-style-=
definition -Wpointer-arith -Wundef -Wextra -Waddress -Warray-bounds -Wattri=
butes -Wbuiltin-macro-redefined -Wcast-align -Wchar-subscripts -Wclobbered =
-Wcomment -Wcoverage-mismatch -Wdeprecated -Wdeprecated-declarations -Wdisa=
bled-optimization -Wdiv-by-zero -Wempty-body -Wendif-labels -Wfloat-equal -=
Wformat-contains-nul -Wformat-extra-args -Wformat-security -Wformat-y2k -Wi=
gnored-qualifiers -Wimplicit -Wimplicit-function-declaration -Wimplicit-int=
 -Winit-self -Wint-to-pointer-cast -Winvalid-pch -Wunsafe-loop-optimization=
s -Wlogical-op -Wmain -Wmissing-braces -Wmissing-field-initialize
> rs -Wmissing-format-attribute -Wmissing-noreturn -Wmudflap -Wmultichar -W=
nonnull -Woverflow -Wpacked-bitfield-compat -Wparentheses -Wpointer-arith -=
Wpointer-to-int-cast -Wreturn-type -Wsequence-point -Wshadow -Wsign-compare=
 -Wstrict-aliasing -Wswitch -Wsync-nand -Wtrigraphs  -Wtype-limits -Wundef =
-Wuninitialized -Wunknown-pragmas -Wunused -Wunused-function -Wunused-label=
 -Wunused-parameter -Wunused-result -Wunused-value  -Wunused-variable -Wvar=
iadic-macros -Wvolatile-register-var -Wwrite-strings -Wmissing-declarations=
 -Wmissing-parameter-type  -Wmissing-prototypes -Wnested-externs -Wstrict-p=
rototypes -Wpointer-sign -Werror  -Wno-undef -Wno-sign-compare -Wno-unused =
-Wno-unused-parameter -Wno-redundant-decls -Wno-unreachable-code -Wno-conve=
rsion -Wno-old-style-definition                -c -o grub-core/disk/libgrub=
kern_a-ldm.o `test -f 'grub-core/disk/ldm.c' || echo '../../'`grub-core/dis=
k/ldm.c
> cc1: warnings being treated as errors
> ../../grub-core/disk/ldm.c: In function 'grub_util_get_ldm':
> ../../grub-core/disk/ldm.c:834: error: 'res' may be used uninitialized in=
 this function
>=20
> I will do a build with werror disabled to grab any remaining warnings.

So with this patch, gcc 4.4 is down to 201 warnings, and gcc 4.6 has 175.

102 of those warnings are about missing prototypes for argp_usage
_option_is_short and _option_is_end in argp.h which leaves 99 warnings
for gcc 4.4 and 73 for gcc 4.6.

A short summary of what is left is:

gcc 4.6:
=2E./../grub-core/disk/ldm.c:858:10: warning: 'res' may be used uninitializ=
ed in this function [-Wuninitialized]
=2E./../grub-core/fs/zfs/zfs_sha256.c:132:3: warning: cannot optimize loop,=
 the loop counter may overflow [-Wunsafe-loop-optimizations]
=2E./../grub-core/lib/LzmaEnc.c:1214:9: warning: cannot optimize possibly i=
nfinite loops [-Wunsafe-loop-optimizations]
=2E./../grub-core/io/gzio.c:716:8: warning: cannot optimize loop, the loop =
counter may overflow [-Wunsafe-loop-optimizations]
=2E./../grub-core/io/gzio.c:711:7: warning: cannot optimize loop, the loop =
counter may overflow [-Wunsafe-loop-optimizations]
=2E./../grub-core/io/gzio.c:694:8: warning: cannot optimize loop, the loop =
counter may overflow [-Wunsafe-loop-optimizations]
=2E./../grub-core/io/gzio.c:672:3: warning: cannot optimize loop, the loop =
counter may overflow [-Wunsafe-loop-optimizations]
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
=2E./../util/grub-mkfont.c:720:7: warning: cannot optimize possibly infinit=
e loops [-Wunsafe-loop-optimizations]
=2E./../../grub-core/io/gzio.c:918:4: warning: cannot optimize loop, the lo=
op counter may overflow [-Wunsafe-loop-optimizations]
=2E./../../grub-core/io/gzio.c:931:4: warning: cannot optimize loop, the lo=
op counter may overflow [-Wunsafe-loop-optimizations]
=2E./../../grub-core/io/gzio.c:946:4: warning: cannot optimize loop, the lo=
op counter may overflow [-Wunsafe-loop-optimizations]
=2E./../../grub-core/io/gzio.c:888:7: warning: cannot optimize loop, the lo=
op counter may overflow [-Wunsafe-loop-optimizations]
=2E./../../grub-core/io/gzio.c:876:3: warning: cannot optimize loop, the lo=
op counter may overflow [-Wunsafe-loop-optimizations]
=2E./../../grub-core/io/gzio.c:873:3: warning: cannot optimize loop, the lo=
op counter may overflow [-Wunsafe-loop-optimizations]
=2E./../../grub-core/io/gzio.c:870:3: warning: cannot optimize loop, the lo=
op counter may overflow [-Wunsafe-loop-optimizations]
=2E./../../grub-core/io/gzio.c:716:8: warning: cannot optimize loop, the lo=
op counter may overflow [-Wunsafe-loop-optimizations]
=2E./../../grub-core/io/gzio.c:711:7: warning: cannot optimize loop, the lo=
op counter may overflow [-Wunsafe-loop-optimizations]
=2E./../../grub-core/io/gzio.c:694:8: warning: cannot optimize loop, the lo=
op counter may overflow [-Wunsafe-loop-optimizations]
=2E./../../grub-core/io/gzio.c:672:3: warning: cannot optimize loop, the lo=
op counter may overflow [-Wunsafe-loop-optimizations]
=2E./../../grub-core/io/gzio.c:788:3: warning: cannot optimize loop, the lo=
op counter may overflow [-Wunsafe-loop-optimizations]
=2E./../../grub-core/io/gzio.c:785:3: warning: cannot optimize loop, the lo=
op counter may overflow [-Wunsafe-loop-optimizations]
=2E./../../grub-core/io/gzio.c:1009:3: warning: cannot optimize loop, the l=
oop counter may overflow [-Wunsafe-loop-optimizations]
=2E./../../grub-core/normal/cmdline.c:56:4: warning: cannot optimize possib=
ly infinite loops [-Wunsafe-loop-optimizations]
=2E./../../grub-core/normal/charset.c:737:6: warning: cannot optimize possi=
bly infinite loops [-Wunsafe-loop-optimizations]
=2E./../../grub-core/commands/legacycfg.c:567:3: warning: cannot optimize l=
oop, the loop counter may overflow [-Wunsafe-loop-optimizations]
=2E./../../grub-core/lib/libgcrypt-grub/cipher/serpent.c:591:17: warning: c=
omparison between signed and unsigned integer expressions [-Wsign-compare]
=2E./../../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:173:21: warning: =
comparison between signed and unsigned integer expressions [-Wsign-compare]
=2E./../grub-core/disk/ldm.c:858:10: warning: 'res' may be used uninitializ=
ed in this function [-Wuninitialized]
=2E./../grub-core/fs/zfs/zfs_sha256.c:132:3: warning: cannot optimize loop,=
 the loop counter may overflow [-Wunsafe-loop-optimizations]
=2E./../grub-core/lib/LzmaEnc.c:1214:9: warning: cannot optimize possibly i=
nfinite loops [-Wunsafe-loop-optimizations]
=2E./../grub-core/io/gzio.c:716:8: warning: cannot optimize loop, the loop =
counter may overflow [-Wunsafe-loop-optimizations]
=2E./../grub-core/io/gzio.c:711:7: warning: cannot optimize loop, the loop =
counter may overflow [-Wunsafe-loop-optimizations]
=2E./../grub-core/io/gzio.c:694:8: warning: cannot optimize loop, the loop =
counter may overflow [-Wunsafe-loop-optimizations]
=2E./../grub-core/io/gzio.c:672:3: warning: cannot optimize loop, the loop =
counter may overflow [-Wunsafe-loop-optimizations]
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
=2E./../util/grub-mkfont.c:720:7: warning: cannot optimize possibly infinit=
e loops [-Wunsafe-loop-optimizations]
=2E./../../grub-core/io/gzio.c:918:4: warning: cannot optimize loop, the lo=
op counter may overflow [-Wunsafe-loop-optimizations]
=2E./../../grub-core/io/gzio.c:931:4: warning: cannot optimize loop, the lo=
op counter may overflow [-Wunsafe-loop-optimizations]
=2E./../../grub-core/io/gzio.c:946:4: warning: cannot optimize loop, the lo=
op counter may overflow [-Wunsafe-loop-optimizations]
=2E./../../grub-core/io/gzio.c:888:7: warning: cannot optimize loop, the lo=
op counter may overflow [-Wunsafe-loop-optimizations]
=2E./../../grub-core/io/gzio.c:876:3: warning: cannot optimize loop, the lo=
op counter may overflow [-Wunsafe-loop-optimizations]
=2E./../../grub-core/io/gzio.c:873:3: warning: cannot optimize loop, the lo=
op counter may overflow [-Wunsafe-loop-optimizations]
=2E./../../grub-core/io/gzio.c:870:3: warning: cannot optimize loop, the lo=
op counter may overflow [-Wunsafe-loop-optimizations]
=2E./../../grub-core/io/gzio.c:716:8: warning: cannot optimize loop, the lo=
op counter may overflow [-Wunsafe-loop-optimizations]
=2E./../../grub-core/io/gzio.c:711:7: warning: cannot optimize loop, the lo=
op counter may overflow [-Wunsafe-loop-optimizations]
=2E./../../grub-core/io/gzio.c:694:8: warning: cannot optimize loop, the lo=
op counter may overflow [-Wunsafe-loop-optimizations]
=2E./../../grub-core/io/gzio.c:672:3: warning: cannot optimize loop, the lo=
op counter may overflow [-Wunsafe-loop-optimizations]
=2E./../../grub-core/io/gzio.c:788:3: warning: cannot optimize loop, the lo=
op counter may overflow [-Wunsafe-loop-optimizations]
=2E./../../grub-core/io/gzio.c:785:3: warning: cannot optimize loop, the lo=
op counter may overflow [-Wunsafe-loop-optimizations]
=2E./../../grub-core/io/gzio.c:1009:3: warning: cannot optimize loop, the l=
oop counter may overflow [-Wunsafe-loop-optimizations]
=2E./../../grub-core/normal/cmdline.c:56:4: warning: cannot optimize possib=
ly infinite loops [-Wunsafe-loop-optimizations]
=2E./../../grub-core/normal/charset.c:737:6: warning: cannot optimize possi=
bly infinite loops [-Wunsafe-loop-optimizations]
=2E./../../grub-core/lib/libgcrypt-grub/cipher/serpent.c:591:17: warning: c=
omparison between signed and unsigned integer expressions [-Wsign-compare]
=2E./../../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:173:21: warning: =
comparison between signed and unsigned integer expressions [-Wsign-compare]

gcc 4.4:
=2E./../grub-core/disk/ldm.c:834: warning: 'res' may be used uninitialized =
in this function
=2E./../grub-core/commands/testload.c:80: warning: cannot optimize loop, th=
e loop counter may overflow
=2E./../grub-core/fs/zfs/zfs_sha256.c:132: warning: cannot optimize loop, t=
he loop counter may overflow
=2E./../grub-core/lib/LzmaEnc.c:1214: warning: cannot optimize possibly inf=
inite loops
=2E./../grub-core/io/gzio.c:517: warning: cannot optimize possibly infinite=
 loops
=2E./../grub-core/io/gzio.c:716: warning: cannot optimize loop, the loop co=
unter may overflow
=2E./../grub-core/io/gzio.c:711: warning: cannot optimize loop, the loop co=
unter may overflow
=2E./../grub-core/io/gzio.c:694: warning: cannot optimize loop, the loop co=
unter may overflow
=2E./../grub-core/io/gzio.c:672: warning: cannot optimize loop, the loop co=
unter may overflow
=2E./../grub-core/lib/minilzo/minilzo.c:4187: warning: logical '&&' with no=
n-zero constant will always evaluate as true
=2E./../grub-core/lib/minilzo/minilzo.c:4526: warning: logical '&&' with no=
n-zero constant will always evaluate as true
grub_script.tab.c:2133: warning: cannot optimize loop, the loop counter may=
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
=2E./../util/grub-mkfont.c:720: warning: cannot optimize possibly infinite =
loops
=2E./../../grub-core/gnulib/regexec.c:2802: warning: cannot optimize possib=
ly infinite loops
=2E./../../grub-core/gnulib/regexec.c:2443: warning: cannot optimize possib=
ly infinite loops
=2E./../../grub-core/gnulib/regcomp.c:2588: warning: cannot optimize possib=
ly infinite loops
=2E./../../grub-core/gnulib/regcomp.c:2554: warning: cannot optimize possib=
ly infinite loops
=2E./../../grub-core/io/gzio.c:517: warning: cannot optimize possibly infin=
ite loops
=2E./../../grub-core/io/gzio.c:918: warning: cannot optimize loop, the loop=
 counter may overflow
=2E./../../grub-core/io/gzio.c:931: warning: cannot optimize loop, the loop=
 counter may overflow
=2E./../../grub-core/io/gzio.c:946: warning: cannot optimize loop, the loop=
 counter may overflow
=2E./../../grub-core/io/gzio.c:888: warning: cannot optimize loop, the loop=
 counter may overflow
=2E./../../grub-core/io/gzio.c:876: warning: cannot optimize loop, the loop=
 counter may overflow
=2E./../../grub-core/io/gzio.c:873: warning: cannot optimize loop, the loop=
 counter may overflow
=2E./../../grub-core/io/gzio.c:870: warning: cannot optimize loop, the loop=
 counter may overflow
=2E./../../grub-core/io/gzio.c:716: warning: cannot optimize loop, the loop=
 counter may overflow
=2E./../../grub-core/io/gzio.c:711: warning: cannot optimize loop, the loop=
 counter may overflow
=2E./../../grub-core/io/gzio.c:694: warning: cannot optimize loop, the loop=
 counter may overflow
=2E./../../grub-core/io/gzio.c:672: warning: cannot optimize loop, the loop=
 counter may overflow
=2E./../../grub-core/io/gzio.c:788: warning: cannot optimize loop, the loop=
 counter may overflow
=2E./../../grub-core/io/gzio.c:785: warning: cannot optimize loop, the loop=
 counter may overflow
=2E./../../grub-core/io/gzio.c:1009: warning: cannot optimize loop, the loo=
p counter may overflow
=2E./../../grub-core/normal/cmdline.c:56: warning: cannot optimize possibly=
 infinite loops
=2E./../../grub-core/normal/charset.c:737: warning: cannot optimize possibl=
y infinite loops
grub_script.tab.c:2133: warning: cannot optimize loop, the loop counter may=
 overflow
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
=2E./../grub-core/disk/ldm.c:834: warning: 'res' may be used uninitialized =
in this function
=2E./../grub-core/commands/testload.c:80: warning: cannot optimize loop, th=
e loop counter may overflow
=2E./../grub-core/fs/zfs/zfs_sha256.c:132: warning: cannot optimize loop, t=
he loop counter may overflow
=2E./../grub-core/lib/LzmaEnc.c:1214: warning: cannot optimize possibly inf=
inite loops
=2E./../grub-core/io/gzio.c:517: warning: cannot optimize possibly infinite=
 loops
=2E./../grub-core/io/gzio.c:716: warning: cannot optimize loop, the loop co=
unter may overflow
=2E./../grub-core/io/gzio.c:711: warning: cannot optimize loop, the loop co=
unter may overflow
=2E./../grub-core/io/gzio.c:694: warning: cannot optimize loop, the loop co=
unter may overflow
=2E./../grub-core/io/gzio.c:672: warning: cannot optimize loop, the loop co=
unter may overflow
=2E./../grub-core/lib/minilzo/minilzo.c:4187: warning: logical '&&' with no=
n-zero constant will always evaluate as true
=2E./../grub-core/lib/minilzo/minilzo.c:4526: warning: logical '&&' with no=
n-zero constant will always evaluate as true
grub_script.tab.c:2133: warning: cannot optimize loop, the loop counter may=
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
=2E./../util/grub-mkfont.c:720: warning: cannot optimize possibly infinite =
loops
=2E./../../grub-core/gnulib/regexec.c:2802: warning: cannot optimize possib=
ly infinite loops
=2E./../../grub-core/gnulib/regexec.c:2443: warning: cannot optimize possib=
ly infinite loops
=2E./../../grub-core/gnulib/regcomp.c:2588: warning: cannot optimize possib=
ly infinite loops
=2E./../../grub-core/gnulib/regcomp.c:2554: warning: cannot optimize possib=
ly infinite loops
=2E./../../grub-core/io/gzio.c:517: warning: cannot optimize possibly infin=
ite loops
=2E./../../grub-core/io/gzio.c:918: warning: cannot optimize loop, the loop=
 counter may overflow
=2E./../../grub-core/io/gzio.c:931: warning: cannot optimize loop, the loop=
 counter may overflow
=2E./../../grub-core/io/gzio.c:946: warning: cannot optimize loop, the loop=
 counter may overflow
=2E./../../grub-core/io/gzio.c:888: warning: cannot optimize loop, the loop=
 counter may overflow
=2E./../../grub-core/io/gzio.c:876: warning: cannot optimize loop, the loop=
 counter may overflow
=2E./../../grub-core/io/gzio.c:873: warning: cannot optimize loop, the loop=
 counter may overflow
=2E./../../grub-core/io/gzio.c:870: warning: cannot optimize loop, the loop=
 counter may overflow
=2E./../../grub-core/io/gzio.c:716: warning: cannot optimize loop, the loop=
 counter may overflow
=2E./../../grub-core/io/gzio.c:711: warning: cannot optimize loop, the loop=
 counter may overflow
=2E./../../grub-core/io/gzio.c:694: warning: cannot optimize loop, the loop=
 counter may overflow
=2E./../../grub-core/io/gzio.c:672: warning: cannot optimize loop, the loop=
 counter may overflow
=2E./../../grub-core/io/gzio.c:788: warning: cannot optimize loop, the loop=
 counter may overflow
=2E./../../grub-core/io/gzio.c:785: warning: cannot optimize loop, the loop=
 counter may overflow
=2E./../../grub-core/io/gzio.c:1009: warning: cannot optimize loop, the loo=
p counter may overflow
=2E./../../grub-core/normal/cmdline.c:56: warning: cannot optimize possibly=
 infinite loops
=2E./../../grub-core/normal/charset.c:737: warning: cannot optimize possibl=
y infinite loops
grub_script.tab.c:2133: warning: cannot optimize loop, the loop counter may=
 overflow
=2E./../../grub-core/lib/minilzo/minilzo.c:4187: warning: logical '&&' with=
 non-zero constant will always evaluate as true
=2E./../../grub-core/lib/minilzo/minilzo.c:4526: warning: logical '&&' with=
 non-zero constant will always evaluate as true
=2E./../../grub-core/lib/libgcrypt-grub/cipher/serpent.c:591: warning: comp=
arison between signed and unsigned integer expressions
=2E./../../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:173: warning: com=
parison between signed and unsigned integer expressions

Obviously most of those overlap.

--=20
Len Sorensen

