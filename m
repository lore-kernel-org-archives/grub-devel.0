Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NN8Cs-0007XD-8h
	for mharc-grub-devel@gnu.org; Tue, 22 Dec 2009 12:07:34 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NN8Cq-0007UF-92
	for grub-devel@gnu.org; Tue, 22 Dec 2009 12:07:32 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NN8Cl-0007PY-Ra
	for grub-devel@gnu.org; Tue, 22 Dec 2009 12:07:31 -0500
Received: from [199.232.76.173] (port=50505 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NN8Cl-0007P1-AH
	for grub-devel@gnu.org; Tue, 22 Dec 2009 12:07:27 -0500
Received: from iona.labri.fr ([147.210.8.143]:55724)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <gregoire.sutre@labri.fr>) id 1NN8Cj-0006bR-QY
	for grub-devel@gnu.org; Tue, 22 Dec 2009 12:07:26 -0500
Received: from localhost (localhost.localdomain [127.0.0.1])
	by iona.labri.fr (Postfix) with ESMTP id 0A15436B83;
	Tue, 22 Dec 2009 18:07:24 +0100 (CET)
X-Virus-Scanned: amavisd-new at labri.fr
Received: from iona.labri.fr ([127.0.0.1])
	by localhost (iona.labri.fr [127.0.0.1]) (amavisd-new, port 10027)
	with LMTP id maedNrbme1Za; Tue, 22 Dec 2009 18:07:23 +0100 (CET)
Received: from [192.168.1.111] (c2433-1-88-160-112-182.fbx.proxad.net
	[88.160.112.182])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(Client did not present a certificate)
	by iona.labri.fr (Postfix) with ESMTP id 3843436B74;
	Tue, 22 Dec 2009 18:07:23 +0100 (CET)
Message-ID: <4B30FCCA.1000304@labri.fr>
Date: Tue, 22 Dec 2009 18:07:22 +0100
From: =?ISO-8859-1?Q?Gr=E9goire_Sutre?= <gregoire.sutre@labri.fr>
Organization: CNRS / LaBRI
User-Agent: Thunderbird 2.0.0.23 (X11/20091027)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <d019d53c0912220809o18495db4paef3c035f334503f@mail.gmail.com>
	<d019d53c0912220828o7c61fd1boe67982efb494837c@mail.gmail.com>
In-Reply-To: <d019d53c0912220828o7c61fd1boe67982efb494837c@mail.gmail.com>
Content-Type: multipart/mixed; boundary="------------000902030809080302090201"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: BVK Chaitanya <bvk.groups@gmail.com>
Subject: Re: Fix for grub_assert_fail undefined on NetBSD and other platforms
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 22 Dec 2009 17:07:32 -0000

This is a multi-part message in MIME format.
--------------000902030809080302090201
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: quoted-printable

Hi,

 > Unfortunately, I couldn't test this on NetBSD, where old technique was
 > reported failing as GCC optimizations didn't happen.  Can Gr=E9goire
 > Sutr or anybody else try this out on NetBSD and confirm?

Thanks for looking into this.

I tested the second version of the patch.  Linking now works without=20
errors but I get new warnings:

./include/grub/list.h:44: warning: 'error' attribute directive ignored

I attach the log of (./autogen.sh && ./configure && gmake grub-fstest=20
LDFLAGS=3D-lintl).  This is on NetBSD 5.0 with gcc 4.1.3 (the default).=20
If I use gcc 4.4 instead, then I do not get any warning.

Gr=E9goire

--------------000902030809080302090201
Content-Type: text/plain;
 name="build.log"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline;
 filename="build.log"

acinclude.m4:17: warning: underquoted definition of grub_PROG_TARGET_CC
acinclude.m4:17:   run info '(automake)Extending aclocal'
acinclude.m4:17:   or see http://sources.redhat.com/automake/automake.htm=
l#Extending-aclocal
configure.ac:42: warning: AC_ARG_PROGRAM was called before AC_CANONICAL_T=
ARGET
=2E./../lib/autoconf/general.m4:1819: AC_CANONICAL_TARGET is expanded fro=
m...
configure.ac:42: the top level
configure.ac:42: warning: AC_ARG_PROGRAM was called before AC_CANONICAL_T=
ARGET
=2E./../lib/autoconf/general.m4:1819: AC_CANONICAL_TARGET is expanded fro=
m...
configure.ac:42: the top level
configure.ac:42: warning: AC_ARG_PROGRAM was called before AC_CANONICAL_T=
ARGET
=2E./../lib/autoconf/general.m4:1819: AC_CANONICAL_TARGET is expanded fro=
m...
configure.ac:42: the top level
configure.ac:42: warning: AC_ARG_PROGRAM was called before AC_CANONICAL_T=
ARGET
=2E./../lib/autoconf/general.m4:1819: AC_CANONICAL_TARGET is expanded fro=
m...
configure.ac:42: the top level
configure.ac:41: installing `./config.guess'
configure.ac:176: required file `./config.rpath' not found
configure.ac:41: installing `./config.sub'
configure.ac:35: installing `./install-sh'
configure.ac:35: installing `./missing'
automake: no `Makefile.am' found for any configure output
WARNING: C file isn't a module: ac.c
WARNING: C file isn't a module: cipher.c
WARNING: C file isn't a module: dsa.c
WARNING: C file isn't a module: ecc.c
WARNING: C file isn't a module: elgamal.c
WARNING: C file isn't a module: hash-common.c
WARNING: C file isn't a module: hmac-tests.c
WARNING: C file isn't a module: md.c
WARNING: C file isn't a module: primegen.c
WARNING: C file isn't a module: pubkey.c
WARNING: C file isn't a module: rsa.c
checking for a BSD-compatible install... /usr/pkg/bin/ginstall -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /usr/pkg/bin/gmkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking build system type... i386-unknown-netbsdelf5.0.
checking host system type... i386-unknown-netbsdelf5.0.
checking target system type... i386-unknown-netbsdelf5.0.
checking for cmp... cmp
checking for bison... bison
checking for gawk... (cached) gawk
checking whether make sets $(MAKE)... (cached) yes
checking for ruby... /usr/pkg/bin/ruby
checking for makeinfo... /usr/bin/makeinfo
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables...=20
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether gcc accepts -g... yes
checking for gcc option to accept ISO C89... none needed
checking for style of include used by make... GNU
checking dependency style of gcc... none
checking how to run the C preprocessor... gcc -E
checking for grep that handles long lines and -e... /usr/pkg/bin/ggrep
checking for egrep... /usr/pkg/bin/ggrep -E
checking for ANSI C header files... yes
checking for sys/types.h... yes
checking for sys/stat.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for memory.h... yes
checking for strings.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for unistd.h... yes
checking minix/config.h usability... no
checking minix/config.h presence... no
checking for minix/config.h... no
checking whether it is safe to define __EXTENSIONS__... yes
checking whether NLS is requested... yes
checking for msgfmt... /usr/bin/msgfmt
checking for gmsgfmt... /usr/bin/msgfmt
checking for xgettext... /usr/bin/xgettext
checking for msgmerge... /usr/bin/msgmerge
checking whether we are using the GNU C Library 2 or newer... no
checking for ranlib... ranlib
checking for strerror in -lcposix... no
checking for an ANSI C-conforming const... yes
checking for signed... yes
checking for inline... inline
checking for off_t... yes
checking for size_t... yes
checking for long long... yes
checking for long double... yes
checking for wchar_t... yes
checking for wint_t... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for intmax_t... yes
checking whether printf() supports POSIX/XSI format strings... yes
checking for working alloca.h... no
checking for alloca... yes
checking for stdlib.h... (cached) yes
checking for unistd.h... (cached) yes
checking for sys/param.h... yes
checking for getpagesize... yes
checking for working mmap... yes
checking whether we are using the GNU C Library 2.1 or newer... no
checking whether integer division by zero raises SIGFPE... yes
checking for unsigned long long... yes
checking for inttypes.h... yes
checking whether the inttypes.h PRIxNN macros are broken... no
checking for stdint.h... (cached) yes
checking for SIZE_MAX... yes
checking for stdint.h... (cached) yes
checking for CFPreferencesCopyAppValue... no
checking for CFLocaleCopyCurrent... no
checking for ld used by GCC... /usr/bin/ld
checking if the linker (/usr/bin/ld) is GNU ld... yes
checking for shared library run path origin... /bin/ksh: ./config.rpath: =
No such file or directory
done
checking for ptrdiff_t... yes
checking argz.h usability... no
checking argz.h presence... no
checking for argz.h... no
checking limits.h usability... yes
checking limits.h presence... yes
checking for limits.h... yes
checking locale.h usability... yes
checking locale.h presence... yes
checking for locale.h... yes
checking nl_types.h usability... yes
checking nl_types.h presence... yes
checking for nl_types.h... yes
checking malloc.h usability... yes
checking malloc.h presence... yes
checking for malloc.h... yes
checking stddef.h usability... yes
checking stddef.h presence... yes
checking for stddef.h... yes
checking for stdlib.h... (cached) yes
checking for string.h... (cached) yes
checking for unistd.h... (cached) yes
checking for sys/param.h... (cached) yes
checking for asprintf... yes
checking for fwprintf... yes
checking for getcwd... yes
checking for getegid... yes
checking for geteuid... yes
checking for getgid... yes
checking for getuid... yes
checking for mempcpy... no
checking for munmap... yes
checking for putenv... yes
checking for setenv... yes
checking for setlocale... yes
checking for snprintf... yes
checking for stpcpy... no
checking for strcasecmp... yes
checking for strdup... yes
checking for strtoul... yes
checking for tsearch... yes
checking for wcslen... yes
checking for __argz_count... no
checking for __argz_stringify... no
checking for __argz_next... no
checking for __fsetlocking... no
checking whether _snprintf is declared... no
checking whether _snwprintf is declared... no
checking whether feof_unlocked is declared... no
checking whether fgets_unlocked is declared... no
checking whether getc_unlocked is declared... yes
checking for iconv... yes
checking for iconv declaration... install-shextern size_t iconv (iconv_t =
cd, const char * *inbuf, size_t *inbytesleft, char * *outbuf, size_t *out=
bytesleft);
checking for nl_langinfo and CODESET... yes
checking for LC_MESSAGES... yes
checking for bison... bison
checking version of bison... 2.4.1, ok
checking for CFPreferencesCopyAppValue... (cached) no
checking for CFLocaleCopyCurrent... (cached) no
checking whether NLS is requested... yes
checking whether included gettext is requested... no
checking for GNU gettext in libc... no
checking for GNU gettext in libintl... no
checking whether to use NLS... yes
checking where the gettext function comes from... included intl directory=

checking for special C compiler options needed for large files... no
checking for _FILE_OFFSET_BITS value needed for large files... no
checking whether byte ordering is bigendian... no
checking size of void *... 4
checking size of long... 4
checking whether our compiler is apple cc... no
checking for help2man... /usr/pkg/bin/help2man
checking for posix_memalign... yes
checking for memalign... no
checking for asprintf... (cached) yes
checking for vasprintf... yes
checking whether sys/types.h defines makedev... yes
checking for dirent.h that defines DIR... yes
checking for library containing opendir... none required
checking for memmove... yes
checking for sbrk... yes
checking for strdup... (cached) yes
checking for lstat... yes
checking for getuid... (cached) yes
checking for getgid... (cached) yes
checking sys/mkdev.h usability... no
checking sys/mkdev.h presence... no
checking for sys/mkdev.h... no
checking sys/sysmacros.h usability... no
checking sys/sysmacros.h presence... no
checking for sys/sysmacros.h... no
checking for malloc.h... (cached) yes
checking termios.h usability... yes
checking termios.h presence... yes
checking for termios.h... yes
checking for sys/types.h... (cached) yes
checking for unistd.h... (cached) yes
checking for string.h... (cached) yes
checking for strings.h... (cached) yes
checking for sys/stat.h... (cached) yes
checking sys/fcntl.h usability... yes
checking sys/fcntl.h presence... yes
checking for sys/fcntl.h... yes
checking for objcopy... objcopy
checking for strip... strip
checking for nm... nm
checking whether our target compiler is apple cc... no
checking for command to convert module to ELF format...=20
checking whether `gcc' generates calls to `__enable_execute_stack()'... y=
es
checking whether `gcc' has `-fPIE' as default... no
checking whether `gcc' accepts `-fstack-protector'... yes
checking whether `gcc' accepts `-mstack-arg-probe'... yes
checking for __bswapsi2... no
checking for __bswapdi2... no
checking for __ashldi3... yes
checking for __ashrdi3... yes
checking for __lshrdi3... yes
checking for __trampoline_setup... no
checking for __ucmpdi2... yes
checking whether target compiler is working... yes
checking whether objcopy works for absolute addresses... yes
checking whether linker accepts --build-id=3Dnone... no
checking if C symbols get an underscore after compilation... no
checking if __bss_start is defined by the compiler... yes
checking if edata is defined by the compiler... yes
checking if _edata is defined by the compiler... yes
checking if end is defined by the compiler... yes
checking if _end is defined by the compiler... yes
checking whether addr32 must be in the same line as the instruction... ye=
s
checking for .code16 addr32 assembler support... yes
checking whether an absolute indirect call/jump must not be prefixed with=
 an asterisk... no
checking whether options required for efiemu work... no
checking for freetype-config... freetype-config
checking whether ln can handle directories properly... yes
configure: creating ./config.status
config.status: creating Makefile
config.status: creating gensymlist.sh
config.status: creating genkernsyms.sh
config.status: creating stamp-h
config.status: creating config.h
config.status: linking include/grub/i386 to include/grub/cpu
config.status: linking include/grub/i386/pc to include/grub/machine
config.status: executing depfiles commands
config.status: executing default-1 commands
*******************************************************
GRUB2 will be compiled with following components:
Platform: i386-pc
With memory debugging: No
efiemu runtime: No (cannot compile with -m64 -mcmodel=3Dlarge -mno-red-zo=
ne -nostdlib)
grub-fstest: Yes
grub-mkfont: Yes
*******************************************************
gcc -Ignulib -I./gnulib -I. -I./include -I./gnulib -I./include -Wall -W -=
DGRUB_LIBDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLO=
CALEDIR=3D\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_=
fstest-gnulib_progname.o gnulib/progname.c
rm -f grub_fstest_init.lst; grep GRUB_MOD_INIT gnulib/progname.c util/gru=
b-fstest.c util/hostfs.c util/misc.c kern/file.c kern/device.c kern/disk.=
c kern/err.c kern/misc.c disk/host.c disk/loopback.c kern/list.c kern/com=
mand.c lib/arg.c commands/extcmd.c normal/datetime.c normal/misc.c lib/he=
xdump.c lib/crc.c commands/blocklist.c commands/ls.c fs/affs.c fs/cpio.c =
fs/fat.c fs/ext2.c fs/hfs.c fs/hfsplus.c fs/iso9660.c fs/udf.c fs/jfs.c f=
s/minix.c fs/ntfs.c fs/ntfscomp.c fs/reiserfs.c fs/sfs.c fs/ufs.c fs/ufs2=
=2Ec fs/xfs.c fs/afs.c fs/afs_be.c fs/befs.c fs/befs_be.c fs/tar.c kern/p=
artition.c partmap/msdos.c partmap/apple.c partmap/sun.c partmap/gpt.c ke=
rn/fs.c kern/env.c fs/fshelp.c disk/raid.c disk/raid5_recover.c disk/raid=
6_recover.c disk/mdraid_linux.c disk/dmraid_nvidia.c disk/lvm.c /dev/null=
 > grub_fstest_init.lst
rm -f grub_fstest_init.h; sh ./geninitheader.sh grub_fstest_init.lst > gr=
ub_fstest_init.h
gcc -Iutil -I./util -I. -I./include -I./gnulib -I./include -Wall -W -DGRU=
B_LIBDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALE=
DIR=3D\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fste=
st-util_grub_fstest.o util/grub-fstest.c
In file included from ./include/grub/handler.h:23,
                 from ./include/grub/term.h:41,
                 from util/grub-fstest.c:29:
=2E/include/grub/list.h:44: warning: 'error' attribute directive ignored
gcc -Iutil -I./util -I. -I./include -I./gnulib -I./include -Wall -W -DGRU=
B_LIBDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALE=
DIR=3D\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fste=
st-util_hostfs.o util/hostfs.c
gcc -Iutil -I./util -I. -I./include -I./gnulib -I./include -Wall -W -DGRU=
B_LIBDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALE=
DIR=3D\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fste=
st-util_misc.o util/misc.c
In file included from ./include/grub/handler.h:23,
                 from ./include/grub/term.h:41,
                 from util/misc.c:39:
=2E/include/grub/list.h:44: warning: 'error' attribute directive ignored
gcc -Ikern -I./kern -I. -I./include -I./gnulib -I./include -Wall -W -DGRU=
B_LIBDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALE=
DIR=3D\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fste=
st-kern_file.o kern/file.c
gcc -Ikern -I./kern -I. -I./include -I./gnulib -I./include -Wall -W -DGRU=
B_LIBDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALE=
DIR=3D\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fste=
st-kern_device.o kern/device.c
gcc -Ikern -I./kern -I. -I./include -I./gnulib -I./include -Wall -W -DGRU=
B_LIBDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALE=
DIR=3D\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fste=
st-kern_disk.o kern/disk.c
gcc -Ikern -I./kern -I. -I./include -I./gnulib -I./include -Wall -W -DGRU=
B_LIBDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALE=
DIR=3D\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fste=
st-kern_err.o kern/err.c
gcc -Ikern -I./kern -I. -I./include -I./gnulib -I./include -Wall -W -DGRU=
B_LIBDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALE=
DIR=3D\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fste=
st-kern_misc.o kern/misc.c
In file included from ./include/grub/handler.h:23,
                 from ./include/grub/term.h:41,
                 from kern/misc.c:24:
=2E/include/grub/list.h:44: warning: 'error' attribute directive ignored
gcc -Idisk -I./disk -I. -I./include -I./gnulib -I./include -Wall -W -DGRU=
B_LIBDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALE=
DIR=3D\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fste=
st-disk_host.o disk/host.c
gcc -Idisk -I./disk -I. -I./include -I./gnulib -I./include -Wall -W -DGRU=
B_LIBDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALE=
DIR=3D\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fste=
st-disk_loopback.o disk/loopback.c
In file included from ./include/grub/command.h:24,
                 from ./include/grub/extcmd.h:23,
                 from disk/loopback.c:25:
=2E/include/grub/list.h:44: warning: 'error' attribute directive ignored
gcc -Ikern -I./kern -I. -I./include -I./gnulib -I./include -Wall -W -DGRU=
B_LIBDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALE=
DIR=3D\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fste=
st-kern_list.o kern/list.c
In file included from kern/list.c:20:
=2E/include/grub/list.h:44: warning: 'error' attribute directive ignored
gcc -Ikern -I./kern -I. -I./include -I./gnulib -I./include -Wall -W -DGRU=
B_LIBDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALE=
DIR=3D\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fste=
st-kern_command.o kern/command.c
In file included from ./include/grub/command.h:24,
                 from kern/command.c:21:
=2E/include/grub/list.h:44: warning: 'error' attribute directive ignored
gcc -Ilib -I./lib -I. -I./include -I./gnulib -I./include -Wall -W -DGRUB_=
LIBDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALEDI=
R=3D\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fstest=
-lib_arg.o lib/arg.c
In file included from ./include/grub/handler.h:23,
                 from ./include/grub/term.h:41,
                 from lib/arg.c:23:
=2E/include/grub/list.h:44: warning: 'error' attribute directive ignored
gcc -Icommands -I./commands -I. -I./include -I./gnulib -I./include -Wall =
-W -DGRUB_LIBDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" =
-DLOCALEDIR=3D\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o g=
rub_fstest-commands_extcmd.o commands/extcmd.c
In file included from commands/extcmd.c:21:
=2E/include/grub/list.h:44: warning: 'error' attribute directive ignored
gcc -Inormal -I./normal -I. -I./include -I./gnulib -I./include -Wall -W -=
DGRUB_LIBDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLO=
CALEDIR=3D\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_=
fstest-normal_datetime.o normal/datetime.c
gcc -Inormal -I./normal -I. -I./include -I./gnulib -I./include -Wall -W -=
DGRUB_LIBDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLO=
CALEDIR=3D\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_=
fstest-normal_misc.o normal/misc.c
In file included from ./include/grub/command.h:24,
                 from ./include/grub/normal.h:27,
                 from normal/misc.c:20:
=2E/include/grub/list.h:44: warning: 'error' attribute directive ignored
gcc -Ilib -I./lib -I. -I./include -I./gnulib -I./include -Wall -W -DGRUB_=
LIBDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALEDI=
R=3D\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fstest=
-lib_hexdump.o lib/hexdump.c
gcc -Ilib -I./lib -I. -I./include -I./gnulib -I./include -Wall -W -DGRUB_=
LIBDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALEDI=
R=3D\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fstest=
-lib_crc.o lib/crc.c
gcc -Icommands -I./commands -I. -I./include -I./gnulib -I./include -Wall =
-W -DGRUB_LIBDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" =
-DLOCALEDIR=3D\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o g=
rub_fstest-commands_blocklist.o commands/blocklist.c
In file included from ./include/grub/command.h:24,
                 from commands/blocklist.c:26:
=2E/include/grub/list.h:44: warning: 'error' attribute directive ignored
gcc -Icommands -I./commands -I. -I./include -I./gnulib -I./include -Wall =
-W -DGRUB_LIBDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" =
-DLOCALEDIR=3D\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o g=
rub_fstest-commands_ls.o commands/ls.c
In file included from ./include/grub/handler.h:23,
                 from ./include/grub/term.h:41,
                 from commands/ls.c:27:
=2E/include/grub/list.h:44: warning: 'error' attribute directive ignored
gcc -Ifs -I./fs -I. -I./include -I./gnulib -I./include -Wall -W -DGRUB_LI=
BDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALEDIR=3D=
\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fstest-fs_=
affs.o fs/affs.c
gcc -Ifs -I./fs -I. -I./include -I./gnulib -I./include -Wall -W -DGRUB_LI=
BDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALEDIR=3D=
\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fstest-fs_=
cpio.o fs/cpio.c
gcc -Ifs -I./fs -I. -I./include -I./gnulib -I./include -Wall -W -DGRUB_LI=
BDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALEDIR=3D=
\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fstest-fs_=
fat.o fs/fat.c
gcc -Ifs -I./fs -I. -I./include -I./gnulib -I./include -Wall -W -DGRUB_LI=
BDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALEDIR=3D=
\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fstest-fs_=
ext2.o fs/ext2.c
gcc -Ifs -I./fs -I. -I./include -I./gnulib -I./include -Wall -W -DGRUB_LI=
BDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALEDIR=3D=
\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fstest-fs_=
hfs.o fs/hfs.c
gcc -Ifs -I./fs -I. -I./include -I./gnulib -I./include -Wall -W -DGRUB_LI=
BDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALEDIR=3D=
\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fstest-fs_=
hfsplus.o fs/hfsplus.c
gcc -Ifs -I./fs -I. -I./include -I./gnulib -I./include -Wall -W -DGRUB_LI=
BDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALEDIR=3D=
\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fstest-fs_=
iso9660.o fs/iso9660.c
gcc -Ifs -I./fs -I. -I./include -I./gnulib -I./include -Wall -W -DGRUB_LI=
BDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALEDIR=3D=
\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fstest-fs_=
udf.o fs/udf.c
gcc -Ifs -I./fs -I. -I./include -I./gnulib -I./include -Wall -W -DGRUB_LI=
BDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALEDIR=3D=
\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fstest-fs_=
jfs.o fs/jfs.c
gcc -Ifs -I./fs -I. -I./include -I./gnulib -I./include -Wall -W -DGRUB_LI=
BDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALEDIR=3D=
\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fstest-fs_=
minix.o fs/minix.c
gcc -Ifs -I./fs -I. -I./include -I./gnulib -I./include -Wall -W -DGRUB_LI=
BDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALEDIR=3D=
\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fstest-fs_=
ntfs.o fs/ntfs.c
gcc -Ifs -I./fs -I. -I./include -I./gnulib -I./include -Wall -W -DGRUB_LI=
BDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALEDIR=3D=
\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fstest-fs_=
ntfscomp.o fs/ntfscomp.c
gcc -Ifs -I./fs -I. -I./include -I./gnulib -I./include -Wall -W -DGRUB_LI=
BDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALEDIR=3D=
\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fstest-fs_=
reiserfs.o fs/reiserfs.c
gcc -Ifs -I./fs -I. -I./include -I./gnulib -I./include -Wall -W -DGRUB_LI=
BDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALEDIR=3D=
\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fstest-fs_=
sfs.o fs/sfs.c
gcc -Ifs -I./fs -I. -I./include -I./gnulib -I./include -Wall -W -DGRUB_LI=
BDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALEDIR=3D=
\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fstest-fs_=
ufs.o fs/ufs.c
gcc -Ifs -I./fs -I. -I./include -I./gnulib -I./include -Wall -W -DGRUB_LI=
BDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALEDIR=3D=
\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fstest-fs_=
ufs2.o fs/ufs2.c
gcc -Ifs -I./fs -I. -I./include -I./gnulib -I./include -Wall -W -DGRUB_LI=
BDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALEDIR=3D=
\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fstest-fs_=
xfs.o fs/xfs.c
gcc -Ifs -I./fs -I. -I./include -I./gnulib -I./include -Wall -W -DGRUB_LI=
BDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALEDIR=3D=
\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fstest-fs_=
afs.o fs/afs.c
gcc -Ifs -I./fs -I. -I./include -I./gnulib -I./include -Wall -W -DGRUB_LI=
BDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALEDIR=3D=
\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fstest-fs_=
afs_be.o fs/afs_be.c
gcc -Ifs -I./fs -I. -I./include -I./gnulib -I./include -Wall -W -DGRUB_LI=
BDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALEDIR=3D=
\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fstest-fs_=
befs.o fs/befs.c
gcc -Ifs -I./fs -I. -I./include -I./gnulib -I./include -Wall -W -DGRUB_LI=
BDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALEDIR=3D=
\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fstest-fs_=
befs_be.o fs/befs_be.c
gcc -Ifs -I./fs -I. -I./include -I./gnulib -I./include -Wall -W -DGRUB_LI=
BDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALEDIR=3D=
\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fstest-fs_=
tar.o fs/tar.c
gcc -Ikern -I./kern -I. -I./include -I./gnulib -I./include -Wall -W -DGRU=
B_LIBDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALE=
DIR=3D\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fste=
st-kern_partition.o kern/partition.c
gcc -Ipartmap -I./partmap -I. -I./include -I./gnulib -I./include -Wall -W=
 -DGRUB_LIBDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -D=
LOCALEDIR=3D\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o gru=
b_fstest-partmap_msdos.o partmap/msdos.c
gcc -Ipartmap -I./partmap -I. -I./include -I./gnulib -I./include -Wall -W=
 -DGRUB_LIBDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -D=
LOCALEDIR=3D\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o gru=
b_fstest-partmap_apple.o partmap/apple.c
gcc -Ipartmap -I./partmap -I. -I./include -I./gnulib -I./include -Wall -W=
 -DGRUB_LIBDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -D=
LOCALEDIR=3D\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o gru=
b_fstest-partmap_sun.o partmap/sun.c
gcc -Ipartmap -I./partmap -I. -I./include -I./gnulib -I./include -Wall -W=
 -DGRUB_LIBDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -D=
LOCALEDIR=3D\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o gru=
b_fstest-partmap_gpt.o partmap/gpt.c
gcc -Ikern -I./kern -I. -I./include -I./gnulib -I./include -Wall -W -DGRU=
B_LIBDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALE=
DIR=3D\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fste=
st-kern_fs.o kern/fs.c
In file included from ./include/grub/handler.h:23,
                 from ./include/grub/term.h:41,
                 from kern/fs.c:28:
=2E/include/grub/list.h:44: warning: 'error' attribute directive ignored
gcc -Ikern -I./kern -I. -I./include -I./gnulib -I./include -Wall -W -DGRU=
B_LIBDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALE=
DIR=3D\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fste=
st-kern_env.o kern/env.c
gcc -Ifs -I./fs -I. -I./include -I./gnulib -I./include -Wall -W -DGRUB_LI=
BDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALEDIR=3D=
\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fstest-fs_=
fshelp.o fs/fshelp.c
gcc -Idisk -I./disk -I. -I./include -I./gnulib -I./include -Wall -W -DGRU=
B_LIBDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALE=
DIR=3D\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fste=
st-disk_raid.o disk/raid.c
gcc -Idisk -I./disk -I. -I./include -I./gnulib -I./include -Wall -W -DGRU=
B_LIBDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALE=
DIR=3D\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fste=
st-disk_raid5_recover.o disk/raid5_recover.c
gcc -Idisk -I./disk -I. -I./include -I./gnulib -I./include -Wall -W -DGRU=
B_LIBDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALE=
DIR=3D\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fste=
st-disk_raid6_recover.o disk/raid6_recover.c
gcc -Idisk -I./disk -I. -I./include -I./gnulib -I./include -Wall -W -DGRU=
B_LIBDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALE=
DIR=3D\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fste=
st-disk_mdraid_linux.o disk/mdraid_linux.c
gcc -Idisk -I./disk -I. -I./include -I./gnulib -I./include -Wall -W -DGRU=
B_LIBDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALE=
DIR=3D\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fste=
st-disk_dmraid_nvidia.o disk/dmraid_nvidia.c
gcc -Idisk -I./disk -I. -I./include -I./gnulib -I./include -Wall -W -DGRU=
B_LIBDIR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALE=
DIR=3D\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fste=
st-disk_lvm.o disk/lvm.c
rm -f grub_fstest_init.c; sh ./geninit.sh grub_fstest_init.lst gnulib/pro=
gname.c util/grub-fstest.c util/hostfs.c util/misc.c kern/file.c kern/dev=
ice.c kern/disk.c kern/err.c kern/misc.c disk/host.c disk/loopback.c kern=
/list.c kern/command.c lib/arg.c commands/extcmd.c normal/datetime.c norm=
al/misc.c lib/hexdump.c lib/crc.c commands/blocklist.c commands/ls.c fs/a=
ffs.c fs/cpio.c fs/fat.c fs/ext2.c fs/hfs.c fs/hfsplus.c fs/iso9660.c fs/=
udf.c fs/jfs.c fs/minix.c fs/ntfs.c fs/ntfscomp.c fs/reiserfs.c fs/sfs.c =
fs/ufs.c fs/ufs2.c fs/xfs.c fs/afs.c fs/afs_be.c fs/befs.c fs/befs_be.c f=
s/tar.c kern/partition.c partmap/msdos.c partmap/apple.c partmap/sun.c pa=
rtmap/gpt.c kern/fs.c kern/env.c fs/fshelp.c disk/raid.c disk/raid5_recov=
er.c disk/raid6_recover.c disk/mdraid_linux.c disk/dmraid_nvidia.c disk/l=
vm.c > grub_fstest_init.c
gcc -I. -I./. -I. -I./include -I./gnulib -I./include -Wall -W -DGRUB_LIBD=
IR=3D\"/usr/local/lib/`echo grub/i386-pc | sed 's,x,x,'`\" -DLOCALEDIR=3D=
\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1  -MD -c -o grub_fstest-gru=
b_fstest_init.o grub_fstest_init.c
gcc -o grub-fstest grub_fstest-gnulib_progname.o grub_fstest-util_grub_fs=
test.o grub_fstest-util_hostfs.o grub_fstest-util_misc.o grub_fstest-kern=
_file.o grub_fstest-kern_device.o grub_fstest-kern_disk.o grub_fstest-ker=
n_err.o grub_fstest-kern_misc.o grub_fstest-disk_host.o grub_fstest-disk_=
loopback.o grub_fstest-kern_list.o grub_fstest-kern_command.o grub_fstest=
-lib_arg.o grub_fstest-commands_extcmd.o grub_fstest-normal_datetime.o gr=
ub_fstest-normal_misc.o grub_fstest-lib_hexdump.o grub_fstest-lib_crc.o g=
rub_fstest-commands_blocklist.o grub_fstest-commands_ls.o grub_fstest-fs_=
affs.o grub_fstest-fs_cpio.o grub_fstest-fs_fat.o grub_fstest-fs_ext2.o g=
rub_fstest-fs_hfs.o grub_fstest-fs_hfsplus.o grub_fstest-fs_iso9660.o gru=
b_fstest-fs_udf.o grub_fstest-fs_jfs.o grub_fstest-fs_minix.o grub_fstest=
-fs_ntfs.o grub_fstest-fs_ntfscomp.o grub_fstest-fs_reiserfs.o grub_fstes=
t-fs_sfs.o grub_fstest-fs_ufs.o grub_fstest-fs_ufs2.o grub_fstest-fs_xfs.=
o grub_fstest-fs_afs.o grub_fstest-fs_afs_be.o grub_fstest-fs_befs.o grub=
_fstest-fs_befs_be.o grub_fstest-fs_tar.o grub_fstest-kern_partition.o gr=
ub_fstest-partmap_msdos.o grub_fstest-partmap_apple.o grub_fstest-partmap=
_sun.o grub_fstest-partmap_gpt.o grub_fstest-kern_fs.o grub_fstest-kern_e=
nv.o grub_fstest-fs_fshelp.o grub_fstest-disk_raid.o grub_fstest-disk_rai=
d5_recover.o grub_fstest-disk_raid6_recover.o grub_fstest-disk_mdraid_lin=
ux.o grub_fstest-disk_dmraid_nvidia.o grub_fstest-disk_lvm.o grub_fstest-=
grub_fstest_init.o -lintl=20

--------------000902030809080302090201--


