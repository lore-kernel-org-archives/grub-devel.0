Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EE6xF-0002Wq-S4
	for mharc-grub-devel@gnu.org; Sat, 10 Sep 2005 11:07:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EE6xB-0002Tm-Tp
	for grub-devel@gnu.org; Sat, 10 Sep 2005 11:07:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EE6wx-0002KB-Rd
	for grub-devel@gnu.org; Sat, 10 Sep 2005 11:07:40 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EE6wx-0002J6-Ic
	for grub-devel@gnu.org; Sat, 10 Sep 2005 11:07:27 -0400
Received: from [194.106.33.237] (helo=outmail.freedom2surf.net)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1EE6w0-00056K-8h
	for grub-devel@gnu.org; Sat, 10 Sep 2005 11:06:29 -0400
Received: from bfg.majoroak.f2s.com (i-195-137-1-136.freedom2surf.net
	[195.137.1.136])
	by outmail.freedom2surf.net (8.12.10/8.12.10) with ESMTP id
	j8AF5nci011481
	(version=TLSv1/SSLv3 cipher=AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Sat, 10 Sep 2005 16:05:50 +0100
Received: from tim by bfg.majoroak.f2s.com with local (Exim 4.52)
	id 1EE6vN-0002hr-39
	for grub-devel@gnu.org; Sat, 10 Sep 2005 16:05:49 +0100
Received: by bfg.majoroak.f2s.com (tmda-sendmail, from uid 8897);
	Sat, 10 Sep 2005 16:05:49 +0100 (BST)
To: grub-devel@gnu.org
Date: Sat, 10 Sep 2005 15:58:55 +0100
User-Agent: KMail/1.8.1
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart13585133.c8ENVWAkOr";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200509101559.06885.T.E.Baldwin99@members.leeds.ac.uk>
From: Timothy Baldwin <tim.lists@majoroak.f2s.com>
X-Delivery-Agent: TMDA/1.0.3 (Seattle Slew)
Subject: I'm back (RISC OS port)
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 10 Sep 2005 15:07:42 -0000

--nextPart13585133.c8ENVWAkOr
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

=46irstly I apologise for my absence due to a personal reason, I'd rather n=
ot=20
into in this list, other than to say that my first full time job is only pa=
rt=20
of the reason.

Anyhow here is the first part of my port of GRUB to RISC OS on ARM. RISC OS=
 is=20
a ROM-resident, co-operative multitasking operating system. "risc os" or=20
"riscos" is an entirely different unix-like OS, so incorrect capitalisation=
=20
of RISC OS may cause confusion and an unwelcome response. (trademark=20
lawsuits?)

"@" marks starts of the comment in ARM GNU As syntax, so include/grub/symbo=
l.h=20
has been changed use double quotes instead.

The declaration in for statements feature of C99 has been used, so -std=3Dg=
nu99=20
is passed to gcc to enable this. This is supported from at least gcc 3.0.4,=
=20
according to http://gcc.gnu.org/gcc-3.0/c99status.html.

The file include/grub/arm/RISC_OS/swis.h is a list of RISC OS system call=20
names and numbers, and is only included by RISC OS specific assembly files.=
=20
It therefore seems reasonable to use not to use the GRUB_ prefix, which wou=
ld=20
suggest the system calls were implemented by GRUB, which is not the case.

RISC OS files have a 12-bit filetype attribute, this is represented on UNIX=
=20
filesystems by suffixing the filename with a comma follow by the filetype i=
n=20
lowercase hex. When executing a directory under RISC OS the file or directo=
ry=20
called "!Run" within it is executed, furthermore if a directory's name begi=
ns=20
with "!", double-clicking on it will execute it. This explains the filename=
=20
boot/arm/RISC_OS/!Run,feb.

Because keeping 4 (or more) copies of the rules to compile most modules is=
=20
getting rather silly I have split them of into an new file conf/common.mk.=
=20
This patch does not alter the code for other platforms however.

This patch also fixes a bug in genmk.rb which uses the leafname rather the=
=20
full path for naming command and fs list files.

The file include/arm/libgcc.h exports several libgcc routines needed by=20
modules.

Module loading is supported, but embedding modules isn't. There is a GRUB=20
filesystem to provide access to the RISC OS filing system API. Using this t=
he=20
default prefix is hardwired to "(host)/<Grub$Dir>", where "Grub$Dir" is a=20
RISC OS environment variable.

There is a normal mode command, system, which passes commands to the RISC O=
S=20
command line interpreter, via the C Library system() function. GRUB may be=
=20
quit using the command "system chain:quit", or by pressing Ctrl-Q which=20
raises SIGINT (as opposed to the RISC OS default of Escape).

Due to the requirement for ELF, GRUB can not be compiled with any released=
=20
RISC OS targeting compiler. GCC targeting arm-linux-gnu works fine.

GRUB uses the RISC OS shared C library, which is compiled to APCS26 or APCS=
32=20
ABIs with chunked stacks, GRUB is compiled to APCS32 without a chunked stac=
k.=20
This means the C Library can not call functions in GRUB written in C, and=20
that the -fixed-reg-r10 gcc option is needed to protect the stack limit=20
register. The -mapcs-frame and -mpoke-function-name options are needed for=
=20
stack backtraces to work.

All C library functions have their name prefixed with grub_RISC_OS_, is thi=
s a=20
good idea?  Or should the prefix be dropped to be consistent with other=20
platforms (currently grub-emu)?

Please note that division and the current implementation of pointer to nest=
ed=20
functions refer to their parents local variables are slow on ARM, requiring=
 a=20
system call and an instruction cache invalidation.

Currently it does not shutdown the users session before booting.

Appended here is the first patch, including disk support and everything nee=
ded to get to normal mode. It is also at:
http://www.majoroak.f2s.com/tim/grub/patches/grub2-patch3.diff

Extra diffs to my tree:
http://www.majoroak.f2s.com/tim/grub/patches/grub2-patch3-remainder.diff

sha1sums of the above files:
d12867e6b2f6f82c51b2e11fa8d3c502757db251  grub2-patch3.diff
a0f5ef9e197c41a9b806043a414175bf46f87699  grub2-patch3-remainder.diff

diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/boot/arm/RISC_OS/!Run,feb grub2-split/boot/arm=
/RISC_OS/!Run,feb
=2D-- grub2-submitted/boot/arm/RISC_OS/!Run,feb	1970-01-01 01:00:00.0000000=
00 +0100
+++ grub2-split/boot/arm/RISC_OS/!Run,feb	2005-09-09 17:19:39.000000000 +01=
00
@@ -0,0 +1,33 @@
+| !Run - start grub on RISC OS.
+
+| GRUB  --  GRand Unified Bootloader
+| Copyright (C) 2005  Free Software Foundation, Inc.
+|
+| This program is free software; you can redistribute it and/or modify
+| it under the terms of the GNU General Public License as published by
+| the Free Software Foundation; either version 2 of the License, or
+| (at your option) any later version.
+|
+| This program is distributed in the hope that it will be useful,
+| but WITHOUT ANY WARRANTY; without even the implied warranty of
+| MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+| GNU General Public License for more details.
+|
+| You should have received a copy of the GNU General Public License
+| along with this program; if not, write to the Free Software
+| Foundation, Inc., 675 Mass Ave, Cambridge, MA 02139, USA.
+
+
+| Record this directory
+Set Grub$Dir <Obey$Dir>
+Set Alias$Grub Run |<Grub$Dir>
+
+| Set text window to full screen and use default colours.
+Echo <20><26><12>
+Pointer 0
+
+| Ensure we have enough memory
+Wimpslot 256K 256K
+
+| Start grub
+Run <Grub$Dir>.grub_RO %*0
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/commands/arm/RISC_OS/system.c grub2-split/comm=
ands/arm/RISC_OS/system.c
=2D-- grub2-submitted/commands/arm/RISC_OS/system.c	1970-01-01 01:00:00.000=
000000 +0100
+++ grub2-split/commands/arm/RISC_OS/system.c	2005-09-09 17:19:39.000000000=
 +0100
@@ -0,0 +1,47 @@
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2005  Free Software Foundation, Inc.
+ *
+ *  GRUB is free software; you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation; either version 2 of the License, or
+ *  (at your option) any later version.
+ *
+ *  This program is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with GRUB; if not, write to the Free Software
+ *  Foundation, Inc., 675 Mass Ave, Cambridge, MA 02139, USA.
+ */
+
+#include <grub/normal.h>
+#include <grub/dl.h>
+#include <grub/arg.h>
+#include <grub/arm/RISC_OS/misc.h>
+
+static grub_err_t
+grub_cmd_system (struct grub_arg_list *state, int argc, char **args)
+{
+  (void) state;
+  if (argc !=3D 1)
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, "one argument required");
+  if (grub_RISC_OS_system (args[0]))
+    return grub_RISC_OS_clib_error (GRUB_ERR_INVALID_COMMAND);
+  return GRUB_ERR_NONE;
+}
+
+GRUB_MOD_INIT
+{
+  (void) mod;			/* To stop warning. */
+  grub_register_command ("system", grub_cmd_system,
+			 GRUB_COMMAND_FLAG_BOTH, "system",
+			 "Execute RISC OS command", 0);
+}
+
+GRUB_MOD_FINI
+{
+  grub_unregister_command ("system");
+}
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/conf/arm-RISC_OS.rmk grub2-split/conf/arm-RISC=
_OS.rmk
=2D-- grub2-submitted/conf/arm-RISC_OS.rmk	1970-01-01 01:00:00.000000000 +0=
100
+++ grub2-split/conf/arm-RISC_OS.rmk	2005-09-09 17:19:39.000000000 +0100
@@ -0,0 +1,71 @@
+# -*- makefile -*-
+
+COMMON_ASFLAGS =3D -nostdinc -fno-builtin -Wa,--gstabs
+COMMON_CFLAGS =3D -fno-builtin -ffixed-r10 -mapcs-frame -mpoke-function-na=
me
+
+pkgdata_DATA =3D $(srcdir)/boot/arm/RISC_OS/!Run,feb
+
+# Images.
+pkgdata_IMAGES =3D grub_RO,ff8
+
+# For grub_RO.img.
+grub_RO_ff8_SOURCES =3D kern/arm/aif_header.S \
+	kern/main.c kern/device.c \
+	kern/disk.c kern/dl.c kern/file.c kern/fs.c kern/err.c \
+	kern/misc.c  kern/loader.c kern/rescue.c kern/term.c \
+	kern/partition.c kern/env.c symlist.c \
+	kern/arm/dl.c kern/arm/RISC_OS/startup.S\
+	kern/arm/RISC_OS/init.c kern/arm/RISC_OS/misc.c \
+	term/arm/RISC_OS/console.c term/arm/RISC_OS/console-asm.S \
+	fs/arm/RISC_OS/hostfs.c fs/arm/RISC_OS/hostfs-asm.S
+=09
+grub_RO_ff8_HEADERS =3D arg.h boot.h device.h disk.h dl.h elf.h env.h err.=
h \
+	file.h fs.h kernel.h loader.h misc.h mm.h net.h partition.h \
+	pc_partition.h rescue.h symbol.h term.h types.h \
+	arm/libgcc.h \
+	arm/RISC_OS/misc.h  \
+	arm/RISC_OS/time.h
+=09
+grub_RO_ff8_CFLAGS =3D $(COMMON_CFLAGS)
+grub_RO_ff8_ASFLAGS =3D $(COMMON_ASFLAGS)
+grub_RO_ff8_LDFLAGS =3D `$(CC) -print-libgcc-file-name` $(srcdir)/kern/arm=
/aif_header.lds -nostdlib -Wl,-N,-Ttext,8000
+
+MOSTLYCLEANFILES +=3D symlist.c grub_RO_syms.lst
+DEFSYMFILES +=3D grub_RO_syms.lst
+
+symlist.c: $(addprefix include/grub/,$(grub_RO_ff8_HEADERS)) gensymlist.sh
+	sh $(srcdir)/gensymlist.sh $(filter %.h,$^) > $@
+
+grub_RO_syms.lst: $(addprefix include/grub/,$(grub_RO_ff8_HEADERS)) genker=
nsyms.sh
+	sh $(srcdir)/genkernsyms.sh $(filter %h,$^) > $@
+
+
+
+# Utilities.
+noinst_UTILITIES =3D genmoddep
+
+
+# For genmoddep.
+genmoddep_SOURCES =3D util/genmoddep.c
+
+# Modules.
+pkgdata_MODULES =3D  normal.mod sys_RO.mod filecore.mod
+
+# For normal.mod.
+normal_mod_SOURCES =3D normal/arg.c normal/cmdline.c normal/command.c	\
+	normal/completion.c normal/context.c normal/main.c		\
+	normal/menu.c normal/menu_entry.c normal/misc.c			\
+	normal/arm/setjmp.S
+normal_mod_CFLAGS =3D $(COMMON_CFLAGS)
+normal_mod_ASFLAGS =3D $(COMMON_ASFLAGS)
+
+# For sys_RO.mod
+sys_RO_mod_SOURCES =3D commands/arm/RISC_OS/system.c
+sys_RO_mod_CFLAGS =3D $(COMMON_CFLAGS)
+
+# For filecore.mod
+filecore_mod_SOURCES =3D disk/arm/RISC_OS/filecore.c disk/arm/RISC_OS/file=
core-asm.S
+filecore_mod_CFLAGS =3D $(COMMON_CFLAGS)
+filecore_mod_ASFLAGS =3D $(COMMON_ASFLAGS)
+
+include $(top_srcdir)/conf/common.mk
\ No newline at end of file
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/conf/common.rmk grub2-split/conf/common.rmk
=2D-- grub2-submitted/conf/common.rmk	1970-01-01 01:00:00.000000000 +0100
+++ grub2-split/conf/common.rmk	2005-09-09 17:19:39.000000000 +0100
@@ -0,0 +1,111 @@
+pkgdata_MODULES +=3D fat.mod ufs.mod ext2.mod minix.mod	\
+	hfs.mod jfs.mod hello.mod font.mod boot.mod	\
+	ls.mod cmp.mod cat.mod terminal.mod fshelp.mod	\
+	amiga.mod apple.mod pc.mod sun.mod loopback.mod	\
+	help.mod default.mod timeout.mod configfile.mod	\
+	gzio.mod search.mod
+
+# For fshelp.mod.
+fshelp_mod_SOURCES =3D fs/fshelp.c
+fshelp_mod_CFLAGS =3D $(COMMON_CFLAGS)
+
+# For fat.mod.
+fat_mod_SOURCES =3D fs/fat.c
+fat_mod_CFLAGS =3D $(COMMON_CFLAGS)
+
+# For ext2.mod.
+ext2_mod_SOURCES =3D fs/ext2.c
+ext2_mod_CFLAGS =3D $(COMMON_CFLAGS)
+
+# For ufs.mod.
+ufs_mod_SOURCES =3D fs/ufs.c
+ufs_mod_CFLAGS =3D $(COMMON_CFLAGS)
+
+# For minix.mod.
+minix_mod_SOURCES =3D fs/minix.c
+minix_mod_CFLAGS =3D $(COMMON_CFLAGS)
+
+# For hfs.mod.
+hfs_mod_SOURCES =3D fs/hfs.c
+hfs_mod_CFLAGS =3D $(COMMON_CFLAGS)
+
+# For jfs.mod.
+jfs_mod_SOURCES =3D fs/jfs.c
+jfs_mod_CFLAGS =3D $(COMMON_CFLAGS)
+
+# For iso9660.mod.
+iso9660_mod_SOURCES =3D fs/iso9660.c
+iso9660_mod_CFLAGS =3D $(COMMON_CFLAGS)
+
+# For hello.mod.
+hello_mod_SOURCES =3D hello/hello.c
+hello_mod_CFLAGS =3D $(COMMON_CFLAGS)
+
+# For boot.mod.
+boot_mod_SOURCES =3D commands/boot.c
+boot_mod_CFLAGS =3D $(COMMON_CFLAGS)
+
+# For terminal.mod.
+terminal_mod_SOURCES =3D commands/terminal.c
+terminal_mod_CFLAGS =3D $(COMMON_CFLAGS)
+
+# For ls.mod.
+ls_mod_SOURCES =3D commands/ls.c
+ls_mod_CFLAGS =3D $(COMMON_CFLAGS)
+
+# For cmp.mod.
+cmp_mod_SOURCES =3D commands/cmp.c
+cmp_mod_CFLAGS =3D $(COMMON_CFLAGS)
+
+# For cat.mod.
+cat_mod_SOURCES =3D commands/cat.c
+cat_mod_CFLAGS =3D $(COMMON_CFLAGS)
+
+# For help.mod.
+help_mod_SOURCES =3D commands/help.c
+help_mod_CFLAGS =3D $(COMMON_CFLAGS)
+
+# For font.mod.
+font_mod_SOURCES =3D font/manager.c
+font_mod_CFLAGS =3D $(COMMON_CFLAGS)
+
+# For amiga.mod
+amiga_mod_SOURCES =3D partmap/amiga.c
+amiga_mod_CFLAGS =3D $(COMMON_CFLAGS)
+
+# For apple.mod
+apple_mod_SOURCES =3D partmap/apple.c
+apple_mod_CFLAGS =3D $(COMMON_CFLAGS)
+
+# For pc.mod
+pc_mod_SOURCES =3D partmap/pc.c
+pc_mod_CFLAGS =3D $(COMMON_CFLAGS)
+
+# For sun.mod
+sun_mod_SOURCES =3D partmap/sun.c
+sun_mod_CFLAGS =3D $(COMMON_CFLAGS)
+
+# For loopback.mod
+loopback_mod_SOURCES =3D disk/loopback.c
+loopback_mod_CFLAGS =3D $(COMMON_CFLAGS)
+
+# For default.mod
+default_mod_SOURCES =3D commands/default.c
+default_mod_CFLAGS =3D $(COMMON_CFLAGS)
+
+# For timeout.mod
+timeout_mod_SOURCES =3D commands/timeout.c
+timeout_mod_CFLAGS =3D $(COMMON_CFLAGS)
+
+# For configfile.mod
+configfile_mod_SOURCES =3D commands/configfile.c
+configfile_mod_CFLAGS =3D $(COMMON_CFLAGS)
+
+# For search.mod.
+search_mod_SOURCES =3D commands/search.c
+search_mod_CFLAGS =3D $(COMMON_CFLAGS)
+
+# For gzio.mod.
+gzio_mod_SOURCES =3D io/gzio.c
+gzio_mod_CFLAGS =3D $(COMMON_CFLAGS)
+
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/configure.ac grub2-split/configure.ac
=2D-- grub2-submitted/configure.ac	2005-08-26 09:04:11.000000000 +0100
+++ grub2-split/configure.ac	2005-09-09 18:42:58.000000000 +0100
@@ -23,6 +23,7 @@ AC_CANONICAL_HOST
 case "$host_cpu" in
   i[[3456]]86) host_cpu=3Di386 ;;
   powerpc) ;;
+  arm) ;;
   sparc64) ;;
   *) AC_MSG_ERROR([unsupported CPU type]) ;;
 esac
@@ -30,6 +31,7 @@ esac
 case "$host_cpu"-"$host_vendor" in
   i386-*) host_vendor=3Dpc ;;
   powerpc-*) host_vendor=3Dieee1275 ;;
+  arm-*) host_vendor=3DRISC_OS ;;
   sparc64-*) host_vendor=3Dieee1275 ;;
   *) AC_MSG_ERROR([unsupported machine type]) ;;
 esac
@@ -64,6 +66,23 @@ if test "x$default_CFLAGS" =3D xyes; then
     tmp_CFLAGS=3D"$tmp_CFLAGS -O2 -fno-strength-reduce -fno-unroll-loops"
   fi
=20
+  # C99.
+  AC_CACHE_CHECK([whether -std=3Dgnu99 works], c99_flag, [
+    CFLAGS=3D-std=3Dgnu99
+    AC_TRY_COMPILE(, , c99_flag=3Dyes, c99_flag=3Dno)
+  ])
+  if test "x$c99_flag" =3D xyes; then
+    tmp_CFLAGS=3D"$tmp_CFLAGS -std=3Dgnu99"
+  fi
+
+  AC_CACHE_CHECK([whether -fstd=3Dgnu9x works], c9x_flag, [
+    CFLAGS=3D-fstd=3Dgnu9x
+    AC_TRY_COMPILE(, , c9x_flag=3Dyes, c9x_flag=3Dno)
+  ])
+  if test "x$c9x_flag" =3D xyes; then
+    tmp_CFLAGS=3D"$tmp_CFLAGS -fstd=3Dgnu9x"
+  fi
+
   # Force no alignment to save space on i386.
   if test "x$host_cpu" =3D xi386; then
     AC_CACHE_CHECK([whether -falign-loops works], [falign_loop_flag], [
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/disk/arm/RISC_OS/filecore-asm.S grub2-split/di=
sk/arm/RISC_OS/filecore-asm.S
=2D-- grub2-submitted/disk/arm/RISC_OS/filecore-asm.S	1970-01-01 01:00:00.0=
00000000 +0100
+++ grub2-split/disk/arm/RISC_OS/filecore-asm.S	2005-09-09 17:19:39.0000000=
00 +0100
@@ -0,0 +1,113 @@
+/* filecore-asm.S - Native RISC OS disk support */
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2004,2005  Free Software Foundation, Inc.
+ *
+ *  This program is free software; you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation; either version 2 of the License, or
+ *  (at your option) any later version.
+ *
+ *  This program is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with this program; if not, write to the Free Software
+ *  Foundation, Inc., 675 Mass Ave, Cambridge, MA 02139, USA.
+ */
+
+#include <grub/symbol.h>
+#include <grub/arm/RISC_OS/swis.h>
+=09
+FUNCTION(grub_RISC_OS_filecore_iterate)
+        stmfd   sp!, {r4, r5, r6, r7, r8, lr}
+        ldr     ip, =3Dgrub_RISC_OS_filecore_base
+        ldr     r7, [ip]
+        mov     r6, r0
+        mov     r1, #0
+        mov     r2, #0
+1:	mov     r0, #12
+2:      swi	X(OS_Module)
+	movvs	r0, #0
+        ldmvsfd	sp!, {r4, r5, r6, r7, r8, pc}
+        teq     r3, r7
+        bne     2b
+	teq	r4, #0
+	beq	2b
+	stmfd	sp!, {r1, r2}
+	ldr	r8, [r4]
+	swi	FileCore_Drives
+	mov	r0, r6
+	mov	r3, r5
+	bl	grub_RISC_OS_filecore_iterate2
+	teq	r0, #0
+	ldmfd	sp!, {r1, r2}
+	beq	1b
+        ldmfd	sp!, {r4, r5, r6, r7, r8, pc}
+=09
+FUNCTION(grub_RISC_OS_filecore_discop64)
+	stmfd	sp!, {r4, r5, r8, lr}
+	mov	r4, r0
+	ldr	r5, [sp, #20]
+	ldr	r8, [sp, #16]
+	swi	X(FileCore_DiscOp64)
+	b	1f
+
+FUNCTION(grub_RISC_OS_filecore_discop)
+	stmfd	sp!, {r4, r5, r8, lr}
+	mov	r4, r0
+	ldr	r8, [sp, #16]
+	swi	X(FileCore_DiscOp)
+	b	1f
+
+FUNCTION(grub_RISC_OS_filecore_sectorop)
+	stmfd	sp!, {r4, r5, r8, lr}
+	mov	r4, r0
+	ldr	r8, [sp, #16]
+	swi	X(FileCore_SectorOp)
+1:	movvc	r0, #0
+	ldmfd	sp!, {r4, r5, r8, pc}
+=09
+filecore:
+	.asciz	"FileCore"
+	.align
+=09
+FUNCTION(grub_RISC_OS_filecore_get_base)
+	stmfd	sp!, {r4, r5, lr}
+	mov	r0, #18
+	adr	r1, filecore
+	swi	X(OS_Module)
+	movvs	r0, #0
+	movvc	r0, r3
+	ldmfd	sp!, {r4, r5, pc}
+=09
+FUNCTION(grub_RISC_OS_get_private_word)
+	stmfd	sp!, {r4, r5, lr}
+	mov	r1, r0
+	mov	r0, #18
+	swi	X(OS_Module)
+	movvc	r0, r4
+	movvs	r0, #0
+	ldmfd	sp!, {r4, r5, pc}
+=09
+FUNCTION(grub_RISC_OS_filecore_get_flags)
+	mov	ip, r8
+	mov	r8, #0
+	mov	r0, #6
+	swi	X(FileCore_MiscOp)
+	mov	r8, ip
+	ldrvc	r0, [r0]
+	movvs	r0, #0
+	mov	pc, lr
+=09
+FUNCTION(grub_RISC_OS_get_disc_record)
+	add	r2, r2, #48
+	stmfd	sp!, {r2, r8, lr}
+	mov	r8, r0
+	mov	r0, sp
+	swi	X(FileCore_DescribeDisc)
+	movvc	r0, #0
+	ldmfd	sp!, {r2, r8, pc}
+
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/disk/arm/RISC_OS/filecore.c grub2-split/disk/a=
rm/RISC_OS/filecore.c
=2D-- grub2-submitted/disk/arm/RISC_OS/filecore.c	1970-01-01 01:00:00.00000=
0000 +0100
+++ grub2-split/disk/arm/RISC_OS/filecore.c	2005-09-09 17:19:39.000000000 +=
0100
@@ -0,0 +1,288 @@
+/* filecore.c - Native RISC OS disk support */
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2004,2005  Free Software Foundation, Inc.
+ *
+ *  This program is free software; you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation; either version 2 of the License, or
+ *  (at your option) any later version.
+ *
+ *  This program is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with this program; if not, write to the Free Software
+ *  Foundation, Inc., 675 Mass Ave, Cambridge, MA 02139, USA.
+ */
+
+#include <grub/arm/RISC_OS/filecore.h>
+#include <grub/arm/RISC_OS/misc.h>
+
+#include <grub/disk.h>
+#include <grub/mm.h>
+#include <grub/misc.h>
+#include <grub/dl.h>
+
+#define FILECORE_USES_SECTORS (1 << 9)	// PRM 5a-263
+
+struct grub_RISC_OS_discop64_address
+{
+  int drive;
+  grub_uint64_t byte;
+};
+
+
+
+
+extern grub_RISC_OS_error_t
+grub_RISC_OS_filecore_discop64 (unsigned long size,
+				int direction,
+				struct grub_RISC_OS_discop64_address
+				*address, void *buffer,
+				void *private_word,
+				struct grub_RISC_OS_disc_record *disc_record);
+
+extern grub_RISC_OS_error_t
+grub_RISC_OS_filecore_discop (unsigned long size,
+			      int direction,
+			      unsigned long address,
+			      void *buffer, void *private_word);
+
+extern grub_RISC_OS_error_t
+grub_RISC_OS_filecore_sectorop (unsigned long size,
+				int direction,
+				unsigned long address,
+				void *buffer, void *private_word);
+
+extern int grub_RISC_OS_filecore_iterate (int (*hook) (const char *name));
+
+extern int grub_RISC_OS_filecore_iterate2 (int (*hook) (const char *name),
+					   int floppies, int harddiscs,
+					   const char *fs_name);
+
+extern grub_RISC_OS_error_t
+grub_RISC_OS_get_disc_record (void *pw,
+			      struct grub_RISC_OS_disc_record *, int drive);
+
+
+extern grub_uint32_t grub_RISC_OS_filecore_get_flags (void *pw);
+extern void **grub_RISC_OS_get_private_word (const char *);
+extern void *grub_RISC_OS_filecore_get_base (void);
+extern void grub_RISC_OS_filecore_init (void);
+
+void *grub_RISC_OS_filecore_base;
+
+static int use_discop64;
+static grub_dl_t my_mod;
+
+static grub_err_t
+filecore_open (const char *name, struct grub_disk *disk)
+{
+  grub_dprintf ("filecore", "open name=3D%s\n", name);
+
+  grub_RISC_OS_error_t error;
+  grub_RISC_OS_filecore_data *data;
+  char *module_name =3D __builtin_alloca (grub_strlen (name) + 10);
+  char *p =3D grub_stpcpy (module_name, "FileCore%");
+
+  data =3D grub_malloc (sizeof (*data));
+  if (!data)
+    return grub_errno;
+
+  data->name =3D grub_strdup (name);
+  if (!data->name)
+    goto fail1;
+
+  while (*name && *name !=3D ':')
+    *p++ =3D *name++;
+  *p =3D 0;
+
+  while (*name =3D=3D ':')
+    ++name;
+  if (*name < '0' || *name > '9')
+    {
+      grub_errno =3D grub_error (GRUB_ERR_UNKNOWN_DEVICE, "parse error");
+      goto fail;
+    }
+  data->drive =3D *name - '0';;
+
+  grub_dprintf ("filecore", "before get private word\n");
+  disk->has_partitions =3D data->drive >=3D 4
+    || grub_memcmp (data->name, "ADFS:", 5);
+  data->private_word =3D *grub_RISC_OS_get_private_word (module_name);
+  if (!data->private_word)
+    {
+      grub_error(GRUB_ERR_UNKNOWN_DEVICE, "Not a filecore disk");
+      goto fail;
+    }
+
+  grub_dprintf ("filecore", "before get flags\n");
+  data->flags =3D grub_RISC_OS_filecore_get_flags (data->private_word);
+  disk->data =3D data;
+
+  grub_dprintf ("filecore", "before get disc record\n");
+  grub_memset (&data->disc_record, 0,
+	       sizeof (struct grub_RISC_OS_disc_record));
+  error =3D
+    grub_RISC_OS_get_disc_record (data->private_word, &data->disc_record,
+				  data->drive);
+  if (error)
+    {
+      grub_RISC_OS_error_convert (error, GRUB_ERR_UNKNOWN_DEVICE);
+      goto fail;
+    }
+
+  disk->total_sectors =3D
+    ((((grub_uint64_t) data->disc_record.disc_size2) << 32) | data->
+     disc_record.disc_size) >> data->disc_record.log2secsize;
+  disk->id =3D (unsigned) (data->private_word) * 2 + data->drive;
+
+  grub_dl_ref (my_mod);
+  grub_dprintf ("filecore", "open succesful\n");
+  return GRUB_ERR_NONE;
+
+fail:
+  grub_free (data->name);
+fail1:
+  grub_free (data);
+  return grub_errno;
+}
+
+static void
+filecore_close (grub_disk_t disk)
+{
+  grub_free (((grub_RISC_OS_filecore_data *) disk->data)->name);
+  grub_free (disk->data);
+  grub_dl_unref (my_mod);
+}
+
+int
+grub_RISC_OS_filecore_iterate2 (int (*hook) (const char *name), int floppi=
es,
+				int harddiscs, const char *fs_name)
+{
+  // FIXME: Support RISC OS 5?
+  grub_dprintf ("filecore", "iterate2 fs_name=3D%s\n", fs_name);
+
+  if (grub_strcmp (fs_name, "Base") =3D=3D 0)
+    return 0;
+  char *name =3D __builtin_alloca (grub_strlen (fs_name) + 80);
+  char *num =3D grub_stpcpy (name, fs_name);
+  num[0] =3D ':';
+  num[1] =3D ':';
+  num[3] =3D 0;
+  for (int i =3D 0; i < floppies; ++i)
+    {
+      num[2] =3D '0' + i;
+      int r =3D hook (name);
+      if (r)
+	return r;
+    }
+  for (int i =3D 0; i < harddiscs; ++i)
+    {
+      num[2] =3D '4' + i;
+      int r =3D hook (name);
+      if (r)
+	return r;
+    }
+  return 0;
+}
+
+static grub_err_t
+filecore_access (grub_disk_t disk, unsigned long sector, unsigned long siz=
e,
+		 void *buf, unsigned direction, grub_err_t errno)
+{
+  grub_dprintf ("filecore", "access\n");
+  grub_RISC_OS_filecore_data *data =3D disk->data;
+  grub_uint8_t log2secsize =3D data->disc_record.log2secsize;
+  size <<=3D log2secsize;
+  unsigned r1 =3D direction | ((unsigned) &data->disc_record << 6);
+  grub_RISC_OS_error_t e;
+
+  if (use_discop64 && sector < (0x8000000000000000ULL >> (log2secsize - 1)=
))
+    {
+      struct grub_RISC_OS_discop64_address address;
+      address.drive =3D data->drive;
+      address.byte =3D ((grub_uint64_t) sector) << log2secsize;
+      e =3D grub_RISC_OS_filecore_discop64 (size,
+					  direction, &address, buf,
+					  data->private_word,
+					  &data->disc_record);
+    }
+
+
+  else if (data->flags & FILECORE_USES_SECTORS && sector < 0x20000000U)
+    {
+      e =3D grub_RISC_OS_filecore_sectorop (size,
+					  r1,
+					  sector | (data->drive << 29),
+					  buf, data->private_word);
+
+    }
+  else if (sector < (0x20000000U >> log2secsize))
+    {
+      e =3D grub_RISC_OS_filecore_discop (size,
+					r1,
+					(sector << log2secsize)
+					| (data->drive << 29),
+					buf, data->private_word);
+
+    }
+  else
+    {
+      return grub_error (errno,
+			 "sector number %d too large for avaiable APIs",
+			 sector);
+    }
+
+  if (e)
+    return grub_RISC_OS_error_convert (e, errno);
+
+  return GRUB_ERR_NONE;
+}
+
+static grub_err_t
+filecore_read (grub_disk_t disk, unsigned long sector, unsigned long size,
+	       char *buf)
+{
+  return filecore_access (disk, sector, size, buf, 1, GRUB_ERR_READ_ERROR);
+}
+
+static grub_err_t
+filecore_write (grub_disk_t disk, unsigned long sector, unsigned long size,
+		const char *buf)
+{
+  return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
+		     "Writing to filecore discs disabled - edit disk/arm/RISC_OS/filecor=
e.c to enable.");
+  // filecore_access(disk, sector, size, (void *)buf, 2, GRUB_ERR_WRITE_ER=
ROR);
+}
+
+
+
+static struct grub_disk_dev filecore_driver =3D {
+  .name =3D "FileCore",
+  .id =3D GRUB_DISK_DEVICE_FILECORE_ID,
+  .iterate =3D grub_RISC_OS_filecore_iterate,
+  .open =3D filecore_open,
+  .close =3D filecore_close,
+  .read =3D filecore_read,
+  .write =3D filecore_write,
+  .next =3D 0
+};
+
+
+
+GRUB_MOD_INIT
+{
+  my_mod =3D mod;
+  grub_RISC_OS_filecore_base =3D grub_RISC_OS_filecore_get_base ();
+  use_discop64 =3D grub_RISC_OS_get_swi_number ("FileCore_DiscOp64");
+  grub_disk_dev_register (&filecore_driver);
+}
+
+GRUB_MOD_FINI
+{
+  grub_disk_dev_unregister (&filecore_driver);
+}
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/fs/arm/RISC_OS/hostfs-asm.S grub2-split/fs/arm=
/RISC_OS/hostfs-asm.S
=2D-- grub2-submitted/fs/arm/RISC_OS/hostfs-asm.S	1970-01-01 01:00:00.00000=
0000 +0100
+++ grub2-split/fs/arm/RISC_OS/hostfs-asm.S	2005-09-09 17:19:39.000000000 +=
0100
@@ -0,0 +1,39 @@
+/* hostfs-asm.S - Native RISC OS filesystem support */
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2004,2005  Free Software Foundation, Inc.
+ *
+ *  This program is free software; you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation; either version 2 of the License, or
+ *  (at your option) any later version.
+ *
+ *  This program is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with this program; if not, write to the Free Software
+ *  Foundation, Inc., 675 Mass Ave, Cambridge, MA 02139, USA.
+ */
+
+#include <grub/symbol.h>
+#include <grub/arm/RISC_OS/swis.h>
+
+FUNCTION(grub_RISC_OS_host_read_dir_entries)
+	stmfd	sp!, {r4-r6, lr}
+	mov	ip, a4
+	mov	r5, a3
+	mov	r2, a1
+	mov	r0, #10
+	mov	r3, #100
+	ldr	r4, [ip]
+	mov	r6, #0
+	swi	X(OS_GBPB)
+	movvc	r0, #0
+	str	r4, [ip]
+	ldr	ip, [sp, #16]
+	str	r3, [ip]
+	ldmfd	sp!, {r4-r6, pc}
+=09
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/fs/arm/RISC_OS/hostfs.c grub2-split/fs/arm/RIS=
C_OS/hostfs.c
=2D-- grub2-submitted/fs/arm/RISC_OS/hostfs.c	1970-01-01 01:00:00.000000000=
 +0100
+++ grub2-split/fs/arm/RISC_OS/hostfs.c	2005-09-09 17:19:39.000000000 +0100
@@ -0,0 +1,304 @@
+/* hostfs.c - Native RISC OS filesystem support */
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2004,2005  Free Software Foundation, Inc.
+ *
+ *  This program is free software; you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation; either version 2 of the License, or
+ *  (at your option) any later version.
+ *
+ *  This program is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with this program; if not, write to the Free Software
+ *  Foundation, Inc., 675 Mass Ave, Cambridge, MA 02139, USA.
+ */
+
+#include <grub/file.h>
+#include <grub/arm/RISC_OS/filecore.h>
+#include <grub/disk.h>
+#include <grub/mm.h>
+#include <grub/misc.h>
+#include <grub/arm/RISC_OS/misc.h>
+
+
+extern grub_RISC_OS_error_t
+grub_RISC_OS_host_read_dir_entries (void *buffer, char *dir,
+				    int buffer_size, int *pointer,
+				    int *count);
+
+static char *
+convert_path (grub_device_t device, const char *src)
+{
+  const char *dname;
+  int dname_len;
+  char *hname, *dst;
+
+  grub_dprintf("hostfs", "GRUB: %s\n", src);
+
+  if (device->disk->dev->id =3D=3D GRUB_DISK_DEVICE_FILECORE_ID)
+    {
+      dname =3D ((grub_RISC_OS_filecore_data *) device->disk->data)->name;
+      dname_len =3D grub_strlen (dname) + 4;
+    }
+  else if (device->disk->dev->id =3D=3D GRUB_DISK_DEVICE_HOSTFS_ID)
+    {
+      dname =3D 0;
+      dname_len =3D 1;
+    }
+  else
+    {
+      grub_error (GRUB_ERR_BAD_FS, "Not a filecore disc");
+      return 0;
+    }
+
+  hname =3D grub_malloc (dname_len + grub_strlen (src));
+  if (!hname)
+    return 0;
+
+  dst =3D hname;
+
+  /* If disk name provided begin with "<disc_name>.$" */
+  if (dname)
+    {
+      dst =3D grub_stpcpy (dst, dname);
+      *dst++ =3D '.';
+      *dst++ =3D '$';
+    }
+
+  while (1)
+    {
+
+      /* Read next non-"/" character. */
+      while (*src =3D=3D '/')
+	src++;
+
+      /* Test for end of filename. */
+      if (*src =3D=3D 0)
+	break;
+
+      /* Test for current directory "." */
+      if (src[0] =3D=3D '.' && (src[1] =3D=3D '/' || !src[1]))
+	{
+	  src +=3D 2;
+	  continue;
+	}
+
+      /* Test for parent directory ".." */
+      if (src[0] =3D=3D '.' && src[1] =3D=3D '.' && (src[2] =3D=3D '/' || =
!src[2]))
+	{
+	  *dst++ =3D '^';
+	  *dst++ =3D '.';
+	  continue;
+	}
+
+      /* Copy filename compment, dropping everything after ",". */
+      while (*src && *src !=3D '/' && *src !=3D ',')
+	{
+	  char c =3D *src++;
+
+	  /* Convert "." to "/". */
+	  if (c =3D=3D '.')
+	    c =3D '/';
+
+	  *dst++ =3D c;
+	}
+
+      /* Skip to next componment. */
+      while (*src && *src !=3D '/')
+	src++;
+      *dst++ =3D '.';
+    }
+
+  /* If path empty, use current directory ("@"). */
+  if (dst =3D=3D hname)
+    *dst++ =3D '@';
+  else
+    dst--;
+
+  *dst =3D 0;
+  grub_dprintf("hostfs", "RISC OS: %s\n", hname);
+  return hname;
+}
+
+static grub_err_t
+host_open (struct grub_file *file, const char *gname)
+{
+  grub_RISC_OS_FILE *fp;
+
+  char *hname =3D convert_path (file->device, gname);
+  if (!hname)
+    return grub_errno;
+
+  fp =3D grub_RISC_OS_fopen (hname, "rb");
+  if (!fp)
+    return grub_RISC_OS_clib_error (GRUB_ERR_FILE_OPEN_ERROR);
+
+  if (grub_RISC_OS_fseek (fp, 0, SEEK_END))
+    {
+      grub_err_t err =3D grub_RISC_OS_clib_error (GRUB_ERR_FILE_OPEN_ERROR=
);
+      grub_RISC_OS_fclose (fp);
+      return err;
+    }
+  file->data =3D fp;
+  file->size =3D grub_RISC_OS_ftell (fp);
+  return GRUB_ERR_NONE;
+}
+
+static grub_err_t
+host_close (struct grub_file *file)
+{
+  if (grub_RISC_OS_fclose (file->data))
+    return grub_RISC_OS_clib_error (GRUB_ERR_FILE_CLOSE_ERROR);
+
+  return GRUB_ERR_NONE;
+}
+
+static grub_ssize_t
+host_read (grub_file_t file, char *buf, grub_ssize_t len)
+{
+  if (grub_RISC_OS_fseek (file->data, file->offset, SEEK_SET))
+    {
+      grub_RISC_OS_clib_error (GRUB_ERR_FILE_READ_ERROR);
+      return 0;
+    }
+
+  grub_RISC_OS_clib_errno =3D 0;
+  grub_ssize_t read =3D grub_RISC_OS_fread (buf, 1, len, file->data);
+
+  if (grub_RISC_OS_clib_errno)
+    grub_RISC_OS_clib_error (GRUB_ERR_FILE_READ_ERROR);
+  return read;
+}
+
+struct dirent
+{
+  unsigned load, exec, length;
+  int attributes, type;
+  char name[];
+};
+
+static grub_err_t
+host_dir (grub_device_t device, const char *gname,
+	  int (*hook) (const char *filename, int dir))
+{
+  char *hname, buffer[1024];
+  grub_RISC_OS_error_t err;
+  int count, pointer =3D 0;
+  hname =3D convert_path (device, gname);
+  if (!hname)
+    return grub_errno;
+
+  while (pointer !=3D -1)
+    {
+      err =3D
+	grub_RISC_OS_host_read_dir_entries (buffer, hname, sizeof (buffer),
+					    &pointer, &count);
+      if (err)
+	{
+	  grub_free (hname);
+	  return grub_RISC_OS_error_convert (err, GRUB_ERR_DIR_READ_ERROR);
+	}
+      for (char *i =3D buffer; count; --count)
+	{
+	  struct dirent *d =3D (struct dirent *) i;
+	  i =3D d->name;
+	  do
+	    {
+	      if (*i =3D=3D '/')
+		*i =3D '.';
+	    }
+	  while (*i++);
+	  i =3D (char *) grub_align (4, (grub_addr_t) i);
+
+	  if (hook (d->name, d->type >> 1))
+	    goto out;
+	}
+    }
+out:
+  grub_free (hname);
+  return GRUB_ERR_NONE;
+}
+
+static grub_err_t
+host_label (grub_device_t device, char **label)
+{
+  return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
+		     "Sorry, not implemented yet");
+}
+
+static struct grub_fs grub_host_fs =3D {
+  .name =3D "RISC OS host",
+  .dir =3D host_dir,
+  .open =3D host_open,
+  .read =3D host_read,
+  .close =3D host_close,
+  .label =3D host_label,
+  .next =3D 0
+};
+
+
+static grub_err_t
+dummy_open (const char *name, struct grub_disk *disk)
+{
+  if (grub_memcmp (name, "host", 4) !=3D 0)
+    return grub_error (GRUB_ERR_UNKNOWN_DEVICE, "Not hostfs");
+  disk->total_sectors =3D 2880;
+  return GRUB_ERR_NONE;
+}
+
+static void
+dummy_close (grub_disk_t disk)
+{
+  (void) disk;
+  return;
+}
+
+static grub_err_t
+dummy_read (grub_disk_t disk, unsigned long sector, unsigned long size,
+	    char *buf)
+{
+  (void) disk;
+  (void) sector;
+  grub_memset (buf, 0, size * 512);
+  return GRUB_ERR_NONE;
+}
+
+static grub_err_t
+dummy_write (grub_disk_t disk, unsigned long sector, unsigned long size,
+	     const char *buf)
+{
+  (void) disk;
+  (void) sector;
+  (void) size;
+  (void) buf;
+  return GRUB_ERR_NONE;
+}
+
+static int
+dummy_iterate (int (*hook) (const char *name))
+{
+  return hook ("host");
+}
+
+struct grub_disk_dev dummy_driver =3D {
+  .name =3D "FileSwitch",
+  .id =3D GRUB_DISK_DEVICE_HOSTFS_ID,
+  .iterate =3D dummy_iterate,
+  .open =3D dummy_open,
+  .close =3D dummy_close,
+  .read =3D dummy_read,
+  .write =3D dummy_write,
+  .next =3D 0
+};
+
+void
+grub_RISC_OS_host_fs_init (void)
+{
+  grub_disk_dev_register (&dummy_driver);
+  grub_fs_register (&grub_host_fs);
+}
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/genmk.rb grub2-split/genmk.rb
=2D-- grub2-submitted/genmk.rb	2005-08-07 22:05:41.000000000 +0100
+++ grub2-split/genmk.rb	2005-09-09 17:19:39.000000000 +0100
@@ -141,8 +141,8 @@ UNDSYMFILES +=3D #{undsym}
 " + objs.collect_with_index do |obj, i|
       src =3D sources[i]
       fake_obj =3D File.basename(src).suffix('o')
=2D      command =3D 'cmd-' + fake_obj.suffix('lst')
=2D      fs =3D 'fs-' + fake_obj.suffix('lst')
+      command =3D 'cmd-' + obj.suffix('lst')
+      fs =3D 'fs-' + obj.suffix('lst')
       dep =3D deps[i]
       flag =3D if /\.c$/ =3D~ src then 'CFLAGS' else 'ASFLAGS' end
       dir =3D File.dirname(src)
@@ -314,7 +314,7 @@ while l =3D gets
   unless cont
     s.gsub!(/\\\n/, ' ')
    =20
=2D    if /^([a-zA-Z0-9_]+)\s*=3D\s*(.*?)\s*$/ =3D~ s
+    if /^([a-zA-Z0-9_]+)\s*\+?=3D\s*(.*?)\s*$/ =3D~ s
       var, args =3D $1, $2
=20
       if var =3D~ /^([a-zA-Z0-9_]+)_([A-Z]+)$/
@@ -367,14 +367,3 @@ while l =3D gets
  =20
 end
=20
=2Dputs "CLEANFILES +=3D moddep.lst command.lst fs.lst"
=2Dputs "pkgdata_DATA +=3D moddep.lst command.lst fs.lst"
=2Dputs "moddep.lst: $(DEFSYMFILES) $(UNDSYMFILES) genmoddep"
=2Dputs "	cat $(DEFSYMFILES) /dev/null | ./genmoddep $(UNDSYMFILES) > $@ \\"
=2Dputs "	  || (rm -f $@; exit 1)"
=2Dputs ""
=2Dputs "command.lst: $(COMMANDFILES)"
=2Dputs "	cat $^ /dev/null | sort > $@"
=2Dputs ""
=2Dputs "fs.lst: $(FSFILES)"
=2Dputs "	cat $^ /dev/null | sort > $@"
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/include/grub/arm/libgcc.h grub2-split/include/=
grub/arm/libgcc.h
=2D-- grub2-submitted/include/grub/arm/libgcc.h	1970-01-01 01:00:00.0000000=
00 +0100
+++ grub2-split/include/grub/arm/libgcc.h	2005-09-09 17:19:39.000000000 +01=
00
@@ -0,0 +1,30 @@
+/* libgcc.h - libgcc */
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2004  Free Software Foundation, Inc.
+ *
+ *  This program is free software; you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation; either version 2 of the License, or
+ *  (at your option) any later version.
+ *
+ *  This program is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with this program; if not, write to the Free Software
+ *  Foundation, Inc., 675 Mass Ave, Cambridge, MA 02139, USA.
+ */
+
+#include <grub/symbol.h>
+
+extern void EXPORT_FUNC (__clear_cache) (void *start, void *end);
+
+extern int EXPORT_VAR (__udivsi3);
+extern int EXPORT_VAR (__umodsi3);
+extern int EXPORT_VAR (__divsi3);
+extern int EXPORT_VAR (__modsi3);
+extern int EXPORT_VAR (__ashldi3);
+extern int EXPORT_VAR (__lshrdi3);
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/include/grub/arm/RISC_OS/console.h grub2-split=
/include/grub/arm/RISC_OS/console.h
=2D-- grub2-submitted/include/grub/arm/RISC_OS/console.h	1970-01-01 01:00:0=
0.000000000 +0100
+++ grub2-split/include/grub/arm/RISC_OS/console.h	2005-09-09 17:19:39.0000=
00000 +0100
@@ -0,0 +1,56 @@
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2002, 2004, 2005  Free Software Foundation, Inc.
+ *
+ *  This program is free software; you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation; either version 2 of the License, or
+ *  (at your option) any later version.
+ *
+ *  This program is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with this program; if not, write to the Free Software
+ *  Foundation, Inc., 675 Mass Ave, Cambridge, MA 02139, USA.
+ */
+
+#ifndef GRUB_CONSOLE_MACHINE_HEADER
+#define GRUB_CONSOLE_MACHINE_HEADER	1
+
+/* Define scan codes.  */
+#define GRUB_CONSOLE_KEY_LEFT		0x4B00
+#define GRUB_CONSOLE_KEY_RIGHT		0x4D00
+#define GRUB_CONSOLE_KEY_UP		0x4800
+#define GRUB_CONSOLE_KEY_DOWN		0x5000
+#define GRUB_CONSOLE_KEY_IC		0x5200
+#define GRUB_CONSOLE_KEY_DC		0x5300
+#define GRUB_CONSOLE_KEY_BACKSPACE	0x0008
+#define GRUB_CONSOLE_KEY_HOME		0x4700
+#define GRUB_CONSOLE_KEY_END		0x4F00
+#define GRUB_CONSOLE_KEY_NPAGE		0x4900
+#define GRUB_CONSOLE_KEY_PPAGE		0x5100
+
+#ifndef ASM_FILE
+
+#include <grub/types.h>
+#include <grub/symbol.h>
+#include <grub/term.h>
+
+/* These are global to share code between C and asm.  */
+void grub_console_real_putchar (int c);
+int EXPORT_FUNC (grub_console_checkkey) (void);
+int EXPORT_FUNC (grub_console_getkey) (void);
+grub_uint16_t grub_console_getxy (void);
+int grub_console_get_and_set_cursor_key_state (int);
+int grub_console_convert (int c);
+extern grub_uint16_t grub_console_getwh (void);
+
+/* Initialize the console system.  */
+void grub_console_initialise (void);
+int grub_console_in_taskwindow (void);
+#endif
+
+#endif /* ! GRUB_CONSOLE_MACHINE_HEADER */
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/include/grub/arm/RISC_OS/filecore.h grub2-spli=
t/include/grub/arm/RISC_OS/filecore.h
=2D-- grub2-submitted/include/grub/arm/RISC_OS/filecore.h	1970-01-01 01:00:=
00.000000000 +0100
+++ grub2-split/include/grub/arm/RISC_OS/filecore.h	2005-09-09 17:19:39.000=
000000 +0100
@@ -0,0 +1,75 @@
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2004,2005  Free Software Foundation, Inc.
+ *
+ *  GRUB is free software; you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation; either version 2 of the License, or
+ *  (at your option) any later version.
+ *
+ *  This program is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with GRUB; if not, write to the Free Software
+ *  Foundation, Inc., 675 Mass Ave, Cambridge, MA 02139, USA.
+ */
+
+#ifndef GRUB_MACHINE_FILECORE_HEADER
+#define GRUB_MACHINE_FILECORE_HEADER	1
+
+#include <grub/types.h>
+#include <grub/err.h>
+#include <grub/arm/RISC_OS/misc.h>
+
+struct grub_RISC_OS_disc_record
+{
+  grub_uint8_t log2secsize;
+  grub_uint8_t secspertrack;
+  grub_uint8_t heads;
+  grub_uint8_t density;
+  grub_uint8_t idlen;
+  grub_uint8_t log2bpmb;
+  grub_uint8_t skew;
+  grub_uint8_t bootoption;
+  grub_uint8_t lowsector;	// In bits 0-5, flags in bits 6 and 7.
+  grub_uint8_t nzones;
+  grub_uint16_t zone_spare;
+  grub_uint32_t root_address;
+  grub_uint32_t disc_size;	// Disc size in bytes.
+  grub_uint16_t cycle_id;
+  char disc_name[10];
+  grub_uint32_t disctype;	// Yes, it is 32 bits!
+  grub_uint32_t disc_size2;	// Most significant part of the disc size.
+  grub_uint8_t share_size;
+  grub_uint8_t big_flag;
+  grub_uint8_t reserved[22];
+};
+
+typedef struct
+{
+  void *private_word;
+  grub_uint32_t flags;
+  struct grub_RISC_OS_disc_record disc_record;
+  char *name;
+  grub_uint8_t drive;
+} grub_RISC_OS_filecore_data;
+
+#if 0
+typedef struct
+{
+  unsigned flags;
+  unsigned fs_number;
+  const char *fs_name;
+  unsigned other[3];
+} descriptor_block;
+#endif
+
+extern void grub_RISC_OS_host_fs_init (void);
+
+
+extern void *grub_RISC_OS_filecore_base;
+
+#endif /* ! GRUB_MACHINE_FILECORE_HEADER */
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/include/grub/arm/RISC_OS/misc.h grub2-split/in=
clude/grub/arm/RISC_OS/misc.h
=2D-- grub2-submitted/include/grub/arm/RISC_OS/misc.h	1970-01-01 01:00:00.0=
00000000 +0100
+++ grub2-split/include/grub/arm/RISC_OS/misc.h	2005-09-09 17:19:39.0000000=
00 +0100
@@ -0,0 +1,80 @@
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2004,2005  Free Software Foundation, Inc.
+ *
+ *  GRUB is free software; you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation; either version 2 of the License, or
+ *  (at your option) any later version.
+ *
+ *  This program is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with GRUB; if not, write to the Free Software
+ *  Foundation, Inc., 675 Mass Ave, Cambridge, MA 02139, USA.
+ */
+
+#ifndef GRUB_MISC_MACHINE_HEADER
+#define GRUB_MISC_MACHINE_HEADER	1
+
+#include <grub/types.h>
+#include <grub/err.h>
+#include <grub/symbol.h>
+//#include <grub/memory.h>
+
+typedef struct grub_RISC_OS_error
+{
+  unsigned number;
+  char message[];
+} *grub_RISC_OS_error_t;
+
+/* Number of last RISC OS error passed to grub_RISC_OS_error_convert */
+extern unsigned EXPORT_VAR (grub_RISC_OS_errno);
+
+/* ISO C */
+typedef struct
+{
+  int pad[9];
+} grub_RISC_OS_FILE;
+
+#define SEEK_SET 0
+#define SEEK_END 2
+
+extern unsigned EXPORT_VAR (grub_RISC_OS_clib_errno);
+
+/* ISO C functions */
+grub_RISC_OS_FILE *grub_RISC_OS_fopen (const char *path, const char *mode);
+int grub_RISC_OS_fclose (grub_RISC_OS_FILE * fp);
+int grub_RISC_OS_fseek (grub_RISC_OS_FILE * stream, long offset, int whenc=
e);
+grub_ssize_t grub_RISC_OS_fread (void *ptr, grub_ssize_t size,
+				 grub_ssize_t nmemb,
+				 grub_RISC_OS_FILE * stream);
+long grub_RISC_OS_ftell (grub_RISC_OS_FILE * stream);
+void *grub_RISC_OS_malloc (grub_size_t size);
+void *grub_RISC_OS_realloc (void *ptr, grub_size_t size);
+void grub_RISC_OS_free (void *ptr);
+void *EXPORT_FUNC (grub_RISC_OS_system) (const char *);
+
+/* SharedCLibrary functions */
+grub_RISC_OS_error_t *EXPORT_FUNC (grub_RISC_OS_kernel_setenv) (const char
+								*name,
+								const char
+								*value);
+
+grub_err_t EXPORT_FUNC (grub_RISC_OS_error_convert) (grub_RISC_OS_error_t,
+						     grub_err_t);
+grub_err_t
+EXPORT_FUNC (grub_RISC_OS_error_convert_zero) (grub_RISC_OS_error_t,
+					       grub_err_t);
+grub_err_t EXPORT_FUNC (grub_RISC_OS_clib_error) (grub_err_t);
+grub_RISC_OS_error_t grub_RISC_OS_kernel_last_oserror (void);
+
+int EXPORT_FUNC (grub_RISC_OS_get_swi_number) (const char *);
+
+extern unsigned grub_RISC_OS_version, grub_RISC_OS_81C710_present;
+extern const char *grub_RISC_OS_dealer;
+
+#endif /* ! GRUB_MISC_MACHINE_HEADER */
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/include/grub/arm/RISC_OS/swis.h grub2-split/in=
clude/grub/arm/RISC_OS/swis.h
=2D-- grub2-submitted/include/grub/arm/RISC_OS/swis.h	1970-01-01 01:00:00.0=
00000000 +0100
+++ grub2-split/include/grub/arm/RISC_OS/swis.h	2005-09-09 17:19:39.0000000=
00 +0100
@@ -0,0 +1,83 @@
+/* swis.h - RISC OS SWI Numbers */
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2004  Free Software Foundation, Inc.
+ *
+ *  This program is free software; you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation; either version 2 of the License or
+ *  (at your option) any later version.
+ *
+ *  This program is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with this program; if not write to the Free Software
+ *  Foundation Inc. 675 Mass Ave Cambridge MA 02139 USA.
+ */
+
+#ifndef GRUB_MACHINE_SWI_HEADER
+#define GRUB_MACHINE_SWI_HEADER 1
+
+#define X(x) ((x) | 0x20000)
+
+#define Cache_Control 0x280
+#define Cache_Flush 0x284
+#define ColourTrans_ReturnColourNumber 0x40744
+#define FileCore_DescribeDisc 0x40545
+#define FileCore_DiscOp 0x40540
+#define FileCore_DiscOp64 0x4054E
+#define FileCore_Drives 0x40542
+#define FileCore_MiscOp 0x40549
+#define FileCore_SectorOp 0x4054A
+#define Hourglass_Off 0x406C1
+#define Hourglass_On 0x406C0
+#define Hourglass_Smash 0x406C2
+#define OS_Args 0x09
+#define OS_BreakPt 0x17
+#define OS_Byte 0x06
+#define OS_Claim 0x1F
+#define OS_Release 0x20
+#define OS_ChangeDynamicArea 0x2A
+#define OS_ChangeEnvironment 0x40
+#define OS_CLI 0x05
+#define OS_ConvertHex8 0xD4
+#define OS_EnterOS 0x16
+#define OS_Exit 0x11
+#define OS_File 0x08
+#define OS_Find 0x0D
+#define OS_FSControl 0x29
+#define OS_GBPB 0x0C
+#define OS_GenerateError 0x2B
+#define OS_GetEnv 0x10
+#define OS_LeaveOS 0x7C
+#define OS_IntOff 0x14
+#define OS_Memory 0x68
+#define OS_Module 0x1E
+#define OS_ReadArgs 0x49
+#define OS_ReadC 0x04
+#define OS_ReadDynamicArea 0x5C
+#define OS_ReadMonotonicTime 0x42
+#define OS_ReadSysInfo 0x58
+#define OS_ReadUnsigned 0x21
+#define OS_ReadVduVariables 0x31
+#define OS_RemoveCursors 0x36
+#define OS_Reset 0x6A
+#define OS_ServiceCall 0x30
+#define OS_SWINumberFromString 0x39
+#define OS_SynchroniseCodeAreas 0x006E
+#define OS_Write0 0x02
+#define OS_WriteC 0x00
+#define OS_WriteI 0x100
+#define OS_WriteN 0x46
+#define OS_WriteS 0x01
+#define SharedCLibrary_LibInitAPCS_32 0x80683
+#define SharedCLibrary_LibInitAPCS_R 0x80681
+#define TaskWindow_TaskInfo 0x43380
+
+#define Service_PreReset 0x45
+#define ERROR_NO_SUCH_SWI 0x1E6
+
+#endif /* GRUB_MACHINE_SWI_HEADER */
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/include/grub/arm/RISC_OS/time.h grub2-split/in=
clude/grub/arm/RISC_OS/time.h
=2D-- grub2-submitted/include/grub/arm/RISC_OS/time.h	1970-01-01 01:00:00.0=
00000000 +0100
+++ grub2-split/include/grub/arm/RISC_OS/time.h	2005-09-09 17:19:39.0000000=
00 +0100
@@ -0,0 +1,33 @@
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2003, 2004  Free Software Foundation, Inc.
+ *
+ *  This program is free software; you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation; either version 2 of the License, or
+ *  (at your option) any later version.
+ *
+ *  This program is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with this program; if not, write to the Free Software
+ *  Foundation, Inc., 675 Mass Ave, Cambridge, MA 02139, USA.
+ */
+
+#ifndef KERNEL_TIME_HEADER
+#define KERNEL_TIME_HEADER	1
+
+#ifdef GRUB_UTIL
+# include <time.h>
+# define GRUB_TICKS_PER_SECOND	CLOCKS_PER_SEC
+#else
+# define GRUB_TICKS_PER_SECOND	100
+#endif
+
+/* Return the real time in ticks.  */
+grub_uint32_t EXPORT_FUNC (grub_get_rtc) (void);
+
+#endif /* ! KERNEL_TIME_HEADER */
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/include/grub/arm/setjmp.h grub2-split/include/=
grub/arm/setjmp.h
=2D-- grub2-submitted/include/grub/arm/setjmp.h	1970-01-01 01:00:00.0000000=
00 +0100
+++ grub2-split/include/grub/arm/setjmp.h	2005-09-09 17:19:39.000000000 +01=
00
@@ -0,0 +1,25 @@
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2004  Free Software Foundation, Inc.
+ *
+ *  This program is free software; you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation; either version 2 of the License, or
+ *  (at your option) any later version.
+ *
+ *  This program is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with this program; if not, write to the Free Software
+ *  Foundation, Inc., 675 Mass Ave, Cambridge, MA 02139, USA.
+ */
+
+#ifndef GRUB_SETJMP_CPU_HEADER
+#define GRUB_SETJMP_CPU_HEADER	1
+
+typedef unsigned long grub_jmp_buf[10];
+
+#endif /* ! GRUB_SETJMP_CPU_HEADER */
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/include/grub/arm/types.h grub2-split/include/g=
rub/arm/types.h
=2D-- grub2-submitted/include/grub/arm/types.h	1970-01-01 01:00:00.00000000=
0 +0100
+++ grub2-split/include/grub/arm/types.h	2005-09-09 17:19:39.000000000 +0100
@@ -0,0 +1,35 @@
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2002,2004  Free Software Foundation, Inc.
+ *
+ *  GRUB is free software; you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation; either version 2 of the License, or
+ *  (at your option) any later version.
+ *
+ *  This program is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with GRUB; if not, write to the Free Software
+ *  Foundation, Inc., 675 Mass Ave, Cambridge, MA 02139, USA.
+ */
+
+#ifndef GRUB_TYPES_CPU_HEADER
+#define GRUB_TYPES_CPU_HEADER	1
+
+/* The size of void *.  */
+#define GRUB_HOST_SIZEOF_VOID_P	4
+
+/* The size of long.  */
+#define GRUB_HOST_SIZEOF_LONG	4
+
+/* The size of a page. */
+#define GRUB_HOST_PAGE_SIZE (0x1000)
+
+/* ARM is little-endian. (Or big-endian!! - but we don't support that yet)=
 */
+#undef GRUB_HOST_WORDS_BIGENDIAN
+
+#endif /* ! GRUB_TYPES_CPU_HEADER */
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/include/grub/disk.h grub2-split/include/grub/d=
isk.h
=2D-- grub2-submitted/include/grub/disk.h	2005-08-26 09:04:13.000000000 +01=
00
+++ grub2-split/include/grub/disk.h	2005-09-09 17:19:39.000000000 +0100
@@ -31,7 +31,9 @@ enum grub_disk_dev_id
   {
     GRUB_DISK_DEVICE_BIOSDISK_ID,
     GRUB_DISK_DEVICE_OFDISK_ID,
=2D    GRUB_DISK_DEVICE_LOOPBACK_ID
+    GRUB_DISK_DEVICE_LOOPBACK_ID,
+    GRUB_DISK_DEVICE_FILECORE_ID,
+    GRUB_DISK_DEVICE_HOSTFS_ID
   };
=20
 struct grub_disk;
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/include/grub/err.h grub2-split/include/grub/er=
r.h
=2D-- grub2-submitted/include/grub/err.h	2005-08-26 09:04:13.000000000 +0100
+++ grub2-split/include/grub/err.h	2005-09-09 17:19:39.000000000 +0100
@@ -1,7 +1,7 @@
 /* err.h - error numbers and prototypes */
 /*
  *  GRUB  --  GRand Unified Bootloader
=2D *  Copyright (C) 2002,2003,2004  Free Software Foundation, Inc.
+ *  Copyright (C) 2002,2003,2004,2005  Free Software Foundation, Inc.
  *
  *  GRUB is free software; you can redistribute it and/or modify
  *  it under the terms of the GNU General Public License as published by
@@ -51,6 +51,9 @@ typedef enum
     GRUB_ERR_NOT_IMPLEMENTED_YET,
     GRUB_ERR_SYMLINK_LOOP,
     GRUB_ERR_BAD_GZIP_DATA,
+    GRUB_ERR_FILE_CLOSE_ERROR,
+    GRUB_ERR_FILE_OPEN_ERROR,
+    GRUB_ERR_DIR_READ_ERROR,
   }
 grub_err_t;
=20
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/include/grub/misc.h grub2-split/include/grub/m=
isc.h
=2D-- grub2-submitted/include/grub/misc.h	2005-08-26 09:04:13.000000000 +01=
00
+++ grub2-split/include/grub/misc.h	2005-09-09 17:19:39.000000000 +0100
@@ -29,6 +29,7 @@
 #define grub_dprintf(condition, fmt, args...) grub_real_dprintf(__FILE__, =
__LINE__, condition, fmt, ## args);
 /* XXX: If grub_memmove is too slow, we must implement grub_memcpy.  */
 #define grub_memcpy(d,s,n)	grub_memmove ((d), (s), (n))
+#define grub_align(align, val) (((val) + ((align) - 1)) & ~((align) - 1))
=20
 void *EXPORT_FUNC(grub_memmove) (void *dest, const void *src, grub_size_t =
n);
 char *EXPORT_FUNC(grub_strcpy) (char *dest, const char *src);
@@ -40,6 +41,7 @@ char *EXPORT_FUNC(grub_strncat) (char *d
 /* Prototypes for aliases.  */
 void *EXPORT_FUNC(memmove) (void *dest, const void *src, grub_size_t n);
 void *EXPORT_FUNC(memcpy) (void *dest, const void *src, grub_size_t n);
+void *EXPORT_FUNC(memset) (void *s, int c, grub_size_t n);
=20
 int EXPORT_FUNC(grub_memcmp) (const void *s1, const void *s2, grub_size_t =
n);
 int EXPORT_FUNC(grub_strcmp) (const char *s1, const char *s2);
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/include/grub/symbol.h grub2-split/include/grub=
/symbol.h
=2D-- grub2-submitted/include/grub/symbol.h	2004-06-19 14:43:01.000000000 +=
0100
+++ grub2-split/include/grub/symbol.h	2005-09-09 17:19:39.000000000 +0100
@@ -1,6 +1,6 @@
 /*
  *  GRUB  --  GRand Unified Bootloader
=2D *  Copyright (C) 1999,2000,2001,2002  Free Software Foundation, Inc.
+ *  Copyright (C) 1999,2000,2001,2002,2004  Free Software Foundation, Inc.
  *
  *  GRUB is free software; you can redistribute it and/or modify
  *  it under the terms of the GNU General Public License as published by
@@ -29,8 +29,8 @@
 # define EXT_C(sym)	sym
 #endif
=20
=2D#define FUNCTION(x)	.globl EXT_C(x) ; .type EXT_C(x), @function ; EXT_C(=
x):
=2D#define VARIABLE(x)	.globl EXT_C(x) ; .type EXT_C(x), @object ; EXT_C(x):
+#define FUNCTION(x)	.globl EXT_C(x) ; .type EXT_C(x), "function" ; EXT_C(x=
):
+#define VARIABLE(x)	.globl EXT_C(x) ; .type EXT_C(x), "object" ; EXT_C(x):
=20
 /* Mark an exported symbol.  */
 #define EXPORT_FUNC(x)	x
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/kern/arm/aif_header.lds grub2-split/kern/arm/a=
if_header.lds
=2D-- grub2-submitted/kern/arm/aif_header.lds	1970-01-01 01:00:00.000000000=
 +0100
+++ grub2-split/kern/arm/aif_header.lds	2005-09-09 17:19:39.000000000 +0100
@@ -0,0 +1,23 @@
+/* aif_header.lds - Calculate values for AIF header */
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2004 Timothy Baldwin.
+ *
+ *  This program is free software; you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation; either version 2 of the License, or
+ *  (at your option) any later version.
+ *
+ *  This program is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with this program; if not, write to the Free Software
+ *  Foundation, Inc., 675 Mass Ave, Cambridge, MA 02139, USA.
+ */
+
+grub_text_size =3D __data_start - _start;
+grub_data_size =3D _edata - __data_start;
+grub_bss_size =3D _end - _edata;
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/kern/arm/aif_header.S grub2-split/kern/arm/aif=
_header.S
=2D-- grub2-submitted/kern/arm/aif_header.S	1970-01-01 01:00:00.000000000 +=
0100
+++ grub2-split/kern/arm/aif_header.S	2005-09-09 17:19:39.000000000 +0100
@@ -0,0 +1,59 @@
+/* aif_header.S - AIF header */
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2004 Timothy Baldwin.
+ *
+ *  This program is free software; you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation; either version 2 of the License, or
+ *  (at your option) any later version.
+ *
+ *  This program is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  aword with this program; if not, write to the Free Software
+ *  Foundation, Inc., 675 Mass Ave, Cambridge, MA 02139, USA.
+ */
+
+#include <config.h>
+#include <grub/symbol.h>
+
+	.global	_start
+_start:	nop
+	nop
+	bl	zeroinit
+	bl	grub_arm_startup
+lock:	b	lock	@ "Program exit instruction" (never reached)
+	.word	grub_text_size
+dsize:	.word	grub_data_size
+	.word	0	@ Debug data size
+zisize:	.word	grub_bss_size
+	.word	0	@ No Debug data
+	.word	_start
+	.word	0	@ Workspace for self-moving image (not used)
+	.word	32	@ Yes, we work in 32bit PC modes.
+dstart:	.word	__data_start
+	.word	0, 0 	@ Unused
+	nop		@ Initialise debugger (NOT!!)
+=09
+zeroinit:
+	ldr	r0, dstart
+	ldr	r1, dsize
+	add	r0, r0, r1
+	ldr	r4, zisize
+=09
+	@ Zero BSS area
+	mov	r1, #0=09
+1:	str	r1, [r0], #4=09
+	subs	r4, r4, #4
+	bcs	1b
+	mov	pc, lr
+=09
+
+	.ltorg
+	.org	_start + 128
+=09
+	@ Size of appended modules
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/kern/arm/dl.c grub2-split/kern/arm/dl.c
=2D-- grub2-submitted/kern/arm/dl.c	1970-01-01 01:00:00.000000000 +0100
+++ grub2-split/kern/arm/dl.c	2005-09-09 17:19:39.000000000 +0100
@@ -0,0 +1,114 @@
+/* dl.c - arch-dependent part of loadable module support */
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2002,2004,2005  Free Software Foundation, Inc.
+ *
+ *  GRUB is free software; you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation; either version 2 of the License, or
+ *  (at your option) any later version.
+ *
+ *  This program is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with GRUB; if not, write to the Free Software
+ *  Foundation, Inc., 675 Mass Ave, Cambridge, MA 02139, USA.
+ */
+
+#include <grub/dl.h>
+#include <grub/elf.h>
+#include <grub/misc.h>
+#include <grub/err.h>
+
+/* Check if EHDR is a valid ELF header.  */
+grub_err_t
+grub_arch_dl_check_header (void *ehdr)
+{
+  Elf32_Ehdr *e =3D ehdr;
+
+  /* Check the magic numbers.  */
+  if (e->e_ident[EI_CLASS] !=3D ELFCLASS32
+      || e->e_ident[EI_DATA] !=3D ELFDATA2LSB || e->e_machine !=3D EM_ARM)
+    return grub_error (GRUB_ERR_BAD_MODULE,
+		       "invalid arch specific ELF magic");
+
+  return GRUB_ERR_NONE;
+}
+
+/* Relocate symbols.  */
+grub_err_t
+grub_arch_dl_relocate_symbols (grub_dl_t mod, void *ehdr)
+{
+  Elf32_Ehdr *e =3D ehdr;
+  Elf32_Shdr *s;
+  Elf32_Sym *symtab;
+  Elf32_Word entsize;
+  unsigned i;
+
+  /* Find a symbol table.  */
+  for (i =3D 0, s =3D (Elf32_Shdr *) ((char *) e + e->e_shoff);
+       i < e->e_shnum; i++, s =3D (Elf32_Shdr *) ((char *) s + e->e_shents=
ize))
+    if (s->sh_type =3D=3D SHT_SYMTAB)
+      break;
+
+  if (i =3D=3D e->e_shnum)
+    return grub_error (GRUB_ERR_BAD_MODULE, "no symtab found");
+
+  symtab =3D (Elf32_Sym *) ((char *) e + s->sh_offset);
+  entsize =3D s->sh_entsize;
+
+  for (i =3D 0, s =3D (Elf32_Shdr *) ((char *) e + e->e_shoff);
+       i < e->e_shnum; i++, s =3D (Elf32_Shdr *) ((char *) s + e->e_shents=
ize))
+    if (s->sh_type =3D=3D SHT_REL)
+      {
+	grub_dl_segment_t seg;
+
+	/* Find the target segment.  */
+	for (seg =3D mod->segment; seg; seg =3D seg->next)
+	  if (seg->section =3D=3D s->sh_info)
+	    break;
+
+	if (seg)
+	  {
+	    Elf32_Rel *rel, *max;
+
+	    for (rel =3D (Elf32_Rel *) ((char *) e + s->sh_offset),
+		 max =3D rel + s->sh_size / s->sh_entsize; rel < max; rel++)
+	      {
+		Elf32_Word *addr;
+		Elf32_Sym *sym;
+
+		if (seg->size < rel->r_offset)
+		  return grub_error (GRUB_ERR_BAD_MODULE,
+				     "reloc offset is out of the segment");
+
+		addr =3D (Elf32_Word *) ((char *) seg->addr + rel->r_offset);
+		sym =3D (Elf32_Sym *) ((char *) symtab
+				     + entsize * ELF32_R_SYM (rel->r_info));
+
+		switch (ELF32_R_TYPE (rel->r_info))
+		  {
+		  case R_ARM_ABS32:
+		    *addr +=3D sym->st_value;
+		    break;
+
+		  case R_ARM_PC24:
+		    *addr =3D
+		      (*addr & 0xFF000000) |
+		      ((*addr +
+			((sym->st_value -
+			  ((Elf32_Word) addr)) >> 2)) & 0x00FFFFFF);
+		    break;
+		  default:
+		    return grub_error (GRUB_ERR_BAD_MODULE,
+				       "unsupported reloc type");
+		  }
+	      }
+	  }
+      }
+
+  return GRUB_ERR_NONE;
+}
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/kern/arm/RISC_OS/init.c grub2-split/kern/arm/R=
ISC_OS/init.c
=2D-- grub2-submitted/kern/arm/RISC_OS/init.c	1970-01-01 01:00:00.000000000=
 +0100
+++ grub2-split/kern/arm/RISC_OS/init.c	2005-09-09 17:19:39.000000000 +0100
@@ -0,0 +1,103 @@
+/* init.c - RISC OS Initialisation */
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2004,2005  Free Software Foundation, Inc.
+ *
+ *  This program is free software; you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation; either version 2 of the License, or
+ *  (at your option) any later version.
+ *
+ *  This program is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with this program; if not, write to the Free Software
+ *  Foundation, Inc., 675 Mass Ave, Cambridge, MA 02139, USA.
+ */
+
+#include <grub/kernel.h>
+#include <grub/mm.h>
+#include <grub/misc.h>
+#include <grub/machine/console.h>
+#include <grub/env.h>
+#include <grub/arm/RISC_OS/filecore.h>
+#include <grub/arm/RISC_OS/misc.h>
+
+extern const char *grub_RISC_OS_kernel_command_string (void);
+
+static unsigned grub_arm_linux_sysid;
+static const char *grub_machine_type_name;
+
+extern unsigned grub_arm_machine_serial_number[2];
+
+
+static inline void
+new_init (void)
+{
+  /* RISC OS version >=3D 3.5 */
+
+  if (grub_RISC_OS_dealer
+      && grub_strcmp (grub_RISC_OS_dealer, "Riscstation") =3D=3D 0)
+    {
+      grub_arm_linux_sysid =3D 46;
+      grub_machine_type_name =3D "RiscStation";
+    }
+  else
+    {
+      grub_arm_linux_sysid =3D 1;
+      grub_machine_type_name =3D "RiscPC";
+    }
+
+  /* FIXME: Identify Bush Internet TV */
+  /* FIXME: Identify Iynoix PC */
+
+}
+
+static inline void
+old_init (void)
+{
+  /* RISC OS version < 3.5 */
+
+  if (grub_RISC_OS_81C710_present)
+    {
+      grub_arm_linux_sysid =3D 11;
+      grub_machine_type_name =3D "A5000";
+    }
+  else
+    {
+      grub_arm_linux_sysid =3D 10;
+      grub_machine_type_name =3D "Archimedes";
+    }
+}
+
+
+void
+grub_machine_init ()
+{
+  grub_console_initialise ();
+  grub_env_set ("prefix", "(host)/<Grub$Dir>");
+  grub_RISC_OS_host_fs_init ();
+
+  if (grub_RISC_OS_version < 0xA5)
+    old_init ();
+  else
+    new_init ();
+
+  char buf[20];
+
+  grub_sprintf (buf, "%d", grub_arm_linux_sysid);
+  grub_env_set ("grub_arm_linux_sysid", buf);
+
+  /* Fixme - use long long? */
+  grub_sprintf (buf, "0x%08x", grub_arm_machine_serial_number[0]);
+  grub_env_set ("grub_arm_machine_serial_number_lo", buf);
+
+  grub_sprintf (buf, "0x%08x", grub_arm_machine_serial_number[1]);
+  grub_env_set ("grub_arm_machine_serial_number_hi", buf);
+
+  grub_env_set ("grub_machine_type_name", grub_machine_type_name);
+
+}
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/kern/arm/RISC_OS/misc.c grub2-split/kern/arm/R=
ISC_OS/misc.c
=2D-- grub2-submitted/kern/arm/RISC_OS/misc.c	1970-01-01 01:00:00.000000000=
 +0100
+++ grub2-split/kern/arm/RISC_OS/misc.c	2005-09-09 17:19:39.000000000 +0100
@@ -0,0 +1,110 @@
+/* misc.h - misc RISC OS bits */
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2004,2005  Free Software Foundation, Inc.
+ *
+ *  This program is free software; you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation; either version 2 of the License or
+ *  (at your option) any later version.
+ *
+ *  This program is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with this program; if not write to the Free Software
+ *  Foundation Inc. 675 Mass Ave Cambridge MA 02139 USA.
+ */
+
+#include <grub/arm/RISC_OS/misc.h>
+#include <grub/misc.h>
+#include <grub/mm.h>
+
+unsigned grub_RISC_OS_errno;
+
+grub_err_t
+grub_RISC_OS_error_convert (grub_RISC_OS_error_t err, grub_err_t n)
+{
+  grub_RISC_OS_errno =3D err->number;
+
+  switch (grub_RISC_OS_errno)
+    {
+    case 0xD6:
+      n =3D GRUB_ERR_FILE_NOT_FOUND;
+      break;
+    case 1052:
+      n =3D GRUB_ERR_BAD_FS;
+      break;
+    default:
+      break;
+    }
+  grub_dprintf ("error_convert RISC OS =3D 0x%x GRUB =3D %d\n", grub_RISC_=
OS_errno, n)
+  return grub_error (n, "%s", err->message);
+}
+
+unsigned
+grub_RISC_OS_error_convert_zero (struct grub_RISC_OS_error *err,
+				 grub_err_t err2)
+{
+  grub_RISC_OS_error_convert (err, err2);
+  return 0;
+}
+
+grub_err_t
+grub_RISC_OS_clib_error (grub_err_t err)
+{
+  return grub_RISC_OS_error_convert (grub_RISC_OS_kernel_last_oserror (),
+				     err);
+}
+
+void *
+grub_memalign (grub_size_t align, grub_size_t size)
+{
+  void **mem =3D grub_RISC_OS_malloc (size + align + sizeof (void *));
+  if (mem =3D=3D 0)
+    {
+      grub_error (GRUB_ERR_OUT_OF_MEMORY, "out of memory");
+      return 0;
+    }
+  void **result =3D (void **) grub_align (align, (unsigned) (mem + 1));
+  result[-1] =3D mem;
+  return result;
+}
+
+void *
+grub_malloc (grub_size_t size)
+{
+  void **result =3D grub_RISC_OS_malloc (size + sizeof (void *));
+  if (result =3D=3D 0)
+    {
+      grub_error (GRUB_ERR_OUT_OF_MEMORY, "out of memory");
+      return 0;
+    }
+  *result =3D result;
+  return result + 1;
+}
+
+void *
+grub_realloc (void *ptr, grub_size_t size)
+{
+  void **ptr2 =3D ptr;
+  void **result =3D
+    grub_RISC_OS_realloc (ptr2 ? ptr2[-1] : 0, size + sizeof (void *));
+  if (result =3D=3D 0)
+    {
+      grub_error (GRUB_ERR_OUT_OF_MEMORY, "out of memory");
+      return 0;
+    }
+  *result =3D result;
+  return result + 1;
+}
+
+void
+grub_free (void *ptr)
+{
+  void **ptr2 =3D ptr;
+  if (ptr2)
+    grub_RISC_OS_free (ptr2[-1]);
+}
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/kern/arm/RISC_OS/startup.S grub2-split/kern/ar=
m/RISC_OS/startup.S
=2D-- grub2-submitted/kern/arm/RISC_OS/startup.S	1970-01-01 01:00:00.000000=
000 +0100
+++ grub2-split/kern/arm/RISC_OS/startup.S	2005-09-09 23:15:16.000000000 +0=
100
@@ -0,0 +1,361 @@
+/* startup.S - RISC OS Initialisation*/
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2004,2005  Free Software Foundation, Inc.
+ *
+ *  This program is free software; you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation; either version 2 of the License, or
+ *  (at your option) any later version.
+ *
+ *  This program is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with this program; if not, write to the Free Software
+ *  Foundation, Inc., 675 Mass Ave, Cambridge, MA 02139, USA.
+ */
+
+#include <config.h>
+#include <grub/symbol.h>
+#include <grub/arm/RISC_OS/swis.h>
+
+
+
+=09
+	.bss
+	VARIABLE(grub_RISC_OS_81C710_present)
+	.space	4
+	VARIABLE(grub_arm_machine_serial_number)
+	.space	8
+	VARIABLE(grub_RISC_OS_version)
+	.space	4
+	VARIABLE(grub_RISC_OS_dealer)
+	.space	4
+	.text
+
+div0:	.word	0
+	.asciz	"Division by zero"
+c_str:	.asciz	"C"
+
+load_library:
+	@ FIXME: Versions? And do we need the floating point emulator?
+	.asciz	"RMEnsure SharedCLibrary 3.75 RMLoad System:Modules.Clib"
+	.align
+=09
+	.global	grub_arm_startup
+grub_arm_startup:
+	swi	X(Hourglass_On)
+
+	adr	r0, load_library
+	swi	OS_CLI
+
+	ldr	r9, =3Dgrub_RISC_OS_81C710_present
+	mov	r0, #129
+	mov	r1, #0
+	mov	r2, #255
+	swi	OS_Byte
+	str	r1, [r9, #12]
+	cmp	r1, #0xA3
+	blo	1f @ Avoid RISC OS 2 OS_ReadSysInfo bug
+=09
+	mov	r0, #9
+	mov	r1, #3
+	swi	X(OS_ReadSysInfo)
+	strvc	r0, [r9, #16]
+=09
+	mov	r0, #7
+	swi	X(OS_ReadSysInfo)
+	stmvcia	r9, {r1, r3, r4}
+	=09
+1:	swi	OS_GetEnv
+	mov	r2, r1 @ r2 <- End of heap
+	adr	r0, stubs
+	ldr	r1, =3D_end @ r1 <- Start of heap
+	mov	r3, #-1 @ Docs say so...
+	movs	r4, #0 @ Likewise
+	mov	r5, #-1 @ Likewise
+	mov	r6, #64 << 16 @ 64K stack
+	teq	pc, pc
+	orreq	r6, r6, #1 @ What is this for? (copied from gccsdk)
+	swi	X(SharedCLibrary_LibInitAPCS_32)
+	bvc	1f @ Branch if no error
+=09
+	@ If error was "No Such SWI" and we are in 26-bit PC mode try APCS R,
+	@ otherwise raise error.
+	teq	pc, pc
+	swieq	OS_GenerateError
+	ldr	r14, [r0]
+	eor	r14, r14, #ERROR_NO_SUCH_SWI & 0xff00
+	teq	r14, #ERROR_NO_SUCH_SWI & 0x00ff
+	swine	OS_GenerateError
+	adr	r0, stubs
+	swi	SharedCLibrary_LibInitAPCS_R
+1:	mov	r4, r0
+	adr	r0, kernel_init_block
+	mov	r3, #0
+	b	grub_RISC_OS_kernel_init
+=09
+stubs:	.word	1
+	.word	kernel_vectors
+	.word	kernel_vectors_end
+	.word	kernel_statics
+	.word	kernel_statics_end
+	.word	2
+	.word	clib_vectors
+	.word	clib_vectors_end
+	.word	clib_statics
+	.word	clib_statics_end
+	.word	-1
+=09
+	.bss
+kernel_vectors:
+	.space	48 * 4
+kernel_vectors_end:
+clib_vectors:
+	.space	183 * 4
+clib_vectors_end:
+
+kernel_statics:
+	.space	0x31C
+kernel_statics_end:
+clib_statics:
+	.space	0xB48
+clib_statics_end:
+
+	.macro	kernel, label, entry
+	.global	grub_RISC_OS_kernel_\label
+	grub_RISC_OS_kernel_\label =3D kernel_vectors + \entry * 4
+	.endm
+=09
+	.macro	clib, label, entry
+	.global	grub_RISC_OS_\label
+	grub_RISC_OS_\label =3D clib_vectors + \entry * 4
+	.endm
+=09
+	kallocExtendsWS =3D kernel_statics + 0x115
+=09
+	.global grub_RISC_OS_clib_errno
+	grub_RISC_OS_clib_errno =3D clib_statics
+=09
+	kernel	init, 0
+	kernel	command_string, 7
+	kernel	system, 22
+	kernel	last_oserror, 21
+	kernel	setenv, 24
+=09
+	clib	malloc, 68
+	clib	free, 67
+	clib	realloc, 69
+	clib	system, 74
+	clib	atexit, 71
+	clib	exit, 72
+	clib	_clib_initialise, 20
+	clib	_clib_main, 18
+	clib	_backtrace, 21
+=09
+	clib	fopen, 87
+	clib	fclose, 85
+	clib	fread, 114
+	clib	fseek, 117
+	clib	fwrite, 115
+	clib	ftell, 119
+=09
+	clib	TrapHandler, 0
+	clib	UncaughtTrapHandler, 1
+	clib	EventHandler, 2
+	clib	UnhandledEventHandler, 3
+=09
+	.text
+=09
+=09
+	.global	system
+	system =3D grub_RISC_OS_system
+=09
+kernel_init_block:
+	.word	0x8000, rts_block, rts_block_end
+
+rts_block:
+	.word	rts_block_end - rts_block
+	.word	0x8000, 0x7FFFFFFC, c_str, c_init, 0
+	.word	grub_RISC_OS_TrapHandler
+	.word	grub_RISC_OS_UncaughtTrapHandler
+	.word	grub_RISC_OS_EventHandler
+	.word	grub_RISC_OS_UnhandledEventHandler
+rts_block_end:
+=09
+
+=09
+c_init:	str	lr, [sp, #-4]!
+	ldr	a1, =3DkallocExtendsWS
+	mov	a2, #1
+	strb	a2, [a1]
+	bl	grub_RISC_OS__clib_initialise
+	adr	a1, c_run
+	teq	a1, a1
+	teq	pc, pc
+	ldmnefd	sp!, {pc}^
+	ldr	pc, [sp], #4
+=09
+c_run:	adr	a1, atexit_wrapper
+	bl	grub_RISC_OS_atexit
+	mov	a1, #17
+	bl	grub_RISC_OS_set_escape_char
+	bl	grub_RISC_OS_kernel_command_string
+	ldr	a2, =3Dgrub_main
+	bl	grub_RISC_OS__clib_main
+FUNCTION(grub_stop)
+	mov	a1, #0
+	b	grub_RISC_OS_exit=09
+
+atexit_wrapper:
+	str	lr, [sp, #-4]!
+	bl	grub_machine_fini
+	mov	a1, #27
+	bl	grub_RISC_OS_set_escape_char
+	swi	X(Hourglass_Off)
+	teq	a1, a1
+	teq	pc, pc
+	ldmnefd	sp!, {pc}^
+	ldr	pc, [sp], #4
+
+	.global	__div0=09
+__div0:	adr	r0, div0
+	swi	OS_GenerateError
+=09
+
+FUNCTION(grub_arch_modules_addr)
+	mov	a1, #0x8000
+FUNCTION(grub_mm_init_region)
+FUNCTION(grub_machine_fini)
+	mov	pc, lr
+
+FUNCTION(grub_RISC_OS_set_escape_char)
+	mov	r1, r0
+	mov	r2, #0
+	mov	r0, #220
+	swi	OS_Byte
+	mov	pc, lr
+=09
+FUNCTION(grub_get_rtc)
+	swi	OS_ReadMonotonicTime
+	mov	pc, lr
+=09
+FUNCTION(grub_RISC_OS__OS_ReadArgs)
+	swi	OS_ReadArgs
+	mov	pc, lr
+
+=09
+	.global	__clear_cache
+__clear_cache:
+	stmfd	sp!, {r0-r2, lr}
+	mov	r2, r1
+	mov	r1, r0
+	mov	r0, #1
+	swi	X(OS_SynchroniseCodeAreas)
+	ldmfd	sp!, {r0-r2, pc}^
+
+FUNCTION(grub_arch_sync_caches)
+	add	r2, r1, r0
+	mov	r1, r0
+	mov	r0, #0
+	swi	X(OS_SynchroniseCodeAreas)
+	mov	pc, lr
+
+FUNCTION(grub_reboot)
+	adr	r0, rc5pc_off
+	swi	X(OS_CLI)
+	swi	OS_EnterOS
+	mov	r0, #23 @ Unmount filesystems
+	swi	OS_FSControl
+	swi	X(OS_Reset)=09
+1:	bvc	1b
+	ldr	r1, [r0]
+	eor	r1, r1, #ERROR_NO_SUCH_SWI & 0xff00
+	teq	r1, #ERROR_NO_SUCH_SWI & 0x00ff
+	swine	OS_GenerateError
+=09
+	@ If above call failed, we are running on an Archimedies.
+	mov	r0, #200
+	mov	r1, #2
+	swi	OS_Byte @ Set Full Reset
+	teqp	pc, #0x08000003 @ SVC Mode with IRQ disabled.
+	mov	r1, #Service_PreReset
+	swi	X(OS_ServiceCall)
+1:	bvs	1b
+	teqp	pc, #0x0C000003 @ SVC Mode with interrupts disabled.
+=09
+	@ Copy word from start of ROM to address 0, then execute it.
+	mov	r0, #0x03800000
+	ldr	r1, [r0]
+	str	r1, [r0, -r0]
+	mov	pc, #0
+=09
+
+	@ Read word from pointer
+FUNCTION(grub_arm_read32)
+	swi	OS_EnterOS
+	ldr	a1, [a1]
+	swi	X(OS_LeaveOS)
+	teqvsp	pc, #0x01000000
+	nop
+	swivs	X(OS_GenerateError)
+	mov	pc, lr=09
+
+#if 0
+grub_RISC_OS_prereset_error:
+	swi	X(OS_WriteS)
+	.asciz	"Error from Service_PreReset:\r\n"
+	.align
+	add	r0, r0, #4
+	swi	X(OS_Write0)
+	swi	X(OS_WriteS)
+	.asciz	"\r\n\nSystem stopped."
+	.align
+1:	swi	X(OS_IntOff)
+	b	1b
+#endif
+
+
+=09
+=09
+FUNCTION(grub_RISC_OS_get_swi_number)
+	mov	r1, a1
+	swi	X(OS_SWINumberFromString)
+	movvs	a1, #0
+	mov	pc, lr
+
+FUNCTION(grub_RISC_OS_save_file)
+	mov	r5, r3
+	mov	r4, r2
+	mov	r2, r1
+	mov	r1, r0
+	mov	r0, #10
+	swi	OS_File
+	mov	pc, lr
+
+FUNCTION(grub_RISC_OS_CLI)
+	@ May be called in SVC mode.
+	mov	ip, lr
+	swi	X(OS_CLI)
+	mov	pc, ip
+
+#if 1
+FUNCTION(grub_ll_print)
+	swi	OS_Write0
+	mov	pc, lr
+#endif
+=09
+
+	.data
+VARIABLE(grub_end_addr)
+	.word	_end
+
+	.bss=09
+//VARIABLE(grub_os_area_addr)
+//VARIABLE(grub_os_area_size)
+VARIABLE(grub_total_module_size)
+	.space	4
+
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/Makefile.in grub2-split/Makefile.in
=2D-- grub2-submitted/Makefile.in	2005-08-26 09:04:10.000000000 +0100
+++ grub2-split/Makefile.in	2005-09-09 17:19:39.000000000 +0100
@@ -71,7 +71,7 @@ LIBLZO =3D @LIBLZO@
=20
 ### General variables.
=20
=2DRMKFILES =3D $(addprefix conf/,i386-pc.rmk powerpc-ieee1275.rmk)
+RMKFILES =3D $(addprefix conf/,common.rmk i386-pc.rmk powerpc-ieee1275.rmk=
 arm-RISC_OS.rmk)
 MKFILES =3D $(patsubst %.rmk,%.mk,$(RMKFILES))
=20
 DATA =3D $(pkgdata_IMAGES) $(pkgdata_MODULES) $(pkgdata_PROGRAMS) \
@@ -100,6 +100,18 @@ include $(srcdir)/conf/$(host_cpu)-$(hos
=20
 ### General targets.
=20
+CLEANFILES +=3D moddep.lst command.lst fs.lst
+pkgdata_DATA +=3D moddep.lst command.lst fs.lst
+moddep.lst: $(DEFSYMFILES) $(UNDSYMFILES) genmoddep
+	cat $(DEFSYMFILES) /dev/null | ./genmoddep $(UNDSYMFILES) > $@ \
+	  || (rm -f $@; exit 1)
+
+command.lst: $(COMMANDFILES)
+	cat $^ /dev/null | sort > $@
+
+fs.lst: $(FSFILES)
+	cat $^ /dev/null | sort > $@
+
 all-local: $(PROGRAMS) $(DATA) $(SCRIPTS) $(MKFILES)
=20
 install: install-local
@@ -241,3 +253,5 @@ config.status: configure
=20
 # Prevent an overflow.
 .NOEXPORT:
+
+.DELETE_ON_ERROR:
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/normal/arm/setjmp.S grub2-split/normal/arm/set=
jmp.S
=2D-- grub2-submitted/normal/arm/setjmp.S	1970-01-01 01:00:00.000000000 +01=
00
+++ grub2-split/normal/arm/setjmp.S	2005-09-09 17:19:39.000000000 +0100
@@ -0,0 +1,33 @@
+/* setjmp.S - setjmp and longjmp */
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2004  Free Software Foundation, Inc.
+ *
+ *  This program is free software; you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation; either version 2 of the License, or
+ *  (at your option) any later version.
+ *
+ *  This program is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  aword with this program; if not, write to the Free Software
+ *  Foundation, Inc., 675 Mass Ave, Cambridge, MA 02139, USA.
+ */
+
+#include <config.h>
+#include <grub/symbol.h>
+=20
+FUNCTION(grub_setjmp)
+	stmia	a1, {v1-v6, sl, fp, sp, lr}
+	mov	a1, #0
+	mov	pc, lr
+=09
+FUNCTION(grub_longjmp)
+	ldmia	a1, {v1-v6, sl, fp, sp, lr}
+	movs	a1, a2
+	moveq	a1, #1
+	mov	pc, lr
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/term/arm/RISC_OS/console-asm.S grub2-split/ter=
m/arm/RISC_OS/console-asm.S
=2D-- grub2-submitted/term/arm/RISC_OS/console-asm.S	1970-01-01 01:00:00.00=
0000000 +0100
+++ grub2-split/term/arm/RISC_OS/console-asm.S	2005-09-09 17:19:39.00000000=
0 +0100
@@ -0,0 +1,82 @@
+/* console-asm.S - RISC OS Console */
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2004 Timothy Baldwin.
+ *
+ *  This program is free software; you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation; either version 2 of the License, or
+ *  (at your option) any later version.
+ *
+ *  This program is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with this program; if not, write to the Free Software
+ *  Foundation, Inc., 675 Mass Ave, Cambridge, MA 02139, USA.
+ */
+
+#include <config.h>
+#include <grub/symbol.h>
+#include <grub/arm/RISC_OS/swis.h>
+
+FUNCTION(grub_console_real_putchar)
+	swi	OS_WriteC
+	mov	pc, lr
+
+FUNCTION(grub_console_getxy)
+	mov	r0, #165
+	swi	OS_Byte
+	orr	r0, r2, r1, lsl #8
+	mov	pc, lr
+
+FUNCTION(grub_console_getkey)
+	swi	X(Hourglass_Smash)
+	swi	OS_ReadC
+	mov	r1, r0
+	swi	X(Hourglass_On)
+	mov	r0, r1
+	b	grub_console_convert
+
+FUNCTION(grub_console_checkkey)
+	swi	X(Hourglass_Smash)
+	mov	r0, #129	@ Read key with time limit
+	mov	r1, #0		@ Timeout low byte
+	mov	r2, #0		@ Timeout high byte ( < 0x80 )
+	swi	OS_Byte
+	teq	r2, #0		@ r2 =3D 0 if key read
+	movne	r1, #-1		@ r1 =3D key if read
+	swi	X(Hourglass_On)
+	mov	r0, r1
+	b	grub_console_convert
+
+FUNCTION(grub_console_get_and_set_cursor_key_state)
+	mov	r1, a1
+	mov	r0, #4
+	swi	OS_Byte
+	mov	a1, r1
+	mov	pc, lr
+
+FUNCTION(grub_console_in_taskwindow)
+	mov	r0, #0
+	swi	X(TaskWindow_TaskInfo)
+	movvs	r0, #0
+	mov	pc, lr
+
+FUNCTION(grub_console_getwh)
+	sub	sp, sp, #20
+	adr	r0, vdu_variables
+	mov	r1, sp
+	swi	OS_ReadVduVariables
+	ldmia	sp!, {a1-a4, ip}
+	sub	a1, a3, a1 @ width  =3D right - left
+	add	a1, a1, #1 @          + 1
+	sub	a2, a2, a4 @ height =3D bottom - top
+	add	a2, a2, #1 @          + 1
+	orr	a1, a2, a1, lsl #8 @ result =3D (width << 8) | height
+	mov	pc, lr
+
+vdu_variables:
+	.word	0x84, 0x85, 0x86, 0x87, -1
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/term/arm/RISC_OS/console.c grub2-split/term/ar=
m/RISC_OS/console.c
=2D-- grub2-submitted/term/arm/RISC_OS/console.c	1970-01-01 01:00:00.000000=
000 +0100
+++ grub2-split/term/arm/RISC_OS/console.c	2005-09-09 17:19:39.000000000 +0=
100
@@ -0,0 +1,193 @@
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2002,2003  Free Software Foundation, Inc.
+ *
+ *  This program is free software; you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation; either version 2 of the License, or
+ *  (at your option) any later version.
+ *
+ *  This program is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with this program; if not, write to the Free Software
+ *  Foundation, Inc., 675 Mass Ave, Cambridge, MA 02139, USA.
+ */
+
+#include <grub/arm/RISC_OS/console.h>
+#include <grub/term.h>
+#include <grub/types.h>
+
+
+static void
+grub_console_putchar (grub_uint32_t c)
+{
+  /* Map some unicode characters to the VGA font, if possible.  */
+  switch (c)
+    {
+    case 0x2190:		/* left arrow */
+      c =3D 0x1b;
+      break;
+    case 0x2191:		/* up arrow */
+      c =3D 0x18;
+      break;
+    case 0x2192:		/* right arrow */
+      c =3D 0x1a;
+      break;
+    case 0x2193:		/* down arrow */
+      c =3D 0x19;
+      break;
+    case 0x2501:		/* horizontal line */
+      c =3D '-';
+      break;
+    case 0x2503:		/* vertical line */
+      c =3D '|';
+      break;
+    case 0x250F:		/* upper-left corner */
+      c =3D '+';
+      break;
+    case 0x2513:		/* upper-right corner */
+      c =3D '+';
+      break;
+    case 0x2517:		/* lower-left corner */
+      c =3D '+';
+      break;
+    case 0x251B:		/* lower-right corner */
+      c =3D '+';
+      break;
+
+    default:
+      //c =3D '?';
+      break;
+
+    }
+  if (c > 0x100)
+    c =3D '?';
+
+  grub_console_real_putchar (c);
+}
+
+static void
+grub_console_gotoxy (grub_uint8_t x, grub_uint8_t y)
+{
+  grub_console_real_putchar (31);
+  grub_console_real_putchar (x);
+  grub_console_real_putchar (y);
+}
+
+static void
+grub_console_cls (void)
+{
+  grub_console_real_putchar (12);
+}
+
+static void
+nulls (void)
+{
+  for (int i =3D 8; i !=3D 0; --i)
+    {
+      grub_console_real_putchar (0);
+    }
+}
+
+static void
+grub_console_setcursor (int on)
+{
+  grub_console_real_putchar (23);
+  grub_console_real_putchar (1);
+  grub_console_real_putchar (on);
+  nulls ();
+}
+
+static grub_term_color_state colourstate;
+
+static void
+grub_console_setcolourstate (grub_term_color_state state)
+{
+  state &=3D 2;
+  if (colourstate =3D=3D state)
+    return;
+  colourstate =3D state;
+  grub_console_real_putchar (23);
+  grub_console_real_putchar (17);
+  grub_console_real_putchar (5);
+  nulls ();
+}
+
+static int old_cursor_key_state;
+
+static grub_err_t
+grub_console_init (void)
+{
+  old_cursor_key_state =3D grub_console_get_and_set_cursor_key_state (1);
+  return GRUB_ERR_NONE;
+}
+
+static grub_err_t
+grub_console_fini (void)
+{
+  grub_console_get_and_set_cursor_key_state (old_cursor_key_state);
+  return GRUB_ERR_NONE;
+}
+
+int
+grub_console_convert (int c)
+{
+  switch (c)
+    {
+    case 135:
+      c =3D GRUB_CONSOLE_KEY_END;
+      break;
+    case 136:
+      c =3D 2;
+      break;
+    case 137:
+      c =3D 6;
+      break;
+    case 138:
+      c =3D 14;
+      break;
+    case 139:
+      c =3D 16;
+      break;
+    }
+  return c;
+}
+
+static grub_ssize_t
+grub_console_getcharwidth (grub_uint32_t c)
+{
+  (void) c;
+  return 1;
+}
+
+static struct grub_term grub_console_term =3D {
+  .name =3D "console",
+  .init =3D grub_console_init,
+  .fini =3D grub_console_fini,
+  .putchar =3D grub_console_putchar,
+  .checkkey =3D grub_console_checkkey,
+  .getkey =3D grub_console_getkey,
+  .getwh =3D grub_console_getwh,
+  .getxy =3D grub_console_getxy,
+  .gotoxy =3D grub_console_gotoxy,
+  .cls =3D grub_console_cls,
+  .setcolorstate =3D grub_console_setcolourstate,
+  .setcolor =3D 0,
+  .setcursor =3D grub_console_setcursor,
+  .flags =3D 0,
+  .next =3D 0,
+  .getcharwidth =3D grub_console_getcharwidth,
+};
+
+void
+grub_console_initialise (void)
+{
+  if (grub_console_in_taskwindow ())
+    grub_console_term.flags =3D GRUB_TERM_DUMB;
+  grub_term_register (&grub_console_term);
+  grub_term_set_current (&grub_console_term);
+}

=20
=2D-=20
Member AFFS, WYLUG, SWP (UK), UAF, RESPECT, StWC
No to software patents!    Victory to the iraqi resistance!

--nextPart13585133.c8ENVWAkOr
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (GNU/Linux)

iD8DBQBDIvS6jXSPyZ9/z+QRAkfqAKC24VfFwzTYvF67W5ktRZ7av0akQwCgzxl1
mihxbfgkAjgTP04AIfVWUmI=
=rtpR
-----END PGP SIGNATURE-----

--nextPart13585133.c8ENVWAkOr--


