Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NzpPc-0000Yq-1T
	for mharc-grub-devel@gnu.org; Thu, 08 Apr 2010 06:56:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NzpPa-0000Xu-1n
	for grub-devel@gnu.org; Thu, 08 Apr 2010 06:56:38 -0400
Received: from [140.186.70.92] (port=49612 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NzpPX-0000WP-Cu
	for grub-devel@gnu.org; Thu, 08 Apr 2010 06:56:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <hramrach@gmail.com>) id 1NzpPU-0000U5-7K
	for grub-devel@gnu.org; Thu, 08 Apr 2010 06:56:35 -0400
Received: from mail-fx0-f212.google.com ([209.85.220.212]:48522)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <hramrach@gmail.com>) id 1NzpPT-0000TZ-Tl
	for grub-devel@gnu.org; Thu, 08 Apr 2010 06:56:32 -0400
Received: by fxm4 with SMTP id 4so2018605fxm.26
	for <grub-devel@gnu.org>; Thu, 08 Apr 2010 03:56:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:from:date
	:x-google-sender-auth:received:message-id:subject:to:content-type
	:content-transfer-encoding;
	bh=VYkGb/dgpwOe7Prfts8jWGc+3qsJg+YwiE52e40VBI0=;
	b=hTj0nqSjigv3QgOmsf3GHdmzWrG/JgSOnKc7jVnjkSiR7QU+N8DIOYa2+cgdlRVPVg
	/d4DUGqg14QoVse9roAvJ8wVhlMr5+P9HLbyGpE54Y/NUsXu9ItSh4XWpAFeeqboZJaK
	x/ZTNpw23FU8I6IDNFeW2CKTRRkYx674na34M=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:from:date:x-google-sender-auth:message-id
	:subject:to:content-type:content-transfer-encoding;
	b=l6lWqZyOC3J7WkJFs5hTKgim6JNlLlve5qFAsNywVw+0eG5oHgRnXZHxEfUweCZVwS
	OtjM9PcWBLTVtxS6LrRLFlk1inXgG0UKgSoPdbbnBJTMIVafD80GUMCrXBdXOhnUb2Fm
	XINcltvxAesqTDebWEe9VmMct+Vy4vauq+MwQ=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.239.182.198 with HTTP; Thu, 8 Apr 2010 03:56:09 -0700 (PDT)
From: Michal Suchanek <hramrach@centrum.cz>
Date: Thu, 8 Apr 2010 12:56:09 +0200
X-Google-Sender-Auth: 7394bf39a2742038
Received: by 10.239.188.19 with SMTP id n19mr1003110hbh.170.1270724189299; 
	Thu, 08 Apr 2010 03:56:29 -0700 (PDT)
Message-ID: <i2ka5d587fb1004080356gbf02706alf5d68ad090fe71a2@mail.gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Update builds broken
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
X-List-Received-Date: Thu, 08 Apr 2010 10:56:38 -0000

Hello

When the source is updated rebuilding grub fails.

The build descends into the source directory (..) to remake something
but fails nonetheless.

Either these rules to descend into source directory are useless and
should be removed or they are broken and should be updated to actually
bring the source into buildable shape. Note that running autogen.sh in
the source directory manually fixes the issue.

Thanks

Michal

$ make
cd .. && aclocal
/usr/share/aclocal/gtkgl.m4:4: warning: underquoted definition of AM_PATH_G=
TKGL
/usr/share/aclocal/gtkgl.m4:4:   run info '(automake)Extending aclocal'
/usr/share/aclocal/gtkgl.m4:4:   or see
http://sources.redhat.com/automake/automake.html#Extending-aclocal
configure.ac:42: warning: AC_ARG_PROGRAM was called before AC_CANONICAL_TAR=
GET
../../lib/autoconf/general.m4:1819: AC_CANONICAL_TARGET is expanded from...
configure.ac:42: the top level
cd .. && autoconf
configure.ac:42: warning: AC_ARG_PROGRAM was called before AC_CANONICAL_TAR=
GET
../../lib/autoconf/general.m4:1819: AC_CANONICAL_TARGET is expanded from...
configure.ac:42: the top level
/bin/sh ./config.status --recheck
running CONFIG_SHELL=3D/bin/sh /bin/sh ../configure
--prefix=3D/scratch/grub2-bin  --no-create --no-recursion
checking for a BSD-compatible install... /usr/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking build system type... x86_64-unknown-linux-gnu
checking host system type... x86_64-unknown-linux-gnu
checking target system type... x86_64-unknown-linux-gnu
checking for cmp... cmp
checking for flex... flex
checking for bison... bison
checking for gawk... (cached) gawk
checking whether make sets $(MAKE)... (cached) yes
checking for ruby... /usr/bin/ruby
checking for makeinfo... /usr/bin/makeinfo
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables...
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether gcc accepts -g... yes
checking for gcc option to accept ISO C89... none needed
checking for style of include used by make... GNU
checking dependency style of gcc... none
checking how to run the C preprocessor... gcc -E
checking for grep that handles long lines and -e... /bin/grep
checking for egrep... /bin/grep -E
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
checking for ld used by GCC... /usr/bin/ld
checking if the linker (/usr/bin/ld) is GNU ld... yes
checking for shared library run path origin... done
checking for CFPreferencesCopyAppValue... no
checking for CFLocaleCopyCurrent... no
checking for GNU gettext in libc... yes
checking whether to use NLS... yes
checking where the gettext function comes from... libc
checking for special C compiler options needed for large files... no
checking for _FILE_OFFSET_BITS value needed for large files... no
checking whether byte ordering is bigendian... no
checking size of void *... 8
checking size of long... 8
checking whether our compiler is apple cc... no
checking for help2man... no
checking for posix_memalign... yes
checking for memalign... yes
checking for asprintf... yes
checking for vasprintf... yes
checking whether sys/types.h defines makedev... yes
checking for dirent.h that defines DIR... yes
checking for library containing opendir... none required
checking for memmove... yes
checking for sbrk... yes
checking for strdup... yes
checking for lstat... yes
checking for getuid... yes
checking for getgid... yes
checking sys/mkdev.h usability... no
checking sys/mkdev.h presence... no
checking for sys/mkdev.h... no
checking sys/sysmacros.h usability... yes
checking sys/sysmacros.h presence... yes
checking for sys/sysmacros.h... yes
checking malloc.h usability... yes
checking malloc.h presence... yes
checking for malloc.h... yes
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
checking limits.h usability... yes
checking limits.h presence... yes
checking for limits.h... yes
checking for objcopy... objcopy
checking for strip... strip
checking for nm... nm
checking whether -falign-loops works... yes
checking whether -fno-dwarf2-cfi-asm works... no
checking whether our target compiler is apple cc... no
checking for command to convert module to ELF format...
checking whether `gcc' generates calls to `__enable_execute_stack()'... no
checking whether `gcc' has `-fPIE' as default... no
checking whether `gcc' accepts `-fstack-protector'... yes
checking whether `gcc' accepts `-mstack-arg-probe'... yes
checking for __bswapsi2... yes
checking for __bswapdi2... yes
checking for __ashldi3... yes
checking for __ashrdi3... yes
checking for __lshrdi3... yes
checking for __trampoline_setup... no
checking for __ucmpdi2... yes
checking for _restgpr_14_x... no
checking whether target compiler is working... yes
checking whether objcopy works for absolute addresses... yes
checking whether linker accepts --build-id=3Dnone... yes
checking if C symbols get an underscore after compilation... no
checking if __bss_start is defined by the compiler... yes
checking if edata is defined by the compiler... yes
checking if _edata is defined by the compiler... yes
checking if end is defined by the compiler... yes
checking if _end is defined by the compiler... yes
checking whether addr32 must be in the same line as the instruction... yes
checking for .code16 addr32 assembler support... yes
checking whether an absolute indirect call/jump must not be prefixed
with an asterisk... no
checking whether options required for efiemu work... yes
checking whether -nostdinc -isystem works... yes
checking for freetype-config... freetype-config
checking ft2build.h usability... yes
checking ft2build.h presence... yes
checking for ft2build.h... yes
checking whether ln can handle directories properly... yes
configure: creating ./config.status
*******************************************************
GRUB2 will be compiled with following components:
Platform: i386-pc
With memory debugging: No
efiemu runtime: Yes
grub-fstest: Yes
grub-mkfont: Yes
*******************************************************
/bin/sh ./config.status
config.status: creating Makefile
config.status: creating gensymlist.sh
config.status: creating genkernsyms.sh
config.status: creating stamp-h
config.status: creating config.h
config.status: linking ../include/grub/i386 to include/grub/cpu
config.status: linking ../include/grub/i386/pc to include/grub/machine
config.status: executing depfiles commands
config.status: executing po-directories commands
cd .. && autoheader
configure.ac:42: warning: AC_ARG_PROGRAM was called before AC_CANONICAL_TAR=
GET
../../lib/autoconf/general.m4:1819: AC_CANONICAL_TARGET is expanded from...
configure.ac:42: the top level
echo timestamp > ../stamp-h.in
gcc -Ignulib -I../gnulib -I. -I./include -I../gnulib -I../include
-Wall -W -DGRUB_LIBDIR=3D\"/scratch/grub2-bin/lib/`echo grub/i386-pc |
sed 's,x,x,'`\" -DLOCALEDIR=3D\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D=
1
-DGRUB_KERNEL_MACHINE_LINK_ADDR=3D0x8200 -MD -c -o
grub_mkimage-gnulib_progname.o ../gnulib/progname.c
gcc -Iutil -I../util -I. -I./include -I../gnulib -I../include -Wall -W
-DGRUB_LIBDIR=3D\"/scratch/grub2-bin/lib/`echo grub/i386-pc | sed
's,x,x,'`\" -DLOCALEDIR=3D\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1
-DGRUB_KERNEL_MACHINE_LINK_ADDR=3D0x8200 -MD -c -o
grub_mkimage-util_grub_mkrawimage.o ../util/grub-mkrawimage.c
gcc -Iutil -I../util -I. -I./include -I../gnulib -I../include -Wall -W
-DGRUB_LIBDIR=3D\"/scratch/grub2-bin/lib/`echo grub/i386-pc | sed
's,x,x,'`\" -DLOCALEDIR=3D\"\" -DGRUB_MACHINE_PCBIOS=3D1 -DGRUB_UTIL=3D1
-DGRUB_KERNEL_MACHINE_LINK_ADDR=3D0x8200 -MD -c -o
grub_mkimage-util_misc.o ../util/misc.c
In file included from ../include/grub/handler.h:23,
                 from ../include/grub/term.h:41,
                 from ../util/misc.c:42:
../include/grub/list.h: In function =E2=80=98grub_prio_list_remove=E2=80=99=
:
../include/grub/list.h:107: error: =E2=80=98GRUB_FILE=E2=80=99 undeclared (=
first use
in this function)
../include/grub/list.h:107: error: (Each undeclared identifier is
reported only once
../include/grub/list.h:107: error: for each function it appears in.)
In file included from ../util/misc.c:42:
../include/grub/term.h: In function =E2=80=98grub_term_register_input=E2=80=
=99:
../include/grub/term.h:206: error: =E2=80=98GRUB_FILE=E2=80=99 undeclared (=
first use
in this function)
../include/grub/term.h: In function =E2=80=98grub_term_register_output=E2=
=80=99:
../include/grub/term.h:221: error: =E2=80=98GRUB_FILE=E2=80=99 undeclared (=
first use
in this function)
../include/grub/term.h: In function =E2=80=98grub_term_unregister_input=E2=
=80=99:
../include/grub/term.h:235: error: =E2=80=98GRUB_FILE=E2=80=99 undeclared (=
first use
in this function)
../include/grub/term.h: In function =E2=80=98grub_term_unregister_output=E2=
=80=99:
../include/grub/term.h:243: error: =E2=80=98GRUB_FILE=E2=80=99 undeclared (=
first use
in this function)
make: *** [grub_mkimage-util_misc.o] Error 1


