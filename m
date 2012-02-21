Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Rzxtf-00078Y-Pt
	for mharc-grub-devel@gnu.org; Tue, 21 Feb 2012 17:09:19 -0500
Received: from eggs.gnu.org ([140.186.70.92]:59896)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RzxRn-0000vh-Fl
	for grub-devel@gnu.org; Tue, 21 Feb 2012 16:40:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RzxRc-0005pj-26
	for grub-devel@gnu.org; Tue, 21 Feb 2012 16:40:31 -0500
Received: from physclub.uwaterloo.ca ([129.97.134.17]:40361
	helo=caffeine.csclub.uwaterloo.ca)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RzxRb-0005p3-E2
	for grub-devel@gnu.org; Tue, 21 Feb 2012 16:40:20 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 1C5D21A65; Tue, 21 Feb 2012 16:40:14 -0500 (EST)
Date: Tue, 21 Feb 2012 16:40:14 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Lists and aliasing (Re: Freeze on 27 February)
Message-ID: <20120221214014.GA28036@caffeine.csclub.uwaterloo.ca>
References: <4F43C25C.2040106@gmail.com>
	<20120221161943.GI27742@caffeine.csclub.uwaterloo.ca>
	<4F43CFD0.3010703@gmail.com>
	<20120221184627.GK27742@caffeine.csclub.uwaterloo.ca>
	<20120221195838.GA24235@caffeine.csclub.uwaterloo.ca>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="wRRV7LY7NUeQGEoC"
Content-Disposition: inline
In-Reply-To: <20120221195838.GA24235@caffeine.csclub.uwaterloo.ca>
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
X-List-Received-Date: Tue, 21 Feb 2012 22:09:17 -0000


--wRRV7LY7NUeQGEoC
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Tue, Feb 21, 2012 at 02:58:38PM -0500,  wrote:
> Using gcc 4.6 drops that to 199 warnings, so gcc 4.4 is a bit more whiny
> than 4.6.

60% of those warnings are for three functions in argp.h not having
prototypes.  After stupidly adding those prototypes (there might be a
better way to handle it than I did), the warnings with gcc 4.6 drops to
about 80.

Here is the trimmed down log of just the compile commands that had
warnings using gcc 4.6 which did not involve argp.h prototypes.

-- 
Len Sorensen

--wRRV7LY7NUeQGEoC
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename="build.gcc46.warnings.log"
Content-Transfer-Encoding: quoted-printable

gcc-4.6 -DHAVE_CONFIG_H -I. -I../..  -Wall -W -I./include -DGRUB_UTIL=3D1 -=
DGRUB_LIBDIR=3D\"/usr/lib/grub\" -DLOCALEDIR=3D\"/usr/share/locale\"  -DGRU=
B_MACHINE_EMU=3D1 -DGRUB_MACHINE=3DPOWERPC_EMU -DGRUB_TARGET_CPU_POWERPC=3D=
1 -DGRUB_FILE=3D\"grub-core/fs/zfs/zfs_sha256.c\" -I. -I../.. -I. -I../.. -=
I../../include -I./include  -I../../grub-core/lib/minilzo -I../../grub-core=
/lib/xzembed -DMINILZO_HAVE_CONFIG_H                -g -Wall -O2 -Wall -W -=
Wshadow -Wold-style-declaration -Wold-style-definition -Wpointer-arith -Wun=
def -Wextra -Waddress -Warray-bounds -Wattributes -Wbuiltin-macro-redefined=
 -Wcast-align -Wchar-subscripts -Wclobbered -Wcomment -Wcoverage-mismatch -=
Wdeprecated -Wdeprecated-declarations -Wdisabled-optimization -Wdiv-by-zero=
 -Wempty-body -Wendif-labels -Wfloat-equal -Wformat-contains-nul -Wformat-e=
xtra-args -Wformat-security -Wformat-y2k -Wignored-qualifiers -Wimplicit -W=
implicit-function-declaration -Wimplicit-int -Winit-self -Wint-to-pointer-c=
ast -Winvalid-pch -Wunsafe-loop-optimizations -Wlogical-op -Wmain -Wmissing=
-braces -Wmissing-field-initializers -Wmissing-format-attribute -Wmissing-n=
oreturn -Wmudflap -Wmultichar -Wnonnull -Woverflow -Wpacked-bitfield-compat=
 -Wparentheses -Wpointer-arith -Wpointer-to-int-cast -Wreturn-type -Wsequen=
ce-point -Wshadow -Wsign-compare -Wstack-protector -Wstrict-aliasing -Wswit=
ch -Wsync-nand -Wtrigraphs  -Wtype-limits -Wundef -Wuninitialized -Wunknown=
-pragmas -Wunreachable-code -Wunused -Wunused-function -Wunused-label -Wunu=
sed-parameter -Wunused-result -Wunused-value  -Wunused-variable -Wvariadic-=
macros -Wvolatile-register-var -Wwrite-strings -Wmissing-declarations -Wmis=
sing-parameter-type  -Wmissing-prototypes -Wnested-externs -Wstrict-prototy=
pes -Wpointer-sign  -fno-builtin -Wno-undef                -c -o grub-core/=
fs/zfs/libgrubmods_a-zfs_sha256.o `test -f 'grub-core/fs/zfs/zfs_sha256.c' =
|| echo '../../'`grub-core/fs/zfs/zfs_sha256.c
=2E./../grub-core/fs/zfs/zfs_sha256.c: In function 'zio_checksum_SHA256':
=2E./../grub-core/fs/zfs/zfs_sha256.c:132:3: warning: cannot optimize loop,=
 the loop counter may overflow [-Wunsafe-loop-optimizations]
gcc-4.6 -DHAVE_CONFIG_H -I. -I../..  -Wall -W -I./include -DGRUB_UTIL=3D1 -=
DGRUB_LIBDIR=3D\"/usr/lib/grub\" -DLOCALEDIR=3D\"/usr/share/locale\"  -DGRU=
B_MACHINE_EMU=3D1 -DGRUB_MACHINE=3DPOWERPC_EMU -DGRUB_TARGET_CPU_POWERPC=3D=
1 -DGRUB_FILE=3D\"grub-core/lib/LzmaEnc.c\" -I. -I../.. -I. -I../.. -I../..=
/include -I./include  -I../../grub-core/lib/minilzo -I../../grub-core/lib/x=
zembed -DMINILZO_HAVE_CONFIG_H                -g -Wall -O2 -Wall -W -Wshado=
w -Wold-style-declaration -Wold-style-definition -Wpointer-arith -Wundef -W=
extra -Waddress -Warray-bounds -Wattributes -Wbuiltin-macro-redefined -Wcas=
t-align -Wchar-subscripts -Wclobbered -Wcomment -Wcoverage-mismatch -Wdepre=
cated -Wdeprecated-declarations -Wdisabled-optimization -Wdiv-by-zero -Wemp=
ty-body -Wendif-labels -Wfloat-equal -Wformat-contains-nul -Wformat-extra-a=
rgs -Wformat-security -Wformat-y2k -Wignored-qualifiers -Wimplicit -Wimplic=
it-function-declaration -Wimplicit-int -Winit-self -Wint-to-pointer-cast -W=
invalid-pch -Wunsafe-loop-optimizations -Wlogical-op -Wmain -Wmissing-brace=
s -Wmissing-field-initializers -Wmissing-format-attribute -Wmissing-noretur=
n -Wmudflap -Wmultichar -Wnonnull -Woverflow -Wpacked-bitfield-compat -Wpar=
entheses -Wpointer-arith -Wpointer-to-int-cast -Wreturn-type -Wsequence-poi=
nt -Wshadow -Wsign-compare -Wstack-protector -Wstrict-aliasing -Wswitch -Ws=
ync-nand -Wtrigraphs  -Wtype-limits -Wundef -Wuninitialized -Wunknown-pragm=
as -Wunreachable-code -Wunused -Wunused-function -Wunused-label -Wunused-pa=
rameter -Wunused-result -Wunused-value  -Wunused-variable -Wvariadic-macros=
 -Wvolatile-register-var -Wwrite-strings -Wmissing-declarations -Wmissing-p=
arameter-type  -Wmissing-prototypes -Wnested-externs -Wstrict-prototypes -W=
pointer-sign  -fno-builtin -Wno-undef                -c -o grub-core/lib/li=
bgrubmods_a-LzmaEnc.o `test -f 'grub-core/lib/LzmaEnc.c' || echo '../../'`g=
rub-core/lib/LzmaEnc.c
=2E./../grub-core/lib/LzmaEnc.c: In function 'LzmaEnc_Encode':
=2E./../grub-core/lib/LzmaEnc.c:1214:9: warning: cannot optimize possibly i=
nfinite loops [-Wunsafe-loop-optimizations]
gcc-4.6 -DHAVE_CONFIG_H -I. -I../..  -Wall -W -I./include -DGRUB_UTIL=3D1 -=
DGRUB_LIBDIR=3D\"/usr/lib/grub\" -DLOCALEDIR=3D\"/usr/share/locale\"  -DGRU=
B_MACHINE_EMU=3D1 -DGRUB_MACHINE=3DPOWERPC_EMU -DGRUB_TARGET_CPU_POWERPC=3D=
1 -DGRUB_FILE=3D\"grub-core/io/gzio.c\" -I. -I../.. -I. -I../.. -I../../inc=
lude -I./include  -I../../grub-core/lib/minilzo -I../../grub-core/lib/xzemb=
ed -DMINILZO_HAVE_CONFIG_H                -g -Wall -O2 -Wall -W -Wshadow -W=
old-style-declaration -Wold-style-definition -Wpointer-arith -Wundef -Wextr=
a -Waddress -Warray-bounds -Wattributes -Wbuiltin-macro-redefined -Wcast-al=
ign -Wchar-subscripts -Wclobbered -Wcomment -Wcoverage-mismatch -Wdeprecate=
d -Wdeprecated-declarations -Wdisabled-optimization -Wdiv-by-zero -Wempty-b=
ody -Wendif-labels -Wfloat-equal -Wformat-contains-nul -Wformat-extra-args =
-Wformat-security -Wformat-y2k -Wignored-qualifiers -Wimplicit -Wimplicit-f=
unction-declaration -Wimplicit-int -Winit-self -Wint-to-pointer-cast -Winva=
lid-pch -Wunsafe-loop-optimizations -Wlogical-op -Wmain -Wmissing-braces -W=
missing-field-initializers -Wmissing-format-attribute -Wmissing-noreturn -W=
mudflap -Wmultichar -Wnonnull -Woverflow -Wpacked-bitfield-compat -Wparenth=
eses -Wpointer-arith -Wpointer-to-int-cast -Wreturn-type -Wsequence-point -=
Wshadow -Wsign-compare -Wstack-protector -Wstrict-aliasing -Wswitch -Wsync-=
nand -Wtrigraphs  -Wtype-limits -Wundef -Wuninitialized -Wunknown-pragmas -=
Wunreachable-code -Wunused -Wunused-function -Wunused-label -Wunused-parame=
ter -Wunused-result -Wunused-value  -Wunused-variable -Wvariadic-macros -Wv=
olatile-register-var -Wwrite-strings -Wmissing-declarations -Wmissing-param=
eter-type  -Wmissing-prototypes -Wnested-externs -Wstrict-prototypes -Wpoin=
ter-sign  -fno-builtin -Wno-undef                -c -o grub-core/io/libgrub=
mods_a-gzio.o `test -f 'grub-core/io/gzio.c' || echo '../../'`grub-core/io/=
gzio.c
=2E./../grub-core/io/gzio.c: In function 'grub_gzio_read_real':
=2E./../grub-core/io/gzio.c:716:8: warning: cannot optimize loop, the loop =
counter may overflow [-Wunsafe-loop-optimizations]
=2E./../grub-core/io/gzio.c:711:7: warning: cannot optimize loop, the loop =
counter may overflow [-Wunsafe-loop-optimizations]
=2E./../grub-core/io/gzio.c:694:8: warning: cannot optimize loop, the loop =
counter may overflow [-Wunsafe-loop-optimizations]
=2E./../grub-core/io/gzio.c:672:3: warning: cannot optimize loop, the loop =
counter may overflow [-Wunsafe-loop-optimizations]
gcc-4.6 -DHAVE_CONFIG_H -I. -I../..  -Wall -W -I./include -DGRUB_UTIL=3D1 -=
DGRUB_LIBDIR=3D\"/usr/lib/grub\" -DLOCALEDIR=3D\"/usr/share/locale\"  -DGRU=
B_MACHINE_EMU=3D1 -DGRUB_MACHINE=3DPOWERPC_EMU -DGRUB_TARGET_CPU_POWERPC=3D=
1 -DGRUB_FILE=3D\"grub-core/lib/xzembed/xz_dec_bcj.c\" -I. -I../.. -I. -I..=
/.. -I../../include -I./include  -I../../grub-core/lib/minilzo -I../../grub=
-core/lib/xzembed -DMINILZO_HAVE_CONFIG_H                -g -Wall -O2 -Wall=
 -W -Wshadow -Wold-style-declaration -Wold-style-definition -Wpointer-arith=
 -Wundef -Wextra -Waddress -Warray-bounds -Wattributes -Wbuiltin-macro-rede=
fined -Wcast-align -Wchar-subscripts -Wclobbered -Wcomment -Wcoverage-misma=
tch -Wdeprecated -Wdeprecated-declarations -Wdisabled-optimization -Wdiv-by=
-zero -Wempty-body -Wendif-labels -Wfloat-equal -Wformat-contains-nul -Wfor=
mat-extra-args -Wformat-security -Wformat-y2k -Wignored-qualifiers -Wimplic=
it -Wimplicit-function-declaration -Wimplicit-int -Winit-self -Wint-to-poin=
ter-cast -Winvalid-pch -Wunsafe-loop-optimizations -Wlogical-op -Wmain -Wmi=
ssing-braces -Wmissing-field-initializers -Wmissing-format-attribute -Wmiss=
ing-noreturn -Wmudflap -Wmultichar -Wnonnull -Woverflow -Wpacked-bitfield-c=
ompat -Wparentheses -Wpointer-arith -Wpointer-to-int-cast -Wreturn-type -Ws=
equence-point -Wshadow -Wsign-compare -Wstack-protector -Wstrict-aliasing -=
Wswitch -Wsync-nand -Wtrigraphs  -Wtype-limits -Wundef -Wuninitialized -Wun=
known-pragmas -Wunreachable-code -Wunused -Wunused-function -Wunused-label =
-Wunused-parameter -Wunused-result -Wunused-value  -Wunused-variable -Wvari=
adic-macros -Wvolatile-register-var -Wwrite-strings -Wmissing-declarations =
-Wmissing-parameter-type  -Wmissing-prototypes -Wnested-externs -Wstrict-pr=
ototypes -Wpointer-sign  -fno-builtin -Wno-undef                -c -o grub-=
core/lib/xzembed/libgrubmods_a-xz_dec_bcj.o `test -f 'grub-core/lib/xzembed=
/xz_dec_bcj.c' || echo '../../'`grub-core/lib/xzembed/xz_dec_bcj.c
=2E./../grub-core/lib/xzembed/xz_dec_bcj.c: In function 'bcj_powerpc.isra.0=
':
=2E./../grub-core/lib/xzembed/xz_dec_bcj.c:171:2: warning: cannot optimize =
loop, the loop counter may overflow [-Wunsafe-loop-optimizations]
gcc-4.6 -DHAVE_CONFIG_H -I. -I../..  -Wall -W -I./include -DGRUB_UTIL=3D1 -=
DGRUB_LIBDIR=3D\"/usr/lib/grub\" -DLOCALEDIR=3D\"/usr/share/locale\"  -DGRU=
B_MACHINE_EMU=3D1 -DGRUB_MACHINE=3DPOWERPC_EMU -DGRUB_TARGET_CPU_POWERPC=3D=
1 -DGRUB_FILE=3D\"grub-core/lib/libgcrypt-grub/cipher/serpent.c\" -I. -I../=
=2E. -I. -I../.. -I../../include -I./include  -I../../grub-core/lib/libgcry=
pt_wrap                -g -Wall -O2 -Wall -W -Wshadow -Wold-style-declarati=
on -Wold-style-definition -Wpointer-arith -Wundef -Wextra -Waddress -Warray=
-bounds -Wattributes -Wbuiltin-macro-redefined -Wcast-align -Wchar-subscrip=
ts -Wclobbered -Wcomment -Wcoverage-mismatch -Wdeprecated -Wdeprecated-decl=
arations -Wdisabled-optimization -Wdiv-by-zero -Wempty-body -Wendif-labels =
-Wfloat-equal -Wformat-contains-nul -Wformat-extra-args -Wformat-security -=
Wformat-y2k -Wignored-qualifiers -Wimplicit -Wimplicit-function-declaration=
 -Wimplicit-int -Winit-self -Wint-to-pointer-cast -Winvalid-pch -Wunsafe-lo=
op-optimizations -Wlogical-op -Wmain -Wmissing-braces -Wmissing-field-initi=
alizers -Wmissing-format-attribute -Wmissing-noreturn -Wmudflap -Wmultichar=
 -Wnonnull -Woverflow -Wpacked-bitfield-compat -Wparentheses -Wpointer-arit=
h -Wpointer-to-int-cast -Wreturn-type -Wsequence-point -Wshadow -Wsign-comp=
are -Wstack-protector -Wstrict-aliasing -Wswitch -Wsync-nand -Wtrigraphs  -=
Wtype-limits -Wundef -Wuninitialized -Wunknown-pragmas -Wunreachable-code -=
Wunused -Wunused-function -Wunused-label -Wunused-parameter -Wunused-result=
 -Wunused-value  -Wunused-variable -Wvariadic-macros -Wvolatile-register-va=
r -Wwrite-strings -Wmissing-declarations -Wmissing-parameter-type  -Wmissin=
g-prototypes -Wnested-externs -Wstrict-prototypes -Wpointer-sign  -Wno-erro=
r -Wno-missing-field-initializers                -c -o grub-core/lib/libgcr=
ypt-grub/cipher/libgrubgcry_a-serpent.o `test -f 'grub-core/lib/libgcrypt-g=
rub/cipher/serpent.c' || echo '../../'`grub-core/lib/libgcrypt-grub/cipher/=
serpent.c
=2E./../grub-core/lib/libgcrypt-grub/cipher/serpent.c: In function 'serpent=
_key_prepare':
=2E./../grub-core/lib/libgcrypt-grub/cipher/serpent.c:591:17: warning: comp=
arison between signed and unsigned integer expressions [-Wsign-compare]
gcc-4.6 -DHAVE_CONFIG_H -I. -I../..  -Wall -W -I./include -DGRUB_UTIL=3D1 -=
DGRUB_LIBDIR=3D\"/usr/lib/grub\" -DLOCALEDIR=3D\"/usr/share/locale\"  -DGRU=
B_MACHINE_EMU=3D1 -DGRUB_MACHINE=3DPOWERPC_EMU -DGRUB_TARGET_CPU_POWERPC=3D=
1 -DGRUB_FILE=3D\"grub-core/lib/libgcrypt-grub/cipher/rijndael.c\" -I. -I..=
/.. -I. -I../.. -I../../include -I./include  -I../../grub-core/lib/libgcryp=
t_wrap                -g -Wall -O2 -Wall -W -Wshadow -Wold-style-declaratio=
n -Wold-style-definition -Wpointer-arith -Wundef -Wextra -Waddress -Warray-=
bounds -Wattributes -Wbuiltin-macro-redefined -Wcast-align -Wchar-subscript=
s -Wclobbered -Wcomment -Wcoverage-mismatch -Wdeprecated -Wdeprecated-decla=
rations -Wdisabled-optimization -Wdiv-by-zero -Wempty-body -Wendif-labels -=
Wfloat-equal -Wformat-contains-nul -Wformat-extra-args -Wformat-security -W=
format-y2k -Wignored-qualifiers -Wimplicit -Wimplicit-function-declaration =
-Wimplicit-int -Winit-self -Wint-to-pointer-cast -Winvalid-pch -Wunsafe-loo=
p-optimizations -Wlogical-op -Wmain -Wmissing-braces -Wmissing-field-initia=
lizers -Wmissing-format-attribute -Wmissing-noreturn -Wmudflap -Wmultichar =
-Wnonnull -Woverflow -Wpacked-bitfield-compat -Wparentheses -Wpointer-arith=
 -Wpointer-to-int-cast -Wreturn-type -Wsequence-point -Wshadow -Wsign-compa=
re -Wstack-protector -Wstrict-aliasing -Wswitch -Wsync-nand -Wtrigraphs  -W=
type-limits -Wundef -Wuninitialized -Wunknown-pragmas -Wunreachable-code -W=
unused -Wunused-function -Wunused-label -Wunused-parameter -Wunused-result =
-Wunused-value  -Wunused-variable -Wvariadic-macros -Wvolatile-register-var=
 -Wwrite-strings -Wmissing-declarations -Wmissing-parameter-type  -Wmissing=
-prototypes -Wnested-externs -Wstrict-prototypes -Wpointer-sign  -Wno-error=
 -Wno-missing-field-initializers                -c -o grub-core/lib/libgcry=
pt-grub/cipher/libgrubgcry_a-rijndael.o `test -f 'grub-core/lib/libgcrypt-g=
rub/cipher/rijndael.c' || echo '../../'`grub-core/lib/libgcrypt-grub/cipher=
/rijndael.c
=2E./../grub-core/lib/libgcrypt-grub/cipher/rijndael.c: In function 'do_set=
key':
=2E./../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:173:21: warning: com=
parison between signed and unsigned integer expressions [-Wsign-compare]
=2E./../grub-core/lib/libgcrypt-grub/cipher/rijndael.c: In function 'do_enc=
rypt_aligned':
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
=2E./../grub-core/lib/libgcrypt-grub/cipher/rijndael.c: In function 'do_dec=
rypt_aligned':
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
gcc-4.6 -DHAVE_CONFIG_H -I. -I../..  -Wall -W -I./include -DGRUB_UTIL=3D1 -=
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
ype -Wsequence-point -Wshadow -Wsign-compare -Wstack-protector -Wstrict-ali=
asing -Wswitch -Wsync-nand -Wtrigraphs  -Wtype-limits -Wundef -Wuninitializ=
ed -Wunknown-pragmas -Wunreachable-code -Wunused -Wunused-function -Wunused=
-label -Wunused-parameter -Wunused-result -Wunused-value  -Wunused-variable=
 -Wvariadic-macros -Wvolatile-register-var -Wwrite-strings -Wmissing-declar=
ations -Wmissing-parameter-type  -Wmissing-prototypes -Wnested-externs -Wst=
rict-prototypes -Wpointer-sign -Wno-undef -Wno-sign-compare -Wno-unused -Wn=
o-unused-parameter -Wno-redundant-decls -Wno-unreachable-code -Wno-conversi=
on -Wno-old-style-definition -I/usr/include/freetype2   -c -o util/grub_mkf=
ont-grub-mkfont.o `test -f 'util/grub-mkfont.c' || echo '../../'`util/grub-=
mkfont.c
=2E./../util/grub-mkfont.c: In function 'main':
=2E./../util/grub-mkfont.c:720:7: warning: cannot optimize possibly infinit=
e loops [-Wunsafe-loop-optimizations]
gcc-4.6 -DHAVE_CONFIG_H -I. -I../../../grub-core -I..  -Wall -W -I../../../=
include -I../include  -DGRUB_MACHINE_EMU=3D1 -DGRUB_MACHINE=3DPOWERPC_EMU -=
DGRUB_TARGET_CPU_POWERPC=3D1 -m32 -DGRUB_FILE=3D\"io/gzio.c\" -I. -I../../.=
=2E/grub-core -I.. -I../../.. -I../../../include -I../include     -Os -Wall=
 -W -Wshadow -Wold-style-declaration -Wold-style-definition -Wpointer-arith=
 -Wundef -Wextra -Waddress -Warray-bounds -Wattributes -Wbuiltin-macro-rede=
fined -Wcast-align -Wchar-subscripts -Wclobbered -Wcomment -Wcoverage-misma=
tch -Wdeprecated -Wdeprecated-declarations -Wdisabled-optimization -Wdiv-by=
-zero -Wempty-body -Wendif-labels -Wfloat-equal -Wformat-contains-nul -Wfor=
mat-extra-args -Wformat-security -Wformat-y2k -Wignored-qualifiers -Wimplic=
it -Wimplicit-function-declaration -Wimplicit-int -Winit-self -Wint-to-poin=
ter-cast -Winvalid-pch -Wunsafe-loop-optimizations -Wlogical-op -Wmain -Wmi=
ssing-braces -Wmissing-field-initializers -Wmissing-format-attribute -Wmiss=
ing-noreturn -Wmudflap -Wmultichar -Wnonnull -Woverflow -Wpacked-bitfield-c=
ompat -Wparentheses -Wpointer-arith -Wpointer-to-int-cast -Wreturn-type -Ws=
equence-point -Wshadow -Wsign-compare -Wstack-protector -Wstrict-aliasing -=
Wswitch -Wsync-nand -Wtrigraphs  -Wtype-limits -Wundef -Wuninitialized -Wun=
known-pragmas -Wunreachable-code -Wunused -Wunused-function -Wunused-label =
-Wunused-parameter -Wunused-result -Wunused-value  -Wunused-variable -Wvari=
adic-macros -Wvolatile-register-var -Wwrite-strings -Wmissing-declarations =
-Wmissing-parameter-type  -Wmissing-prototypes -Wnested-externs -Wstrict-pr=
ototypes -Wpointer-sign -g -Wredundant-decls -Wmissing-prototypes -fno-dwar=
f2-cfi-asm -fno-asynchronous-unwind-tables -m32 -fno-stack-protector -Wno-t=
rampolines -DUSE_ASCII_FAILBACK=3D1 -DHAVE_UNIFONT_WIDTHSPEC=3D1         -f=
freestanding   -c -o io/gzio_module-gzio.o `test -f 'io/gzio.c' || echo '..=
/../../grub-core/'`io/gzio.c
=2E./../../grub-core/io/gzio.c: In function 'init_dynamic_block':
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
=2E./../../grub-core/io/gzio.c: In function 'grub_gzio_read_real':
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
gcc-4.6 -DHAVE_CONFIG_H -I. -I../../../grub-core -I..  -Wall -W -I../../../=
include -I../include  -DGRUB_MACHINE_EMU=3D1 -DGRUB_MACHINE=3DPOWERPC_EMU -=
DGRUB_TARGET_CPU_POWERPC=3D1 -m32 -DGRUB_FILE=3D\"normal/cmdline.c\" -I. -I=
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
mpare -Wstack-protector -Wstrict-aliasing -Wswitch -Wsync-nand -Wtrigraphs =
 -Wtype-limits -Wundef -Wuninitialized -Wunknown-pragmas -Wunreachable-code=
 -Wunused -Wunused-function -Wunused-label -Wunused-parameter -Wunused-resu=
lt -Wunused-value  -Wunused-variable -Wvariadic-macros -Wvolatile-register-=
var -Wwrite-strings -Wmissing-declarations -Wmissing-parameter-type  -Wmiss=
ing-prototypes -Wnested-externs -Wstrict-prototypes -Wpointer-sign -g -Wred=
undant-decls -Wmissing-prototypes -fno-dwarf2-cfi-asm -fno-asynchronous-unw=
ind-tables -m32 -fno-stack-protector -Wno-trampolines -DUSE_ASCII_FAILBACK=
=3D1 -DHAVE_UNIFONT_WIDTHSPEC=3D1         -ffreestanding -fno-builtin -Wno-=
redundant-decls   -c -o normal/normal_module-cmdline.o `test -f 'normal/cmd=
line.c' || echo '../../../grub-core/'`normal/cmdline.c
=2E./../../grub-core/normal/cmdline.c: In function 'grub_set_history':
=2E./../../grub-core/normal/cmdline.c:56:4: warning: cannot optimize possib=
ly infinite loops [-Wunsafe-loop-optimizations]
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
mpare -Wstack-protector -Wstrict-aliasing -Wswitch -Wsync-nand -Wtrigraphs =
 -Wtype-limits -Wundef -Wuninitialized -Wunknown-pragmas -Wunreachable-code=
 -Wunused -Wunused-function -Wunused-label -Wunused-parameter -Wunused-resu=
lt -Wunused-value  -Wunused-variable -Wvariadic-macros -Wvolatile-register-=
var -Wwrite-strings -Wmissing-declarations -Wmissing-parameter-type  -Wmiss=
ing-prototypes -Wnested-externs -Wstrict-prototypes -Wpointer-sign -g -Wred=
undant-decls -Wmissing-prototypes -fno-dwarf2-cfi-asm -fno-asynchronous-unw=
ind-tables -m32 -fno-stack-protector -Wno-trampolines -DUSE_ASCII_FAILBACK=
=3D1 -DHAVE_UNIFONT_WIDTHSPEC=3D1         -ffreestanding -fno-builtin -Wno-=
redundant-decls   -c -o normal/normal_module-charset.o `test -f 'normal/cha=
rset.c' || echo '../../../grub-core/'`normal/charset.c
=2E./../../grub-core/normal/charset.c: In function 'grub_bidi_line_logical_=
to_visual':
=2E./../../grub-core/normal/charset.c:737:6: warning: cannot optimize possi=
bly infinite loops [-Wunsafe-loop-optimizations]
=2E./../../grub-core/normal/charset.c:611:5: warning: cannot optimize possi=
bly infinite loops [-Wunsafe-loop-optimizations]
=2E./../../grub-core/normal/charset.c:668:6: warning: cannot optimize possi=
bly infinite loops [-Wunsafe-loop-optimizations]
gcc-4.6 -DHAVE_CONFIG_H -I. -I../../../grub-core -I..  -Wall -W -I../../../=
include -I../include  -DGRUB_MACHINE_EMU=3D1 -DGRUB_MACHINE=3DPOWERPC_EMU -=
DGRUB_TARGET_CPU_POWERPC=3D1 -m32 -DGRUB_FILE=3D\"commands/legacycfg.c\" -I=
=2E -I../../../grub-core -I.. -I../../.. -I../../../include -I../include   =
  -Os -Wall -W -Wshadow -Wold-style-declaration -Wold-style-definition -Wpo=
inter-arith -Wundef -Wextra -Waddress -Warray-bounds -Wattributes -Wbuiltin=
-macro-redefined -Wcast-align -Wchar-subscripts -Wclobbered -Wcomment -Wcov=
erage-mismatch -Wdeprecated -Wdeprecated-declarations -Wdisabled-optimizati=
on -Wdiv-by-zero -Wempty-body -Wendif-labels -Wfloat-equal -Wformat-contain=
s-nul -Wformat-extra-args -Wformat-security -Wformat-y2k -Wignored-qualifie=
rs -Wimplicit -Wimplicit-function-declaration -Wimplicit-int -Winit-self -W=
int-to-pointer-cast -Winvalid-pch -Wunsafe-loop-optimizations -Wlogical-op =
-Wmain -Wmissing-braces -Wmissing-field-initializers -Wmissing-format-attri=
bute -Wmissing-noreturn -Wmudflap -Wmultichar -Wnonnull -Woverflow -Wpacked=
-bitfield-compat -Wparentheses -Wpointer-arith -Wpointer-to-int-cast -Wretu=
rn-type -Wsequence-point -Wshadow -Wsign-compare -Wstack-protector -Wstrict=
-aliasing -Wswitch -Wsync-nand -Wtrigraphs  -Wtype-limits -Wundef -Wuniniti=
alized -Wunknown-pragmas -Wunreachable-code -Wunused -Wunused-function -Wun=
used-label -Wunused-parameter -Wunused-result -Wunused-value  -Wunused-vari=
able -Wvariadic-macros -Wvolatile-register-var -Wwrite-strings -Wmissing-de=
clarations -Wmissing-parameter-type  -Wmissing-prototypes -Wnested-externs =
-Wstrict-prototypes -Wpointer-sign -g -Wredundant-decls -Wmissing-prototype=
s -fno-dwarf2-cfi-asm -fno-asynchronous-unwind-tables -m32 -fno-stack-prote=
ctor -Wno-trampolines -DUSE_ASCII_FAILBACK=3D1 -DHAVE_UNIFONT_WIDTHSPEC=3D1=
         -ffreestanding   -c -o commands/legacycfg_module-legacycfg.o `test=
 -f 'commands/legacycfg.c' || echo '../../../grub-core/'`commands/legacycfg=
=2Ec
=2E./../../grub-core/commands/legacycfg.c: In function 'check_password_md5_=
real':
=2E./../../grub-core/commands/legacycfg.c:567:3: warning: cannot optimize l=
oop, the loop counter may overflow [-Wunsafe-loop-optimizations]
gcc-4.6 -DHAVE_CONFIG_H -I. -I../../../grub-core -I..  -Wall -W -I../../../=
include -I../include  -DGRUB_MACHINE_EMU=3D1 -DGRUB_MACHINE=3DPOWERPC_EMU -=
DGRUB_TARGET_CPU_POWERPC=3D1 -m32 -DGRUB_FILE=3D\"lib/xzembed/xz_dec_bcj.c\=
" -I. -I../../../grub-core -I.. -I../../.. -I../../../include -I../include =
  -I../../../grub-core/lib/posix_wrap -I../../../grub-core/lib/xzembed   -O=
s -Wall -W -Wshadow -Wold-style-declaration -Wold-style-definition -Wpointe=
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
ype -Wsequence-point -Wshadow -Wsign-compare -Wstack-protector -Wstrict-ali=
asing -Wswitch -Wsync-nand -Wtrigraphs  -Wtype-limits -Wundef -Wuninitializ=
ed -Wunknown-pragmas -Wunreachable-code -Wunused -Wunused-function -Wunused=
-label -Wunused-parameter -Wunused-result -Wunused-value  -Wunused-variable=
 -Wvariadic-macros -Wvolatile-register-var -Wwrite-strings -Wmissing-declar=
ations -Wmissing-parameter-type  -Wmissing-prototypes -Wnested-externs -Wst=
rict-prototypes -Wpointer-sign -g -Wredundant-decls -Wmissing-prototypes -f=
no-dwarf2-cfi-asm -fno-asynchronous-unwind-tables -m32 -fno-stack-protector=
 -Wno-trampolines -DUSE_ASCII_FAILBACK=3D1 -DHAVE_UNIFONT_WIDTHSPEC=3D1    =
     -ffreestanding -Wno-unreachable-code   -c -o lib/xzembed/xzio_module-x=
z_dec_bcj.o `test -f 'lib/xzembed/xz_dec_bcj.c' || echo '../../../grub-core=
/'`lib/xzembed/xz_dec_bcj.c
=2E./../../grub-core/lib/xzembed/xz_dec_bcj.c: In function 'bcj_powerpc.isr=
a.0':
=2E./../../grub-core/lib/xzembed/xz_dec_bcj.c:171:2: warning: cannot optimi=
ze loop, the loop counter may overflow [-Wunsafe-loop-optimizations]
gcc-4.6 -DHAVE_CONFIG_H -I. -I../../../grub-core -I..  -Wall -W -I../../../=
include -I../include  -DGRUB_MACHINE_EMU=3D1 -DGRUB_MACHINE=3DPOWERPC_EMU -=
DGRUB_TARGET_CPU_POWERPC=3D1 -m32 -DGRUB_FILE=3D\"lib/libgcrypt-grub/cipher=
/serpent.c\" -I. -I../../../grub-core -I.. -I../../.. -I../../../include -I=
=2E./include   -I../../../grub-core/lib/libgcrypt_wrap   -Os -Wall -W -Wsha=
dow -Wold-style-declaration -Wold-style-definition -Wpointer-arith -Wundef =
-Wextra -Waddress -Warray-bounds -Wattributes -Wbuiltin-macro-redefined -Wc=
ast-align -Wchar-subscripts -Wclobbered -Wcomment -Wcoverage-mismatch -Wdep=
recated -Wdeprecated-declarations -Wdisabled-optimization -Wdiv-by-zero -We=
mpty-body -Wendif-labels -Wfloat-equal -Wformat-contains-nul -Wformat-extra=
-args -Wformat-security -Wformat-y2k -Wignored-qualifiers -Wimplicit -Wimpl=
icit-function-declaration -Wimplicit-int -Winit-self -Wint-to-pointer-cast =
-Winvalid-pch -Wunsafe-loop-optimizations -Wlogical-op -Wmain -Wmissing-bra=
ces -Wmissing-field-initializers -Wmissing-format-attribute -Wmissing-noret=
urn -Wmudflap -Wmultichar -Wnonnull -Woverflow -Wpacked-bitfield-compat -Wp=
arentheses -Wpointer-arith -Wpointer-to-int-cast -Wreturn-type -Wsequence-p=
oint -Wshadow -Wsign-compare -Wstack-protector -Wstrict-aliasing -Wswitch -=
Wsync-nand -Wtrigraphs  -Wtype-limits -Wundef -Wuninitialized -Wunknown-pra=
gmas -Wunreachable-code -Wunused -Wunused-function -Wunused-label -Wunused-=
parameter -Wunused-result -Wunused-value  -Wunused-variable -Wvariadic-macr=
os -Wvolatile-register-var -Wwrite-strings -Wmissing-declarations -Wmissing=
-parameter-type  -Wmissing-prototypes -Wnested-externs -Wstrict-prototypes =
-Wpointer-sign -g -Wredundant-decls -Wmissing-prototypes -fno-dwarf2-cfi-as=
m -fno-asynchronous-unwind-tables -m32 -fno-stack-protector -Wno-trampoline=
s -DUSE_ASCII_FAILBACK=3D1 -DHAVE_UNIFONT_WIDTHSPEC=3D1         -ffreestand=
ing -Wno-error -Wno-missing-field-initializers   -c -o lib/libgcrypt-grub/c=
ipher/gcry_serpent_module-serpent.o `test -f 'lib/libgcrypt-grub/cipher/ser=
pent.c' || echo '../../../grub-core/'`lib/libgcrypt-grub/cipher/serpent.c
=2E./../../grub-core/lib/libgcrypt-grub/cipher/serpent.c: In function 'serp=
ent_key_prepare':
=2E./../../grub-core/lib/libgcrypt-grub/cipher/serpent.c:591:17: warning: c=
omparison between signed and unsigned integer expressions [-Wsign-compare]
gcc-4.6 -DHAVE_CONFIG_H -I. -I../../../grub-core -I..  -Wall -W -I../../../=
include -I../include  -DGRUB_MACHINE_EMU=3D1 -DGRUB_MACHINE=3DPOWERPC_EMU -=
DGRUB_TARGET_CPU_POWERPC=3D1 -m32 -DGRUB_FILE=3D\"lib/libgcrypt-grub/cipher=
/rijndael.c\" -I. -I../../../grub-core -I.. -I../../.. -I../../../include -=
I../include   -I../../../grub-core/lib/libgcrypt_wrap   -Os -Wall -W -Wshad=
ow -Wold-style-declaration -Wold-style-definition -Wpointer-arith -Wundef -=
Wextra -Waddress -Warray-bounds -Wattributes -Wbuiltin-macro-redefined -Wca=
st-align -Wchar-subscripts -Wclobbered -Wcomment -Wcoverage-mismatch -Wdepr=
ecated -Wdeprecated-declarations -Wdisabled-optimization -Wdiv-by-zero -Wem=
pty-body -Wendif-labels -Wfloat-equal -Wformat-contains-nul -Wformat-extra-=
args -Wformat-security -Wformat-y2k -Wignored-qualifiers -Wimplicit -Wimpli=
cit-function-declaration -Wimplicit-int -Winit-self -Wint-to-pointer-cast -=
Winvalid-pch -Wunsafe-loop-optimizations -Wlogical-op -Wmain -Wmissing-brac=
es -Wmissing-field-initializers -Wmissing-format-attribute -Wmissing-noretu=
rn -Wmudflap -Wmultichar -Wnonnull -Woverflow -Wpacked-bitfield-compat -Wpa=
rentheses -Wpointer-arith -Wpointer-to-int-cast -Wreturn-type -Wsequence-po=
int -Wshadow -Wsign-compare -Wstack-protector -Wstrict-aliasing -Wswitch -W=
sync-nand -Wtrigraphs  -Wtype-limits -Wundef -Wuninitialized -Wunknown-prag=
mas -Wunreachable-code -Wunused -Wunused-function -Wunused-label -Wunused-p=
arameter -Wunused-result -Wunused-value  -Wunused-variable -Wvariadic-macro=
s -Wvolatile-register-var -Wwrite-strings -Wmissing-declarations -Wmissing-=
parameter-type  -Wmissing-prototypes -Wnested-externs -Wstrict-prototypes -=
Wpointer-sign -g -Wredundant-decls -Wmissing-prototypes -fno-dwarf2-cfi-asm=
 -fno-asynchronous-unwind-tables -m32 -fno-stack-protector -Wno-trampolines=
 -DUSE_ASCII_FAILBACK=3D1 -DHAVE_UNIFONT_WIDTHSPEC=3D1         -ffreestandi=
ng -Wno-error -Wno-missing-field-initializers -Wno-cast-align -Wno-strict-a=
liasing   -c -o lib/libgcrypt-grub/cipher/gcry_rijndael_module-rijndael.o `=
test -f 'lib/libgcrypt-grub/cipher/rijndael.c' || echo '../../../grub-core/=
'`lib/libgcrypt-grub/cipher/rijndael.c
=2E./../../grub-core/lib/libgcrypt-grub/cipher/rijndael.c: In function 'do_=
setkey':
=2E./../../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:173:21: warning: =
comparison between signed and unsigned integer expressions [-Wsign-compare]
gcc-4.6 -DHAVE_CONFIG_H -I. -I../../../grub-core -I..  -Wall -W -I../../../=
include -I../include  -DGRUB_MACHINE_EMU=3D1 -DGRUB_MACHINE=3DPOWERPC_EMU -=
DGRUB_TARGET_CPU_POWERPC=3D1 -m32 -DGRUB_FILE=3D\"kern/corecmd.c\" -I. -I..=
/../../grub-core -I.. -I../../.. -I../../../include -I../include   -I../gru=
b-core/gnulib -I../../../grub-core/gnulib   -Os -Wall -W -Wshadow -Wold-sty=
le-declaration -Wold-style-definition -Wpointer-arith -Wundef -Wextra -Wadd=
ress -Warray-bounds -Wattributes -Wbuiltin-macro-redefined -Wcast-align -Wc=
har-subscripts -Wclobbered -Wcomment -Wcoverage-mismatch -Wdeprecated -Wdep=
recated-declarations -Wdisabled-optimization -Wdiv-by-zero -Wempty-body -We=
ndif-labels -Wfloat-equal -Wformat-contains-nul -Wformat-extra-args -Wforma=
t-security -Wformat-y2k -Wignored-qualifiers -Wimplicit -Wimplicit-function=
-declaration -Wimplicit-int -Winit-self -Wint-to-pointer-cast -Winvalid-pch=
 -Wunsafe-loop-optimizations -Wlogical-op -Wmain -Wmissing-braces -Wmissing=
-field-initializers -Wmissing-format-attribute -Wmissing-noreturn -Wmudflap=
 -Wmultichar -Wnonnull -Woverflow -Wpacked-bitfield-compat -Wparentheses -W=
pointer-arith -Wpointer-to-int-cast -Wreturn-type -Wsequence-point -Wshadow=
 -Wsign-compare -Wstack-protector -Wstrict-aliasing -Wswitch -Wsync-nand -W=
trigraphs  -Wtype-limits -Wundef -Wuninitialized -Wunknown-pragmas -Wunreac=
hable-code -Wunused -Wunused-function -Wunused-label -Wunused-parameter -Wu=
nused-result -Wunused-value  -Wunused-variable -Wvariadic-macros -Wvolatile=
-register-var -Wwrite-strings -Wmissing-declarations -Wmissing-parameter-ty=
pe  -Wmissing-prototypes -Wnested-externs -Wstrict-prototypes -Wpointer-sig=
n -g -Wredundant-decls -Wmissing-prototypes -fno-dwarf2-cfi-asm -fno-asynch=
ronous-unwind-tables -m32 -fno-stack-protector -Wno-trampolines -DUSE_ASCII=
_FAILBACK=3D1 -DHAVE_UNIFONT_WIDTHSPEC=3D1         -ffreestanding -Wno-unde=
f -Wno-sign-compare -Wno-unused -Wno-unused-parameter -Wno-redundant-decls =
-Wno-unreachable-code -Wno-conversion -Wno-old-style-definition   -c -o ker=
n/kernel_exec-corecmd.o `test -f 'kern/corecmd.c' || echo '../../../grub-co=
re/'`kern/corecmd.c
=2E./../../grub-core/kern/corecmd.c: In function 'grub_core_cmd_ls':
=2E./../../grub-core/kern/corecmd.c:171:10: warning: 'dev' may be used unin=
itialized in this function [-Wuninitialized]
gcc-4.6 -DHAVE_CONFIG_H -I. -I../..            -Wall -W -I./include -DGRUB_=
UTIL=3D1 -DGRUB_LIBDIR=3D\"/usr/lib/grub\" -DLOCALEDIR=3D\"/usr/share/local=
e\"  -DGRUB_MACHINE_IEEE1275=3D1 -DGRUB_MACHINE=3DPOWERPC_IEEE1275 -DGRUB_T=
ARGET_CPU_POWERPC=3D1 -DGRUB_FILE=3D\"grub-core/fs/zfs/zfs_sha256.c\" -I. -=
I../.. -I. -I../.. -I../../include -I./include  -I../../grub-core/lib/minil=
zo -I../../grub-core/lib/xzembed -DMINILZO_HAVE_CONFIG_H                -g =
-Wall -O2 -Wall -W -Wshadow -Wold-style-declaration -Wold-style-definition =
-Wpointer-arith -Wundef -Wextra -Waddress -Warray-bounds -Wattributes -Wbui=
ltin-macro-redefined -Wcast-align -Wchar-subscripts -Wclobbered -Wcomment -=
Wcoverage-mismatch -Wdeprecated -Wdeprecated-declarations -Wdisabled-optimi=
zation -Wdiv-by-zero -Wempty-body -Wendif-labels -Wfloat-equal -Wformat-con=
tains-nul -Wformat-extra-args -Wformat-security -Wformat-y2k -Wignored-qual=
ifiers -Wimplicit -Wimplicit-function-declaration -Wimplicit-int -Winit-sel=
f -Wint-to-pointer-cast -Winvalid-pch -Wunsafe-loop-optimizations -Wlogical=
-op -Wmain -Wmissing-braces -Wmissing-field-initializers -Wmissing-format-a=
ttribute -Wmissing-noreturn -Wmudflap -Wmultichar -Wnonnull -Woverflow -Wpa=
cked-bitfield-compat -Wparentheses -Wpointer-arith -Wpointer-to-int-cast -W=
return-type -Wsequence-point -Wshadow -Wsign-compare -Wstack-protector -Wst=
rict-aliasing -Wswitch -Wsync-nand -Wtrigraphs  -Wtype-limits -Wundef -Wuni=
nitialized -Wunknown-pragmas -Wunreachable-code -Wunused -Wunused-function =
-Wunused-label -Wunused-parameter -Wunused-result -Wunused-value  -Wunused-=
variable -Wvariadic-macros -Wvolatile-register-var -Wwrite-strings -Wmissin=
g-declarations -Wmissing-parameter-type  -Wmissing-prototypes -Wnested-exte=
rns -Wstrict-prototypes -Wpointer-sign  -fno-builtin -Wno-undef      -c -o =
grub-core/fs/zfs/libgrubmods_a-zfs_sha256.o `test -f 'grub-core/fs/zfs/zfs_=
sha256.c' || echo '../../'`grub-core/fs/zfs/zfs_sha256.c
=2E./../grub-core/fs/zfs/zfs_sha256.c: In function 'zio_checksum_SHA256':
=2E./../grub-core/fs/zfs/zfs_sha256.c:132:3: warning: cannot optimize loop,=
 the loop counter may overflow [-Wunsafe-loop-optimizations]
gcc-4.6 -DHAVE_CONFIG_H -I. -I../..            -Wall -W -I./include -DGRUB_=
UTIL=3D1 -DGRUB_LIBDIR=3D\"/usr/lib/grub\" -DLOCALEDIR=3D\"/usr/share/local=
e\"  -DGRUB_MACHINE_IEEE1275=3D1 -DGRUB_MACHINE=3DPOWERPC_IEEE1275 -DGRUB_T=
ARGET_CPU_POWERPC=3D1 -DGRUB_FILE=3D\"grub-core/lib/LzmaEnc.c\" -I. -I../..=
 -I. -I../.. -I../../include -I./include  -I../../grub-core/lib/minilzo -I.=
=2E/../grub-core/lib/xzembed -DMINILZO_HAVE_CONFIG_H                -g -Wal=
l -O2 -Wall -W -Wshadow -Wold-style-declaration -Wold-style-definition -Wpo=
inter-arith -Wundef -Wextra -Waddress -Warray-bounds -Wattributes -Wbuiltin=
-macro-redefined -Wcast-align -Wchar-subscripts -Wclobbered -Wcomment -Wcov=
erage-mismatch -Wdeprecated -Wdeprecated-declarations -Wdisabled-optimizati=
on -Wdiv-by-zero -Wempty-body -Wendif-labels -Wfloat-equal -Wformat-contain=
s-nul -Wformat-extra-args -Wformat-security -Wformat-y2k -Wignored-qualifie=
rs -Wimplicit -Wimplicit-function-declaration -Wimplicit-int -Winit-self -W=
int-to-pointer-cast -Winvalid-pch -Wunsafe-loop-optimizations -Wlogical-op =
-Wmain -Wmissing-braces -Wmissing-field-initializers -Wmissing-format-attri=
bute -Wmissing-noreturn -Wmudflap -Wmultichar -Wnonnull -Woverflow -Wpacked=
-bitfield-compat -Wparentheses -Wpointer-arith -Wpointer-to-int-cast -Wretu=
rn-type -Wsequence-point -Wshadow -Wsign-compare -Wstack-protector -Wstrict=
-aliasing -Wswitch -Wsync-nand -Wtrigraphs  -Wtype-limits -Wundef -Wuniniti=
alized -Wunknown-pragmas -Wunreachable-code -Wunused -Wunused-function -Wun=
used-label -Wunused-parameter -Wunused-result -Wunused-value  -Wunused-vari=
able -Wvariadic-macros -Wvolatile-register-var -Wwrite-strings -Wmissing-de=
clarations -Wmissing-parameter-type  -Wmissing-prototypes -Wnested-externs =
-Wstrict-prototypes -Wpointer-sign  -fno-builtin -Wno-undef      -c -o grub=
-core/lib/libgrubmods_a-LzmaEnc.o `test -f 'grub-core/lib/LzmaEnc.c' || ech=
o '../../'`grub-core/lib/LzmaEnc.c
=2E./../grub-core/lib/LzmaEnc.c: In function 'LzmaEnc_Encode':
=2E./../grub-core/lib/LzmaEnc.c:1214:9: warning: cannot optimize possibly i=
nfinite loops [-Wunsafe-loop-optimizations]
gcc-4.6 -DHAVE_CONFIG_H -I. -I../..            -Wall -W -I./include -DGRUB_=
UTIL=3D1 -DGRUB_LIBDIR=3D\"/usr/lib/grub\" -DLOCALEDIR=3D\"/usr/share/local=
e\"  -DGRUB_MACHINE_IEEE1275=3D1 -DGRUB_MACHINE=3DPOWERPC_IEEE1275 -DGRUB_T=
ARGET_CPU_POWERPC=3D1 -DGRUB_FILE=3D\"grub-core/io/gzio.c\" -I. -I../.. -I.=
 -I../.. -I../../include -I./include  -I../../grub-core/lib/minilzo -I../..=
/grub-core/lib/xzembed -DMINILZO_HAVE_CONFIG_H                -g -Wall -O2 =
-Wall -W -Wshadow -Wold-style-declaration -Wold-style-definition -Wpointer-=
arith -Wundef -Wextra -Waddress -Warray-bounds -Wattributes -Wbuiltin-macro=
-redefined -Wcast-align -Wchar-subscripts -Wclobbered -Wcomment -Wcoverage-=
mismatch -Wdeprecated -Wdeprecated-declarations -Wdisabled-optimization -Wd=
iv-by-zero -Wempty-body -Wendif-labels -Wfloat-equal -Wformat-contains-nul =
-Wformat-extra-args -Wformat-security -Wformat-y2k -Wignored-qualifiers -Wi=
mplicit -Wimplicit-function-declaration -Wimplicit-int -Winit-self -Wint-to=
-pointer-cast -Winvalid-pch -Wunsafe-loop-optimizations -Wlogical-op -Wmain=
 -Wmissing-braces -Wmissing-field-initializers -Wmissing-format-attribute -=
Wmissing-noreturn -Wmudflap -Wmultichar -Wnonnull -Woverflow -Wpacked-bitfi=
eld-compat -Wparentheses -Wpointer-arith -Wpointer-to-int-cast -Wreturn-typ=
e -Wsequence-point -Wshadow -Wsign-compare -Wstack-protector -Wstrict-alias=
ing -Wswitch -Wsync-nand -Wtrigraphs  -Wtype-limits -Wundef -Wuninitialized=
 -Wunknown-pragmas -Wunreachable-code -Wunused -Wunused-function -Wunused-l=
abel -Wunused-parameter -Wunused-result -Wunused-value  -Wunused-variable -=
Wvariadic-macros -Wvolatile-register-var -Wwrite-strings -Wmissing-declarat=
ions -Wmissing-parameter-type  -Wmissing-prototypes -Wnested-externs -Wstri=
ct-prototypes -Wpointer-sign  -fno-builtin -Wno-undef      -c -o grub-core/=
io/libgrubmods_a-gzio.o `test -f 'grub-core/io/gzio.c' || echo '../../'`gru=
b-core/io/gzio.c
=2E./../grub-core/io/gzio.c: In function 'grub_gzio_read_real':
=2E./../grub-core/io/gzio.c:716:8: warning: cannot optimize loop, the loop =
counter may overflow [-Wunsafe-loop-optimizations]
=2E./../grub-core/io/gzio.c:711:7: warning: cannot optimize loop, the loop =
counter may overflow [-Wunsafe-loop-optimizations]
=2E./../grub-core/io/gzio.c:694:8: warning: cannot optimize loop, the loop =
counter may overflow [-Wunsafe-loop-optimizations]
=2E./../grub-core/io/gzio.c:672:3: warning: cannot optimize loop, the loop =
counter may overflow [-Wunsafe-loop-optimizations]
gcc-4.6 -DHAVE_CONFIG_H -I. -I../..            -Wall -W -I./include -DGRUB_=
UTIL=3D1 -DGRUB_LIBDIR=3D\"/usr/lib/grub\" -DLOCALEDIR=3D\"/usr/share/local=
e\"  -DGRUB_MACHINE_IEEE1275=3D1 -DGRUB_MACHINE=3DPOWERPC_IEEE1275 -DGRUB_T=
ARGET_CPU_POWERPC=3D1 -DGRUB_FILE=3D\"grub-core/lib/xzembed/xz_dec_bcj.c\" =
-I. -I../.. -I. -I../.. -I../../include -I./include  -I../../grub-core/lib/=
minilzo -I../../grub-core/lib/xzembed -DMINILZO_HAVE_CONFIG_H              =
  -g -Wall -O2 -Wall -W -Wshadow -Wold-style-declaration -Wold-style-defini=
tion -Wpointer-arith -Wundef -Wextra -Waddress -Warray-bounds -Wattributes =
-Wbuiltin-macro-redefined -Wcast-align -Wchar-subscripts -Wclobbered -Wcomm=
ent -Wcoverage-mismatch -Wdeprecated -Wdeprecated-declarations -Wdisabled-o=
ptimization -Wdiv-by-zero -Wempty-body -Wendif-labels -Wfloat-equal -Wforma=
t-contains-nul -Wformat-extra-args -Wformat-security -Wformat-y2k -Wignored=
-qualifiers -Wimplicit -Wimplicit-function-declaration -Wimplicit-int -Wini=
t-self -Wint-to-pointer-cast -Winvalid-pch -Wunsafe-loop-optimizations -Wlo=
gical-op -Wmain -Wmissing-braces -Wmissing-field-initializers -Wmissing-for=
mat-attribute -Wmissing-noreturn -Wmudflap -Wmultichar -Wnonnull -Woverflow=
 -Wpacked-bitfield-compat -Wparentheses -Wpointer-arith -Wpointer-to-int-ca=
st -Wreturn-type -Wsequence-point -Wshadow -Wsign-compare -Wstack-protector=
 -Wstrict-aliasing -Wswitch -Wsync-nand -Wtrigraphs  -Wtype-limits -Wundef =
-Wuninitialized -Wunknown-pragmas -Wunreachable-code -Wunused -Wunused-func=
tion -Wunused-label -Wunused-parameter -Wunused-result -Wunused-value  -Wun=
used-variable -Wvariadic-macros -Wvolatile-register-var -Wwrite-strings -Wm=
issing-declarations -Wmissing-parameter-type  -Wmissing-prototypes -Wnested=
-externs -Wstrict-prototypes -Wpointer-sign  -fno-builtin -Wno-undef      -=
c -o grub-core/lib/xzembed/libgrubmods_a-xz_dec_bcj.o `test -f 'grub-core/l=
ib/xzembed/xz_dec_bcj.c' || echo '../../'`grub-core/lib/xzembed/xz_dec_bcj.c
=2E./../grub-core/lib/xzembed/xz_dec_bcj.c: In function 'bcj_powerpc.isra.0=
':
=2E./../grub-core/lib/xzembed/xz_dec_bcj.c:171:2: warning: cannot optimize =
loop, the loop counter may overflow [-Wunsafe-loop-optimizations]
gcc-4.6 -DHAVE_CONFIG_H -I. -I../..            -Wall -W -I./include -DGRUB_=
UTIL=3D1 -DGRUB_LIBDIR=3D\"/usr/lib/grub\" -DLOCALEDIR=3D\"/usr/share/local=
e\"  -DGRUB_MACHINE_IEEE1275=3D1 -DGRUB_MACHINE=3DPOWERPC_IEEE1275 -DGRUB_T=
ARGET_CPU_POWERPC=3D1 -DGRUB_FILE=3D\"grub-core/lib/libgcrypt-grub/cipher/s=
erpent.c\" -I. -I../.. -I. -I../.. -I../../include -I./include  -I../../gru=
b-core/lib/libgcrypt_wrap                -g -Wall -O2 -Wall -W -Wshadow -Wo=
ld-style-declaration -Wold-style-definition -Wpointer-arith -Wundef -Wextra=
 -Waddress -Warray-bounds -Wattributes -Wbuiltin-macro-redefined -Wcast-ali=
gn -Wchar-subscripts -Wclobbered -Wcomment -Wcoverage-mismatch -Wdeprecated=
 -Wdeprecated-declarations -Wdisabled-optimization -Wdiv-by-zero -Wempty-bo=
dy -Wendif-labels -Wfloat-equal -Wformat-contains-nul -Wformat-extra-args -=
Wformat-security -Wformat-y2k -Wignored-qualifiers -Wimplicit -Wimplicit-fu=
nction-declaration -Wimplicit-int -Winit-self -Wint-to-pointer-cast -Winval=
id-pch -Wunsafe-loop-optimizations -Wlogical-op -Wmain -Wmissing-braces -Wm=
issing-field-initializers -Wmissing-format-attribute -Wmissing-noreturn -Wm=
udflap -Wmultichar -Wnonnull -Woverflow -Wpacked-bitfield-compat -Wparenthe=
ses -Wpointer-arith -Wpointer-to-int-cast -Wreturn-type -Wsequence-point -W=
shadow -Wsign-compare -Wstack-protector -Wstrict-aliasing -Wswitch -Wsync-n=
and -Wtrigraphs  -Wtype-limits -Wundef -Wuninitialized -Wunknown-pragmas -W=
unreachable-code -Wunused -Wunused-function -Wunused-label -Wunused-paramet=
er -Wunused-result -Wunused-value  -Wunused-variable -Wvariadic-macros -Wvo=
latile-register-var -Wwrite-strings -Wmissing-declarations -Wmissing-parame=
ter-type  -Wmissing-prototypes -Wnested-externs -Wstrict-prototypes -Wpoint=
er-sign  -Wno-error -Wno-missing-field-initializers      -c -o grub-core/li=
b/libgcrypt-grub/cipher/libgrubgcry_a-serpent.o `test -f 'grub-core/lib/lib=
gcrypt-grub/cipher/serpent.c' || echo '../../'`grub-core/lib/libgcrypt-grub=
/cipher/serpent.c
=2E./../grub-core/lib/libgcrypt-grub/cipher/serpent.c: In function 'serpent=
_key_prepare':
=2E./../grub-core/lib/libgcrypt-grub/cipher/serpent.c:591:17: warning: comp=
arison between signed and unsigned integer expressions [-Wsign-compare]
gcc-4.6 -DHAVE_CONFIG_H -I. -I../..            -Wall -W -I./include -DGRUB_=
UTIL=3D1 -DGRUB_LIBDIR=3D\"/usr/lib/grub\" -DLOCALEDIR=3D\"/usr/share/local=
e\"  -DGRUB_MACHINE_IEEE1275=3D1 -DGRUB_MACHINE=3DPOWERPC_IEEE1275 -DGRUB_T=
ARGET_CPU_POWERPC=3D1 -DGRUB_FILE=3D\"grub-core/lib/libgcrypt-grub/cipher/r=
ijndael.c\" -I. -I../.. -I. -I../.. -I../../include -I./include  -I../../gr=
ub-core/lib/libgcrypt_wrap                -g -Wall -O2 -Wall -W -Wshadow -W=
old-style-declaration -Wold-style-definition -Wpointer-arith -Wundef -Wextr=
a -Waddress -Warray-bounds -Wattributes -Wbuiltin-macro-redefined -Wcast-al=
ign -Wchar-subscripts -Wclobbered -Wcomment -Wcoverage-mismatch -Wdeprecate=
d -Wdeprecated-declarations -Wdisabled-optimization -Wdiv-by-zero -Wempty-b=
ody -Wendif-labels -Wfloat-equal -Wformat-contains-nul -Wformat-extra-args =
-Wformat-security -Wformat-y2k -Wignored-qualifiers -Wimplicit -Wimplicit-f=
unction-declaration -Wimplicit-int -Winit-self -Wint-to-pointer-cast -Winva=
lid-pch -Wunsafe-loop-optimizations -Wlogical-op -Wmain -Wmissing-braces -W=
missing-field-initializers -Wmissing-format-attribute -Wmissing-noreturn -W=
mudflap -Wmultichar -Wnonnull -Woverflow -Wpacked-bitfield-compat -Wparenth=
eses -Wpointer-arith -Wpointer-to-int-cast -Wreturn-type -Wsequence-point -=
Wshadow -Wsign-compare -Wstack-protector -Wstrict-aliasing -Wswitch -Wsync-=
nand -Wtrigraphs  -Wtype-limits -Wundef -Wuninitialized -Wunknown-pragmas -=
Wunreachable-code -Wunused -Wunused-function -Wunused-label -Wunused-parame=
ter -Wunused-result -Wunused-value  -Wunused-variable -Wvariadic-macros -Wv=
olatile-register-var -Wwrite-strings -Wmissing-declarations -Wmissing-param=
eter-type  -Wmissing-prototypes -Wnested-externs -Wstrict-prototypes -Wpoin=
ter-sign  -Wno-error -Wno-missing-field-initializers      -c -o grub-core/l=
ib/libgcrypt-grub/cipher/libgrubgcry_a-rijndael.o `test -f 'grub-core/lib/l=
ibgcrypt-grub/cipher/rijndael.c' || echo '../../'`grub-core/lib/libgcrypt-g=
rub/cipher/rijndael.c
=2E./../grub-core/lib/libgcrypt-grub/cipher/rijndael.c: In function 'do_set=
key':
=2E./../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:173:21: warning: com=
parison between signed and unsigned integer expressions [-Wsign-compare]
=2E./../grub-core/lib/libgcrypt-grub/cipher/rijndael.c: In function 'do_enc=
rypt_aligned':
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
=2E./../grub-core/lib/libgcrypt-grub/cipher/rijndael.c: In function 'do_dec=
rypt_aligned':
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
gcc-4.6 -DHAVE_CONFIG_H -I. -I../..  -Wall -W -I./include -DGRUB_UTIL=3D1 -=
DGRUB_LIBDIR=3D\"/usr/lib/grub\" -DLOCALEDIR=3D\"/usr/share/locale\"  -DGRU=
B_MACHINE_IEEE1275=3D1 -DGRUB_MACHINE=3DPOWERPC_IEEE1275 -DGRUB_TARGET_CPU_=
POWERPC=3D1 -DGRUB_FILE=3D\"util/grub-mkfont.c\" -I. -I../.. -I. -I../.. -I=
=2E./../include -I./include -I./grub-core/gnulib -I../../grub-core/gnulib  =
 -g -Wall -O2 -Wall -W -Wshadow -Wold-style-declaration -Wold-style-definit=
ion -Wpointer-arith -Wundef -Wextra -Waddress -Warray-bounds -Wattributes -=
Wbuiltin-macro-redefined -Wcast-align -Wchar-subscripts -Wclobbered -Wcomme=
nt -Wcoverage-mismatch -Wdeprecated -Wdeprecated-declarations -Wdisabled-op=
timization -Wdiv-by-zero -Wempty-body -Wendif-labels -Wfloat-equal -Wformat=
-contains-nul -Wformat-extra-args -Wformat-security -Wformat-y2k -Wignored-=
qualifiers -Wimplicit -Wimplicit-function-declaration -Wimplicit-int -Winit=
-self -Wint-to-pointer-cast -Winvalid-pch -Wunsafe-loop-optimizations -Wlog=
ical-op -Wmain -Wmissing-braces -Wmissing-field-initializers -Wmissing-form=
at-attribute -Wmissing-noreturn -Wmudflap -Wmultichar -Wnonnull -Woverflow =
-Wpacked-bitfield-compat -Wparentheses -Wpointer-arith -Wpointer-to-int-cas=
t -Wreturn-type -Wsequence-point -Wshadow -Wsign-compare -Wstack-protector =
-Wstrict-aliasing -Wswitch -Wsync-nand -Wtrigraphs  -Wtype-limits -Wundef -=
Wuninitialized -Wunknown-pragmas -Wunreachable-code -Wunused -Wunused-funct=
ion -Wunused-label -Wunused-parameter -Wunused-result -Wunused-value  -Wunu=
sed-variable -Wvariadic-macros -Wvolatile-register-var -Wwrite-strings -Wmi=
ssing-declarations -Wmissing-parameter-type  -Wmissing-prototypes -Wnested-=
externs -Wstrict-prototypes -Wpointer-sign -Wno-undef -Wno-sign-compare -Wn=
o-unused -Wno-unused-parameter -Wno-redundant-decls -Wno-unreachable-code -=
Wno-conversion -Wno-old-style-definition -I/usr/include/freetype2   -c -o u=
til/grub_mkfont-grub-mkfont.o `test -f 'util/grub-mkfont.c' || echo '../../=
'`util/grub-mkfont.c
=2E./../util/grub-mkfont.c: In function 'main':
=2E./../util/grub-mkfont.c:720:7: warning: cannot optimize possibly infinit=
e loops [-Wunsafe-loop-optimizations]
gcc-4.6 -DHAVE_CONFIG_H -I. -I../../../grub-core -I..  -Wall -W -I../../../=
include -I../include  -DGRUB_MACHINE_IEEE1275=3D1 -DGRUB_MACHINE=3DPOWERPC_=
IEEE1275 -DGRUB_TARGET_CPU_POWERPC=3D1 -m32 -nostdinc -isystem /usr/lib/gcc=
/powerpc-linux-gnu/4.6/include -DGRUB_FILE=3D\"io/gzio.c\" -I. -I../../../g=
rub-core -I.. -I../../.. -I../../../include -I../include     -Os -Wall -W -=
Wshadow -Wold-style-declaration -Wold-style-definition -Wpointer-arith -Wun=
def -Wextra -Waddress -Warray-bounds -Wattributes -Wbuiltin-macro-redefined=
 -Wcast-align -Wchar-subscripts -Wclobbered -Wcomment -Wcoverage-mismatch -=
Wdeprecated -Wdeprecated-declarations -Wdisabled-optimization -Wdiv-by-zero=
 -Wempty-body -Wendif-labels -Wfloat-equal -Wformat-contains-nul -Wformat-e=
xtra-args -Wformat-security -Wformat-y2k -Wignored-qualifiers -Wimplicit -W=
implicit-function-declaration -Wimplicit-int -Winit-self -Wint-to-pointer-c=
ast -Winvalid-pch -Wunsafe-loop-optimizations -Wlogical-op -Wmain -Wmissing=
-braces -Wmissing-field-initializers -Wmissing-format-attribute -Wmissing-n=
oreturn -Wmudflap -Wmultichar -Wnonnull -Woverflow -Wpacked-bitfield-compat=
 -Wparentheses -Wpointer-arith -Wpointer-to-int-cast -Wreturn-type -Wsequen=
ce-point -Wshadow -Wsign-compare -Wstack-protector -Wstrict-aliasing -Wswit=
ch -Wsync-nand -Wtrigraphs  -Wtype-limits -Wundef -Wuninitialized -Wunknown=
-pragmas -Wunreachable-code -Wunused -Wunused-function -Wunused-label -Wunu=
sed-parameter -Wunused-result -Wunused-value  -Wunused-variable -Wvariadic-=
macros -Wvolatile-register-var -Wwrite-strings -Wmissing-declarations -Wmis=
sing-parameter-type  -Wmissing-prototypes -Wnested-externs -Wstrict-prototy=
pes -Wpointer-sign -g -Wredundant-decls -Wmissing-prototypes -fno-dwarf2-cf=
i-asm -fno-asynchronous-unwind-tables -m32 -fno-stack-protector -Wno-trampo=
lines -DUSE_ASCII_FAILBACK=3D1 -DHAVE_UNIFONT_WIDTHSPEC=3D1         -ffrees=
tanding   -c -o io/gzio_module-gzio.o `test -f 'io/gzio.c' || echo '../../.=
=2E/grub-core/'`io/gzio.c
=2E./../../grub-core/io/gzio.c: In function 'init_dynamic_block':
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
=2E./../../grub-core/io/gzio.c: In function 'grub_gzio_read_real':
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
gcc-4.6 -DHAVE_CONFIG_H -I. -I../../../grub-core -I..  -Wall -W -I../../../=
include -I../include  -DGRUB_MACHINE_IEEE1275=3D1 -DGRUB_MACHINE=3DPOWERPC_=
IEEE1275 -DGRUB_TARGET_CPU_POWERPC=3D1 -m32 -nostdinc -isystem /usr/lib/gcc=
/powerpc-linux-gnu/4.6/include -DGRUB_FILE=3D\"normal/cmdline.c\" -I. -I../=
=2E./../grub-core -I.. -I../../.. -I../../../include -I../include   -I../..=
/../grub-core/lib/posix_wrap   -Os -Wall -W -Wshadow -Wold-style-declaratio=
n -Wold-style-definition -Wpointer-arith -Wundef -Wextra -Waddress -Warray-=
bounds -Wattributes -Wbuiltin-macro-redefined -Wcast-align -Wchar-subscript=
s -Wclobbered -Wcomment -Wcoverage-mismatch -Wdeprecated -Wdeprecated-decla=
rations -Wdisabled-optimization -Wdiv-by-zero -Wempty-body -Wendif-labels -=
Wfloat-equal -Wformat-contains-nul -Wformat-extra-args -Wformat-security -W=
format-y2k -Wignored-qualifiers -Wimplicit -Wimplicit-function-declaration =
-Wimplicit-int -Winit-self -Wint-to-pointer-cast -Winvalid-pch -Wunsafe-loo=
p-optimizations -Wlogical-op -Wmain -Wmissing-braces -Wmissing-field-initia=
lizers -Wmissing-format-attribute -Wmissing-noreturn -Wmudflap -Wmultichar =
-Wnonnull -Woverflow -Wpacked-bitfield-compat -Wparentheses -Wpointer-arith=
 -Wpointer-to-int-cast -Wreturn-type -Wsequence-point -Wshadow -Wsign-compa=
re -Wstack-protector -Wstrict-aliasing -Wswitch -Wsync-nand -Wtrigraphs  -W=
type-limits -Wundef -Wuninitialized -Wunknown-pragmas -Wunreachable-code -W=
unused -Wunused-function -Wunused-label -Wunused-parameter -Wunused-result =
-Wunused-value  -Wunused-variable -Wvariadic-macros -Wvolatile-register-var=
 -Wwrite-strings -Wmissing-declarations -Wmissing-parameter-type  -Wmissing=
-prototypes -Wnested-externs -Wstrict-prototypes -Wpointer-sign -g -Wredund=
ant-decls -Wmissing-prototypes -fno-dwarf2-cfi-asm -fno-asynchronous-unwind=
-tables -m32 -fno-stack-protector -Wno-trampolines -DUSE_ASCII_FAILBACK=3D1=
 -DHAVE_UNIFONT_WIDTHSPEC=3D1         -ffreestanding -fno-builtin -Wno-redu=
ndant-decls   -c -o normal/normal_module-cmdline.o `test -f 'normal/cmdline=
=2Ec' || echo '../../../grub-core/'`normal/cmdline.c
=2E./../../grub-core/normal/cmdline.c: In function 'grub_set_history':
=2E./../../grub-core/normal/cmdline.c:56:4: warning: cannot optimize possib=
ly infinite loops [-Wunsafe-loop-optimizations]
gcc-4.6 -DHAVE_CONFIG_H -I. -I../../../grub-core -I..  -Wall -W -I../../../=
include -I../include  -DGRUB_MACHINE_IEEE1275=3D1 -DGRUB_MACHINE=3DPOWERPC_=
IEEE1275 -DGRUB_TARGET_CPU_POWERPC=3D1 -m32 -nostdinc -isystem /usr/lib/gcc=
/powerpc-linux-gnu/4.6/include -DGRUB_FILE=3D\"normal/charset.c\" -I. -I../=
=2E./../grub-core -I.. -I../../.. -I../../../include -I../include   -I../..=
/../grub-core/lib/posix_wrap   -Os -Wall -W -Wshadow -Wold-style-declaratio=
n -Wold-style-definition -Wpointer-arith -Wundef -Wextra -Waddress -Warray-=
bounds -Wattributes -Wbuiltin-macro-redefined -Wcast-align -Wchar-subscript=
s -Wclobbered -Wcomment -Wcoverage-mismatch -Wdeprecated -Wdeprecated-decla=
rations -Wdisabled-optimization -Wdiv-by-zero -Wempty-body -Wendif-labels -=
Wfloat-equal -Wformat-contains-nul -Wformat-extra-args -Wformat-security -W=
format-y2k -Wignored-qualifiers -Wimplicit -Wimplicit-function-declaration =
-Wimplicit-int -Winit-self -Wint-to-pointer-cast -Winvalid-pch -Wunsafe-loo=
p-optimizations -Wlogical-op -Wmain -Wmissing-braces -Wmissing-field-initia=
lizers -Wmissing-format-attribute -Wmissing-noreturn -Wmudflap -Wmultichar =
-Wnonnull -Woverflow -Wpacked-bitfield-compat -Wparentheses -Wpointer-arith=
 -Wpointer-to-int-cast -Wreturn-type -Wsequence-point -Wshadow -Wsign-compa=
re -Wstack-protector -Wstrict-aliasing -Wswitch -Wsync-nand -Wtrigraphs  -W=
type-limits -Wundef -Wuninitialized -Wunknown-pragmas -Wunreachable-code -W=
unused -Wunused-function -Wunused-label -Wunused-parameter -Wunused-result =
-Wunused-value  -Wunused-variable -Wvariadic-macros -Wvolatile-register-var=
 -Wwrite-strings -Wmissing-declarations -Wmissing-parameter-type  -Wmissing=
-prototypes -Wnested-externs -Wstrict-prototypes -Wpointer-sign -g -Wredund=
ant-decls -Wmissing-prototypes -fno-dwarf2-cfi-asm -fno-asynchronous-unwind=
-tables -m32 -fno-stack-protector -Wno-trampolines -DUSE_ASCII_FAILBACK=3D1=
 -DHAVE_UNIFONT_WIDTHSPEC=3D1         -ffreestanding -fno-builtin -Wno-redu=
ndant-decls   -c -o normal/normal_module-charset.o `test -f 'normal/charset=
=2Ec' || echo '../../../grub-core/'`normal/charset.c
=2E./../../grub-core/normal/charset.c: In function 'grub_bidi_line_logical_=
to_visual':
=2E./../../grub-core/normal/charset.c:737:6: warning: cannot optimize possi=
bly infinite loops [-Wunsafe-loop-optimizations]
=2E./../../grub-core/normal/charset.c:611:5: warning: cannot optimize possi=
bly infinite loops [-Wunsafe-loop-optimizations]
=2E./../../grub-core/normal/charset.c:668:6: warning: cannot optimize possi=
bly infinite loops [-Wunsafe-loop-optimizations]
gcc-4.6 -DHAVE_CONFIG_H -I. -I../../../grub-core -I..  -Wall -W -I../../../=
include -I../include  -DGRUB_MACHINE_IEEE1275=3D1 -DGRUB_MACHINE=3DPOWERPC_=
IEEE1275 -DGRUB_TARGET_CPU_POWERPC=3D1 -m32 -nostdinc -isystem /usr/lib/gcc=
/powerpc-linux-gnu/4.6/include -DGRUB_FILE=3D\"lib/xzembed/xz_dec_bcj.c\" -=
I. -I../../../grub-core -I.. -I../../.. -I../../../include -I../include   -=
I../../../grub-core/lib/posix_wrap -I../../../grub-core/lib/xzembed   -Os -=
Wall -W -Wshadow -Wold-style-declaration -Wold-style-definition -Wpointer-a=
rith -Wundef -Wextra -Waddress -Warray-bounds -Wattributes -Wbuiltin-macro-=
redefined -Wcast-align -Wchar-subscripts -Wclobbered -Wcomment -Wcoverage-m=
ismatch -Wdeprecated -Wdeprecated-declarations -Wdisabled-optimization -Wdi=
v-by-zero -Wempty-body -Wendif-labels -Wfloat-equal -Wformat-contains-nul -=
Wformat-extra-args -Wformat-security -Wformat-y2k -Wignored-qualifiers -Wim=
plicit -Wimplicit-function-declaration -Wimplicit-int -Winit-self -Wint-to-=
pointer-cast -Winvalid-pch -Wunsafe-loop-optimizations -Wlogical-op -Wmain =
-Wmissing-braces -Wmissing-field-initializers -Wmissing-format-attribute -W=
missing-noreturn -Wmudflap -Wmultichar -Wnonnull -Woverflow -Wpacked-bitfie=
ld-compat -Wparentheses -Wpointer-arith -Wpointer-to-int-cast -Wreturn-type=
 -Wsequence-point -Wshadow -Wsign-compare -Wstack-protector -Wstrict-aliasi=
ng -Wswitch -Wsync-nand -Wtrigraphs  -Wtype-limits -Wundef -Wuninitialized =
-Wunknown-pragmas -Wunreachable-code -Wunused -Wunused-function -Wunused-la=
bel -Wunused-parameter -Wunused-result -Wunused-value  -Wunused-variable -W=
variadic-macros -Wvolatile-register-var -Wwrite-strings -Wmissing-declarati=
ons -Wmissing-parameter-type  -Wmissing-prototypes -Wnested-externs -Wstric=
t-prototypes -Wpointer-sign -g -Wredundant-decls -Wmissing-prototypes -fno-=
dwarf2-cfi-asm -fno-asynchronous-unwind-tables -m32 -fno-stack-protector -W=
no-trampolines -DUSE_ASCII_FAILBACK=3D1 -DHAVE_UNIFONT_WIDTHSPEC=3D1       =
  -ffreestanding -Wno-unreachable-code   -c -o lib/xzembed/xzio_module-xz_d=
ec_bcj.o `test -f 'lib/xzembed/xz_dec_bcj.c' || echo '../../../grub-core/'`=
lib/xzembed/xz_dec_bcj.c
=2E./../../grub-core/lib/xzembed/xz_dec_bcj.c: In function 'bcj_powerpc.isr=
a.0':
=2E./../../grub-core/lib/xzembed/xz_dec_bcj.c:171:2: warning: cannot optimi=
ze loop, the loop counter may overflow [-Wunsafe-loop-optimizations]
gcc-4.6 -DHAVE_CONFIG_H -I. -I../../../grub-core -I..  -Wall -W -I../../../=
include -I../include  -DGRUB_MACHINE_IEEE1275=3D1 -DGRUB_MACHINE=3DPOWERPC_=
IEEE1275 -DGRUB_TARGET_CPU_POWERPC=3D1 -m32 -nostdinc -isystem /usr/lib/gcc=
/powerpc-linux-gnu/4.6/include -DGRUB_FILE=3D\"lib/libgcrypt-grub/cipher/se=
rpent.c\" -I. -I../../../grub-core -I.. -I../../.. -I../../../include -I../=
include   -I../../../grub-core/lib/libgcrypt_wrap   -Os -Wall -W -Wshadow -=
Wold-style-declaration -Wold-style-definition -Wpointer-arith -Wundef -Wext=
ra -Waddress -Warray-bounds -Wattributes -Wbuiltin-macro-redefined -Wcast-a=
lign -Wchar-subscripts -Wclobbered -Wcomment -Wcoverage-mismatch -Wdeprecat=
ed -Wdeprecated-declarations -Wdisabled-optimization -Wdiv-by-zero -Wempty-=
body -Wendif-labels -Wfloat-equal -Wformat-contains-nul -Wformat-extra-args=
 -Wformat-security -Wformat-y2k -Wignored-qualifiers -Wimplicit -Wimplicit-=
function-declaration -Wimplicit-int -Winit-self -Wint-to-pointer-cast -Winv=
alid-pch -Wunsafe-loop-optimizations -Wlogical-op -Wmain -Wmissing-braces -=
Wmissing-field-initializers -Wmissing-format-attribute -Wmissing-noreturn -=
Wmudflap -Wmultichar -Wnonnull -Woverflow -Wpacked-bitfield-compat -Wparent=
heses -Wpointer-arith -Wpointer-to-int-cast -Wreturn-type -Wsequence-point =
-Wshadow -Wsign-compare -Wstack-protector -Wstrict-aliasing -Wswitch -Wsync=
-nand -Wtrigraphs  -Wtype-limits -Wundef -Wuninitialized -Wunknown-pragmas =
-Wunreachable-code -Wunused -Wunused-function -Wunused-label -Wunused-param=
eter -Wunused-result -Wunused-value  -Wunused-variable -Wvariadic-macros -W=
volatile-register-var -Wwrite-strings -Wmissing-declarations -Wmissing-para=
meter-type  -Wmissing-prototypes -Wnested-externs -Wstrict-prototypes -Wpoi=
nter-sign -g -Wredundant-decls -Wmissing-prototypes -fno-dwarf2-cfi-asm -fn=
o-asynchronous-unwind-tables -m32 -fno-stack-protector -Wno-trampolines -DU=
SE_ASCII_FAILBACK=3D1 -DHAVE_UNIFONT_WIDTHSPEC=3D1         -ffreestanding -=
Wno-error -Wno-missing-field-initializers   -c -o lib/libgcrypt-grub/cipher=
/gcry_serpent_module-serpent.o `test -f 'lib/libgcrypt-grub/cipher/serpent.=
c' || echo '../../../grub-core/'`lib/libgcrypt-grub/cipher/serpent.c
=2E./../../grub-core/lib/libgcrypt-grub/cipher/serpent.c: In function 'serp=
ent_key_prepare':
=2E./../../grub-core/lib/libgcrypt-grub/cipher/serpent.c:591:17: warning: c=
omparison between signed and unsigned integer expressions [-Wsign-compare]
gcc-4.6 -DHAVE_CONFIG_H -I. -I../../../grub-core -I..  -Wall -W -I../../../=
include -I../include  -DGRUB_MACHINE_IEEE1275=3D1 -DGRUB_MACHINE=3DPOWERPC_=
IEEE1275 -DGRUB_TARGET_CPU_POWERPC=3D1 -m32 -nostdinc -isystem /usr/lib/gcc=
/powerpc-linux-gnu/4.6/include -DGRUB_FILE=3D\"lib/libgcrypt-grub/cipher/ri=
jndael.c\" -I. -I../../../grub-core -I.. -I../../.. -I../../../include -I..=
/include   -I../../../grub-core/lib/libgcrypt_wrap   -Os -Wall -W -Wshadow =
-Wold-style-declaration -Wold-style-definition -Wpointer-arith -Wundef -Wex=
tra -Waddress -Warray-bounds -Wattributes -Wbuiltin-macro-redefined -Wcast-=
align -Wchar-subscripts -Wclobbered -Wcomment -Wcoverage-mismatch -Wdepreca=
ted -Wdeprecated-declarations -Wdisabled-optimization -Wdiv-by-zero -Wempty=
-body -Wendif-labels -Wfloat-equal -Wformat-contains-nul -Wformat-extra-arg=
s -Wformat-security -Wformat-y2k -Wignored-qualifiers -Wimplicit -Wimplicit=
-function-declaration -Wimplicit-int -Winit-self -Wint-to-pointer-cast -Win=
valid-pch -Wunsafe-loop-optimizations -Wlogical-op -Wmain -Wmissing-braces =
-Wmissing-field-initializers -Wmissing-format-attribute -Wmissing-noreturn =
-Wmudflap -Wmultichar -Wnonnull -Woverflow -Wpacked-bitfield-compat -Wparen=
theses -Wpointer-arith -Wpointer-to-int-cast -Wreturn-type -Wsequence-point=
 -Wshadow -Wsign-compare -Wstack-protector -Wstrict-aliasing -Wswitch -Wsyn=
c-nand -Wtrigraphs  -Wtype-limits -Wundef -Wuninitialized -Wunknown-pragmas=
 -Wunreachable-code -Wunused -Wunused-function -Wunused-label -Wunused-para=
meter -Wunused-result -Wunused-value  -Wunused-variable -Wvariadic-macros -=
Wvolatile-register-var -Wwrite-strings -Wmissing-declarations -Wmissing-par=
ameter-type  -Wmissing-prototypes -Wnested-externs -Wstrict-prototypes -Wpo=
inter-sign -g -Wredundant-decls -Wmissing-prototypes -fno-dwarf2-cfi-asm -f=
no-asynchronous-unwind-tables -m32 -fno-stack-protector -Wno-trampolines -D=
USE_ASCII_FAILBACK=3D1 -DHAVE_UNIFONT_WIDTHSPEC=3D1         -ffreestanding =
-Wno-error -Wno-missing-field-initializers -Wno-cast-align -Wno-strict-alia=
sing   -c -o lib/libgcrypt-grub/cipher/gcry_rijndael_module-rijndael.o `tes=
t -f 'lib/libgcrypt-grub/cipher/rijndael.c' || echo '../../../grub-core/'`l=
ib/libgcrypt-grub/cipher/rijndael.c
=2E./../../grub-core/lib/libgcrypt-grub/cipher/rijndael.c: In function 'do_=
setkey':
=2E./../../grub-core/lib/libgcrypt-grub/cipher/rijndael.c:173:21: warning: =
comparison between signed and unsigned integer expressions [-Wsign-compare]
gcc-4.6 -DHAVE_CONFIG_H -I. -I../../../grub-core -I..  -Wall -W -I../../../=
include -I../include  -DGRUB_MACHINE_IEEE1275=3D1 -DGRUB_MACHINE=3DPOWERPC_=
IEEE1275 -DGRUB_TARGET_CPU_POWERPC=3D1 -m32 -nostdinc -isystem /usr/lib/gcc=
/powerpc-linux-gnu/4.6/include -DGRUB_FILE=3D\"kern/corecmd.c\" -I. -I../..=
/../grub-core -I.. -I../../.. -I../../../include -I../include     -Os -Wall=
 -W -Wshadow -Wold-style-declaration -Wold-style-definition -Wpointer-arith=
 -Wundef -Wextra -Waddress -Warray-bounds -Wattributes -Wbuiltin-macro-rede=
fined -Wcast-align -Wchar-subscripts -Wclobbered -Wcomment -Wcoverage-misma=
tch -Wdeprecated -Wdeprecated-declarations -Wdisabled-optimization -Wdiv-by=
-zero -Wempty-body -Wendif-labels -Wfloat-equal -Wformat-contains-nul -Wfor=
mat-extra-args -Wformat-security -Wformat-y2k -Wignored-qualifiers -Wimplic=
it -Wimplicit-function-declaration -Wimplicit-int -Winit-self -Wint-to-poin=
ter-cast -Winvalid-pch -Wunsafe-loop-optimizations -Wlogical-op -Wmain -Wmi=
ssing-braces -Wmissing-field-initializers -Wmissing-format-attribute -Wmiss=
ing-noreturn -Wmudflap -Wmultichar -Wnonnull -Woverflow -Wpacked-bitfield-c=
ompat -Wparentheses -Wpointer-arith -Wpointer-to-int-cast -Wreturn-type -Ws=
equence-point -Wshadow -Wsign-compare -Wstack-protector -Wstrict-aliasing -=
Wswitch -Wsync-nand -Wtrigraphs  -Wtype-limits -Wundef -Wuninitialized -Wun=
known-pragmas -Wunreachable-code -Wunused -Wunused-function -Wunused-label =
-Wunused-parameter -Wunused-result -Wunused-value  -Wunused-variable -Wvari=
adic-macros -Wvolatile-register-var -Wwrite-strings -Wmissing-declarations =
-Wmissing-parameter-type  -Wmissing-prototypes -Wnested-externs -Wstrict-pr=
ototypes -Wpointer-sign -g -Wredundant-decls -Wmissing-prototypes -fno-dwar=
f2-cfi-asm -fno-asynchronous-unwind-tables -m32 -fno-stack-protector -Wno-t=
rampolines -DUSE_ASCII_FAILBACK=3D1 -DHAVE_UNIFONT_WIDTHSPEC=3D1         -f=
freestanding   -c -o kern/kernel_exec-corecmd.o `test -f 'kern/corecmd.c' |=
| echo '../../../grub-core/'`kern/corecmd.c
=2E./../../grub-core/kern/corecmd.c: In function 'grub_core_cmd_ls':
=2E./../../grub-core/kern/corecmd.c:171:10: warning: 'dev' may be used unin=
itialized in this function [-Wuninitialized]

--wRRV7LY7NUeQGEoC--

