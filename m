Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Rvv0S-00046s-Fq
	for mharc-grub-devel@gnu.org; Fri, 10 Feb 2012 13:15:36 -0500
Received: from eggs.gnu.org ([140.186.70.92]:35153)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Rvv0M-00046K-Jz
	for grub-devel@gnu.org; Fri, 10 Feb 2012 13:15:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Rvv0G-0008Sk-6W
	for grub-devel@gnu.org; Fri, 10 Feb 2012 13:15:30 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:59071)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Rvv0G-0008Sf-1Q
	for grub-devel@gnu.org; Fri, 10 Feb 2012 13:15:24 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 3497E555D; Fri, 10 Feb 2012 13:15:23 -0500 (EST)
Date: Fri, 10 Feb 2012 13:15:23 -0500
To: Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>
Subject: Re: Various build failures in current bzr tree
Message-ID: <20120210181523.GC27742@caffeine.csclub.uwaterloo.ca>
References: <20120209190204.GW27742@caffeine.csclub.uwaterloo.ca>
	<4F344FEE.3060809@gmail.com>
	<20120210154531.GA27742@caffeine.csclub.uwaterloo.ca>
	<4F353FA2.7070504@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <4F353FA2.7070504@gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.17
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Lennart Sorensen <lsorense@csclub.uwaterloo.ca>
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
X-List-Received-Date: Fri, 10 Feb 2012 18:15:35 -0000

On Fri, Feb 10, 2012 at 05:02:42PM +0100, Vladimir '=CF=86-coder/phcoder' S=
erbinenko wrote:
> Yes, those are annoying but important since otherwise GCC might
> misoptimise the code.

I will grab the latest code again and run the compiler and get the
exact message.

> >Funny, the changelog says it was removed from powerpc about 3 weeks ago
> >by you:
> >
> >2012-01-18  Vladimir Serbinenko<phcoder@gmail.com>
> >
> >         * grub-core/kern/powerpc/dl.c (grub_arch_dl_get_tramp_got_size)=
: Remove
> >         set but not used variable.
> Read again: I've just removed an unused variable.

Hmm I misread it.  You didn't remove grub_arch_dl_get_tramp_got_size,
just something in it.  I wonder why the linker can find
grub_arch_dl_get_tramp_got_size then.

> >Actually removing powerpc from here builds successfully and grub
> >is booting the machine, so it seems to work without it.
> It results in memory corruption.

Where should grub_arch_dl_get_tramp_got_size come from?  The linker
whines about it.

So here are errors and warnings I am seeing with a current checkout:

gcc-4.4 -DHAVE_CONFIG_H -I. -I../..  -Wall -W -I./include -DGRUB_UTIL=3D1 -=
DGRUB_LIBDIR=3D\"/usr/lib/grub\" -DLOCALEDIR=3D\"/usr/share/locale\"  -DGRU=
B_MACHINE_EMU=3D1 -DGRUB_MACHINE=3DPOWERPC_EMU -DGRUB_TARGET_CPU_POWERPC=3D=
1 -DGRUB_FILE=3D\"util/getroot.c\" -I. -I../.. -I. -I../.. -I../../include =
-I./include  -I./grub-core/gnulib -I../../grub-core/gnulib                -=
g -Wall -O2 -Wall -W -Wshadow -Wold-style-declaration -Wold-style-definitio=
n -Wpointer-arith -Wmissing-prototypes -Wundef -Wextra -Waddress -Warray-bo=
unds -Wattributes -Wbuiltin-macro-redefined -Wcast-align -Wchar-subscripts =
-Wclobbered -Wcomment -Wcoverage-mismatch -Wdeprecated -Wdeprecated-declara=
tions -Wdisabled-optimization -Wdiv-by-zero -Wempty-body -Wendif-labels -Wf=
loat-equal -Wformat-contains-nul -Wformat-extra-args -Wformat-security -Wfo=
rmat-y2k -Wignored-qualifiers -Wimplicit -Wimplicit-function-declaration -W=
implicit-int -Winit-self -Winline -Wint-to-pointer-cast -Winvalid-pch -Wuns=
afe-loop-optimizations -Wlogical-op -Wmain -Wmissing-braces -Wmissing-field=
-initializers -Wmissing-format-attribute -Wmissing-noreturn -Wmudflap -Wmul=
tichar -Wnonnull -Woverflow -Wpacked-bitfield-compat -Wparentheses -Wpointe=
r-arith -Wpointer-to-int-cast -Wreturn-type -Wsequence-point -Wshadow -Wsig=
n-compare -Wstack-protector -Wstrict-aliasing -Wstrict-overflow -Wswitch -W=
sync-nand -Wtrigraphs  -Wtype-limits -Wundef -Wuninitialized -Wunknown-prag=
mas -Wunreachable-code -Wunused -Wunused-function -Wunused-label -Wunused-p=
arameter -Wunused-result -Wunused-value  -Wunused-variable -Wvariadic-macro=
s -Wvolatile-register-var -Wwrite-strings -Wmissing-declarations -Wmissing-=
parameter-type  -Wmissing-prototypes -Wnested-externs -Wstrict-prototypes -=
Wpointer-sign -Werror  -Wno-undef -Wno-sign-compare -Wno-unused -Wno-unused=
-parameter -Wno-redundant-decls -Wno-unreachable-code -Wno-conversion -Wno-=
old-style-definition                -c -o util/libgrubkern_a-getroot.o `tes=
t -f 'util/getroot.c' || echo '../../'`util/getroot.c
cc1: warnings being treated as errors
=2E./../util/getroot.c: In function 'find_partition':
=2E./../util/getroot.c:1995: error: format '%lu' expects type 'long unsigne=
d int', but argument 3 has type 'grub_disk_addr_t'
=2E./../util/getroot.c: In function 'grub_util_biosdisk_get_grub_dev':
=2E./../util/getroot.c:2025: error: format '%lu' expects type 'long unsigne=
d int', but argument 3 has type 'grub_disk_addr_t'

Then after changing %lu to %llu I get:

gcc-4.4 -DHAVE_CONFIG_H -I. -I../..  -Wall -W -I./include -DGRUB_UTIL=3D1 -=
DGRUB_LIBDIR=3D\"/usr/lib/grub\" -DLOCALEDIR=3D\"/usr/share/locale\"  -DGRU=
B_MACHINE_EMU=3D1 -DGRUB_MACHINE=3DPOWERPC_EMU -DGRUB_TARGET_CPU_POWERPC=3D=
1 -DGRUB_FILE=3D\"util/getroot.c\" -I. -I../.. -I. -I../.. -I../../include =
-I./include  -I./grub-core/gnulib -I../../grub-core/gnulib                -=
g -Wall -O2 -Wall -W -Wshadow -Wold-style-declaration -Wold-style-definitio=
n -Wpointer-arith -Wmissing-prototypes -Wundef -Wextra -Waddress -Warray-bo=
unds -Wattributes -Wbuiltin-macro-redefined -Wcast-align -Wchar-subscripts =
-Wclobbered -Wcomment -Wcoverage-mismatch -Wdeprecated -Wdeprecated-declara=
tions -Wdisabled-optimization -Wdiv-by-zero -Wempty-body -Wendif-labels -Wf=
loat-equal -Wformat-contains-nul -Wformat-extra-args -Wformat-security -Wfo=
rmat-y2k -Wignored-qualifiers -Wimplicit -Wimplicit-function-declaration -W=
implicit-int -Winit-self -Winline -Wint-to-pointer-cast -Winvalid-pch -Wuns=
afe-loop-optimizations -Wlogical-op -Wmain -Wmissing-braces -Wmissing-field=
-initializers -Wmissing-format-attribute -Wmissing-noreturn -Wmudflap -Wmul=
tichar -Wnonnull -Woverflow -Wpacked-bitfield-compat -Wparentheses -Wpointe=
r-arith -Wpointer-to-int-cast -Wreturn-type -Wsequence-point -Wshadow -Wsig=
n-compare -Wstack-protector -Wstrict-aliasing -Wstrict-overflow -Wswitch -W=
sync-nand -Wtrigraphs  -Wtype-limits -Wundef -Wuninitialized -Wunknown-prag=
mas -Wunreachable-code -Wunused -Wunused-function -Wunused-label -Wunused-p=
arameter -Wunused-result -Wunused-value  -Wunused-variable -Wvariadic-macro=
s -Wvolatile-register-var -Wwrite-strings -Wmissing-declarations -Wmissing-=
parameter-type  -Wmissing-prototypes -Wnested-externs -Wstrict-prototypes -=
Wpointer-sign -Werror  -Wno-undef -Wno-sign-compare -Wno-unused -Wno-unused=
-parameter -Wno-redundant-decls -Wno-unreachable-code -Wno-conversion -Wno-=
old-style-definition                -c -o util/libgrubkern_a-getroot.o `tes=
t -f 'util/getroot.c' || echo '../../'`util/getroot.c
cc1: warnings being treated as errors
=2E./../util/getroot.c: In function 'grub_find_root_devices_from_mountinfo':
=2E./../util/getroot.c:448: error: assuming signed overflow does not occur =
when simplifying conditional to constant
=2E./../util/getroot.c:448: error: assuming signed overflow does not occur =
when simplifying conditional to constant

I am not even sure what that one means.  It's a new one to me.

--=20
Len Sorensen

