Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RvvjT-0001VN-04
	for mharc-grub-devel@gnu.org; Fri, 10 Feb 2012 14:02:07 -0500
Received: from eggs.gnu.org ([140.186.70.92]:35123)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RvvjP-0001UK-GC
	for grub-devel@gnu.org; Fri, 10 Feb 2012 14:02:05 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RvvjJ-0002Bb-Go
	for grub-devel@gnu.org; Fri, 10 Feb 2012 14:02:03 -0500
Received: from physclub.uwaterloo.ca ([129.97.134.17]:55904
	helo=caffeine.csclub.uwaterloo.ca)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1RvvjJ-0002BU-DF
	for grub-devel@gnu.org; Fri, 10 Feb 2012 14:01:57 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 3957D10C22; Fri, 10 Feb 2012 14:01:56 -0500 (EST)
Date: Fri, 10 Feb 2012 14:01:56 -0500
To: Lennart Sorensen <lsorense@csclub.uwaterloo.ca>
Subject: Re: Various build failures in current bzr tree
Message-ID: <20120210190156.GF27742@caffeine.csclub.uwaterloo.ca>
References: <20120209190204.GW27742@caffeine.csclub.uwaterloo.ca>
	<4F344FEE.3060809@gmail.com>
	<20120210154531.GA27742@caffeine.csclub.uwaterloo.ca>
	<4F353FA2.7070504@gmail.com>
	<20120210181523.GC27742@caffeine.csclub.uwaterloo.ca>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20120210181523.GC27742@caffeine.csclub.uwaterloo.ca>
User-Agent: Mutt/1.5.20 (2009-06-14)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.17
Cc: Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>, The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Fri, 10 Feb 2012 19:02:05 -0000

On Fri, Feb 10, 2012 at 01:15:23PM -0500, Lennart Sorensen wrote:
> On Fri, Feb 10, 2012 at 05:02:42PM +0100, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> > Yes, those are annoying but important since otherwise GCC might
> > misoptimise the code.
>=20
> I will grab the latest code again and run the compiler and get the
> exact message.
>=20
> > >Funny, the changelog says it was removed from powerpc about 3 weeks ago
> > >by you:
> > >
> > >2012-01-18  Vladimir Serbinenko<phcoder@gmail.com>
> > >
> > >         * grub-core/kern/powerpc/dl.c (grub_arch_dl_get_tramp_got_siz=
e): Remove
> > >         set but not used variable.
> > Read again: I've just removed an unused variable.
>=20
> Hmm I misread it.  You didn't remove grub_arch_dl_get_tramp_got_size,
> just something in it.  I wonder why the linker can find
> grub_arch_dl_get_tramp_got_size then.
>=20
> > >Actually removing powerpc from here builds successfully and grub
> > >is booting the machine, so it seems to work without it.
> > It results in memory corruption.
>=20
> Where should grub_arch_dl_get_tramp_got_size come from?  The linker
> whines about it.
>=20
> So here are errors and warnings I am seeing with a current checkout:
>=20
> gcc-4.4 -DHAVE_CONFIG_H -I. -I../..  -Wall -W -I./include -DGRUB_UTIL=3D1=
 -DGRUB_LIBDIR=3D\"/usr/lib/grub\" -DLOCALEDIR=3D\"/usr/share/locale\"  -DG=
RUB_MACHINE_EMU=3D1 -DGRUB_MACHINE=3DPOWERPC_EMU -DGRUB_TARGET_CPU_POWERPC=
=3D1 -DGRUB_FILE=3D\"util/getroot.c\" -I. -I../.. -I. -I../.. -I../../inclu=
de -I./include  -I./grub-core/gnulib -I../../grub-core/gnulib              =
  -g -Wall -O2 -Wall -W -Wshadow -Wold-style-declaration -Wold-style-defini=
tion -Wpointer-arith -Wmissing-prototypes -Wundef -Wextra -Waddress -Warray=
-bounds -Wattributes -Wbuiltin-macro-redefined -Wcast-align -Wchar-subscrip=
ts -Wclobbered -Wcomment -Wcoverage-mismatch -Wdeprecated -Wdeprecated-decl=
arations -Wdisabled-optimization -Wdiv-by-zero -Wempty-body -Wendif-labels =
-Wfloat-equal -Wformat-contains-nul -Wformat-extra-args -Wformat-security -=
Wformat-y2k -Wignored-qualifiers -Wimplicit -Wimplicit-function-declaration=
 -Wimplicit-int -Winit-self -Winline -Wint-to-pointer-cast -Winvalid-pch -W=
unsafe-loop-optimizations -Wlogical-op -Wmain -Wmissing-braces -W
> missing-field-initializers -Wmissing-format-attribute -Wmissing-noreturn =
-Wmudflap -Wmultichar -Wnonnull -Woverflow -Wpacked-bitfield-compat -Wparen=
theses -Wpointer-arith -Wpointer-to-int-cast -Wreturn-type -Wsequence-point=
 -Wshadow -Wsign-compare -Wstack-protector -Wstrict-aliasing -Wstrict-overf=
low -Wswitch -Wsync-nand -Wtrigraphs  -Wtype-limits -Wundef -Wuninitialized=
 -Wunknown-pragmas -Wunreachable-code -Wunused -Wunused-function -Wunused-l=
abel -Wunused-parameter -Wunused-result -Wunused-value  -Wunused-variable -=
Wvariadic-macros -Wvolatile-register-var -Wwrite-strings -Wmissing-declarat=
ions -Wmissing-parameter-type  -Wmissing-prototypes -Wnested-externs -Wstri=
ct-prototypes -Wpointer-sign -Werror  -Wno-undef -Wno-sign-compare -Wno-unu=
sed -Wno-unused-parameter -Wno-redundant-decls -Wno-unreachable-code -Wno-c=
onversion -Wno-old-style-definition                -c -o util/libgrubkern_a=
-getroot.o `test -f 'util/getroot.c' || echo '../../'`util/getroot.c
> cc1: warnings being treated as errors
> ../../util/getroot.c: In function 'find_partition':
> ../../util/getroot.c:1995: error: format '%lu' expects type 'long unsigne=
d int', but argument 3 has type 'grub_disk_addr_t'
> ../../util/getroot.c: In function 'grub_util_biosdisk_get_grub_dev':
> ../../util/getroot.c:2025: error: format '%lu' expects type 'long unsigne=
d int', but argument 3 has type 'grub_disk_addr_t'
>=20
> Then after changing %lu to %llu I get:
>=20
> gcc-4.4 -DHAVE_CONFIG_H -I. -I../..  -Wall -W -I./include -DGRUB_UTIL=3D1=
 -DGRUB_LIBDIR=3D\"/usr/lib/grub\" -DLOCALEDIR=3D\"/usr/share/locale\"  -DG=
RUB_MACHINE_EMU=3D1 -DGRUB_MACHINE=3DPOWERPC_EMU -DGRUB_TARGET_CPU_POWERPC=
=3D1 -DGRUB_FILE=3D\"util/getroot.c\" -I. -I../.. -I. -I../.. -I../../inclu=
de -I./include  -I./grub-core/gnulib -I../../grub-core/gnulib              =
  -g -Wall -O2 -Wall -W -Wshadow -Wold-style-declaration -Wold-style-defini=
tion -Wpointer-arith -Wmissing-prototypes -Wundef -Wextra -Waddress -Warray=
-bounds -Wattributes -Wbuiltin-macro-redefined -Wcast-align -Wchar-subscrip=
ts -Wclobbered -Wcomment -Wcoverage-mismatch -Wdeprecated -Wdeprecated-decl=
arations -Wdisabled-optimization -Wdiv-by-zero -Wempty-body -Wendif-labels =
-Wfloat-equal -Wformat-contains-nul -Wformat-extra-args -Wformat-security -=
Wformat-y2k -Wignored-qualifiers -Wimplicit -Wimplicit-function-declaration=
 -Wimplicit-int -Winit-self -Winline -Wint-to-pointer-cast -Winvalid-pch -W=
unsafe-loop-optimizations -Wlogical-op -Wmain -Wmissing-braces -W
> missing-field-initializers -Wmissing-format-attribute -Wmissing-noreturn =
-Wmudflap -Wmultichar -Wnonnull -Woverflow -Wpacked-bitfield-compat -Wparen=
theses -Wpointer-arith -Wpointer-to-int-cast -Wreturn-type -Wsequence-point=
 -Wshadow -Wsign-compare -Wstack-protector -Wstrict-aliasing -Wstrict-overf=
low -Wswitch -Wsync-nand -Wtrigraphs  -Wtype-limits -Wundef -Wuninitialized=
 -Wunknown-pragmas -Wunreachable-code -Wunused -Wunused-function -Wunused-l=
abel -Wunused-parameter -Wunused-result -Wunused-value  -Wunused-variable -=
Wvariadic-macros -Wvolatile-register-var -Wwrite-strings -Wmissing-declarat=
ions -Wmissing-parameter-type  -Wmissing-prototypes -Wnested-externs -Wstri=
ct-prototypes -Wpointer-sign -Werror  -Wno-undef -Wno-sign-compare -Wno-unu=
sed -Wno-unused-parameter -Wno-redundant-decls -Wno-unreachable-code -Wno-c=
onversion -Wno-old-style-definition                -c -o util/libgrubkern_a=
-getroot.o `test -f 'util/getroot.c' || echo '../../'`util/getroot.c
> cc1: warnings being treated as errors
> ../../util/getroot.c: In function 'grub_find_root_devices_from_mountinfo':
> ../../util/getroot.c:448: error: assuming signed overflow does not occur =
when simplifying conditional to constant
> ../../util/getroot.c:448: error: assuming signed overflow does not occur =
when simplifying conditional to constant
>=20
> I am not even sure what that one means.  It's a new one to me.

I ignored that one thing and then got to:

gcc-4.4 -DHAVE_CONFIG_H -I. -I../..  -Wall -W -I./include -DGRUB_UTIL=3D1 -=
DGRUB_LIBDIR=3D\"/usr/lib/grub\" -DLOCALEDIR=3D\"/usr/share/locale\"  -DGRU=
B_MACHINE_EMU=3D1 -DGRUB_MACHINE=3DPOWERPC_EMU -DGRUB_TARGET_CPU_POWERPC=3D=
1 -DGRUB_FILE=3D\"grub-core/kern/emu/hostdisk.c\" -I. -I../.. -I. -I../.. -=
I../../include -I./include  -I./grub-core/gnulib -I../../grub-core/gnulib  =
              -g -Wall -O2 -Wall -W -Wshadow -Wold-style-declaration -Wold-=
style-definition -Wpointer-arith -Wmissing-prototypes -Wundef -Wextra -Wadd=
ress -Warray-bounds -Wattributes -Wbuiltin-macro-redefined -Wcast-align -Wc=
har-subscripts -Wclobbered -Wcomment -Wcoverage-mismatch -Wdeprecated -Wdep=
recated-declarations -Wdisabled-optimization -Wdiv-by-zero -Wempty-body -We=
ndif-labels -Wfloat-equal -Wformat-contains-nul -Wformat-extra-args -Wforma=
t-security -Wformat-y2k -Wignored-qualifiers -Wimplicit -Wimplicit-function=
-declaration -Wimplicit-int -Winit-self -Winline -Wint-to-pointer-cast -Win=
valid-pch -Wunsafe-loop-optimizations -Wlogical-op -Wmain -Wmissing-braces =
-Wmissing-field-initializers -Wmissing-format-attribute -Wmissing-noreturn =
-Wmudflap -Wmultichar -Wnonnull -Woverflow -Wpacked-bitfield-compat -Wparen=
theses -Wpointer-arith -Wpointer-to-int-cast -Wreturn-type -Wsequence-point=
 -Wshadow -Wsign-compare -Wstack-protector -Wstrict-aliasing -Wstrict-overf=
low -Wswitch -Wsync-nand -Wtrigraphs  -Wtype-limits -Wundef -Wuninitialized=
 -Wunknown-pragmas -Wunreachable-code -Wunused -Wunused-function -Wunused-l=
abel -Wunused-parameter -Wunused-result -Wunused-value  -Wunused-variable -=
Wvariadic-macros -Wvolatile-register-var -Wwrite-strings -Wmissing-declarat=
ions -Wmissing-parameter-type  -Wmissing-prototypes -Wnested-externs -Wstri=
ct-prototypes -Wpointer-sign -Werror  -Wno-undef -Wno-sign-compare -Wno-unu=
sed -Wno-unused-parameter -Wno-redundant-decls -Wno-unreachable-code -Wno-c=
onversion -Wno-old-style-definition                -c -o grub-core/kern/emu=
/libgrubkern_a-hostdisk.o `test -f 'grub-core/kern/emu/hostdisk.c' || echo =
'../../'`grub-core/kern/emu/hostdisk.c
cc1: warnings being treated as errors
=2E./../grub-core/kern/emu/hostdisk.c: In function 'open_device':
=2E./../include/grub/list.h:41: error: dereferencing pointer 'linux_partiti=
on_cache_list.66' does break strict-aliasing rules
=2E./../grub-core/kern/emu/hostdisk.c:717: note: initialized from here

And also:

gcc-4.4 -DHAVE_CONFIG_H -I. -I../..  -Wall -W -I./include -DGRUB_UTIL=3D1 -=
DGRUB_LIBDIR=3D\"/usr/lib/grub\" -DLOCALEDIR=3D\"/usr/share/locale\"  -DGRU=
B_MACHINE_EMU=3D1 -DGRUB_MACHINE=3DPOWERPC_EMU -DGRUB_TARGET_CPU_POWERPC=3D=
1 -DGRUB_FILE=3D\"grub-core/disk/luks.c\" -I. -I../.. -I. -I../.. -I../../i=
nclude -I./include  -I./grub-core/gnulib -I../../grub-core/gnulib          =
      -g -Wall -O2 -Wall -W -Wshadow -Wold-style-declaration -Wold-style-de=
finition -Wpointer-arith -Wmissing-prototypes -Wundef -Wextra -Waddress -Wa=
rray-bounds -Wattributes -Wbuiltin-macro-redefined -Wcast-align -Wchar-subs=
cripts -Wclobbered -Wcomment -Wcoverage-mismatch -Wdeprecated -Wdeprecated-=
declarations -Wdisabled-optimization -Wdiv-by-zero -Wempty-body -Wendif-lab=
els -Wfloat-equal -Wformat-contains-nul -Wformat-extra-args -Wformat-securi=
ty -Wformat-y2k -Wignored-qualifiers -Wimplicit -Wimplicit-function-declara=
tion -Wimplicit-int -Winit-self -Winline -Wint-to-pointer-cast -Winvalid-pc=
h -Wunsafe-loop-optimizations -Wlogical-op -Wmain -Wmissing-braces -Wmissin=
g-field-initializers -Wmissing-format-attribute -Wmissing-noreturn -Wmudfla=
p -Wmultichar -Wnonnull -Woverflow -Wpacked-bitfield-compat -Wparentheses -=
Wpointer-arith -Wpointer-to-int-cast -Wreturn-type -Wsequence-point -Wshado=
w -Wsign-compare -Wstack-protector -Wstrict-aliasing -Wstrict-overflow -Wsw=
itch -Wsync-nand -Wtrigraphs  -Wtype-limits -Wundef -Wuninitialized -Wunkno=
wn-pragmas -Wunreachable-code -Wunused -Wunused-function -Wunused-label -Wu=
nused-parameter -Wunused-result -Wunused-value  -Wunused-variable -Wvariadi=
c-macros -Wvolatile-register-var -Wwrite-strings -Wmissing-declarations -Wm=
issing-parameter-type  -Wmissing-prototypes -Wnested-externs -Wstrict-proto=
types -Wpointer-sign -Werror  -Wno-undef -Wno-sign-compare -Wno-unused -Wno=
-unused-parameter -Wno-redundant-decls -Wno-unreachable-code -Wno-conversio=
n -Wno-old-style-definition                -c -o grub-core/disk/libgrubkern=
_a-luks.o `test -f 'grub-core/disk/luks.c' || echo '../../'`grub-core/disk/=
luks.c
cc1: warnings being treated as errors
=2E./../grub-core/disk/luks.c: In function 'configure_ciphers':
=2E./../grub-core/disk/luks.c:107: error: assuming pointer wraparound does =
not occur when comparing P +- C1 with P +- C2
=2E./../grub-core/disk/luks.c: In function 'grub_luks_init':
=2E./../include/grub/list.h:40: error: dereferencing pointer 'cr.27' does b=
reak strict-aliasing rules
=2E./../include/grub/list.h:37: error: dereferencing pointer 'cr.27' does b=
reak strict-aliasing rules
=2E./../include/grub/cryptodisk.h:114: note: initialized from here
=2E./../include/grub/list.h:41: error: dereferencing pointer 'grub_cryptodi=
sk_list.26' does break strict-aliasing rules
=2E./../include/grub/cryptodisk.h:114: note: initialized from here
=2E./../grub-core/disk/luks.c: In function 'grub_mod_init':
=2E./../include/grub/list.h:40: error: dereferencing pointer 'cr.27' does b=
reak strict-aliasing rules
=2E./../include/grub/list.h:37: error: dereferencing pointer 'cr.27' does b=
reak strict-aliasing rules
=2E./../include/grub/cryptodisk.h:114: note: initialized from here
=2E./../include/grub/list.h:41: error: dereferencing pointer 'grub_cryptodi=
sk_list.26' does break strict-aliasing rules
=2E./../include/grub/cryptodisk.h:114: note: initialized from here
=2E./../grub-core/disk/luks.c: In function 'grub_luks_fini':
=2E./../include/grub/list.h:52: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
=2E./../include/grub/list.h:51: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
=2E./../include/grub/list.h:50: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
=2E./../include/grub/list.h:50: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
=2E./../include/grub/list.h:49: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
=2E./../include/grub/list.h:48: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
=2E./../include/grub/list.h:48: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
=2E./../include/grub/list.h:47: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
=2E./../include/grub/cryptodisk.h:121: note: initialized from here
=2E./../grub-core/disk/luks.c: In function 'grub_mod_fini':
=2E./../include/grub/list.h:52: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
=2E./../include/grub/list.h:51: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
=2E./../include/grub/list.h:50: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
=2E./../include/grub/list.h:50: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
=2E./../include/grub/list.h:49: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
=2E./../include/grub/list.h:48: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
=2E./../include/grub/list.h:48: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
=2E./../include/grub/list.h:47: error: dereferencing pointer 'cr.28' does b=
reak strict-aliasing rules
=2E./../include/grub/cryptodisk.h:121: note: initialized from here
=2E./../grub-core/disk/luks.c: In function 'configure_ciphers':
=2E./../grub-core/disk/luks.c:107: error: assuming pointer wraparound does =
not occur when comparing P +- C1 with P +- C2
=2E./../grub-core/disk/luks.c:68: error: assuming pointer wraparound does n=
ot occur when comparing P +- C1 with P +- C2
=2E./../grub-core/disk/luks.c:107: error: assuming pointer wraparound does =
not occur when comparing P +- C1 with P +- C2

--=20
Len Sorensen

