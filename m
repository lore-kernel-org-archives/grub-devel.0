Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EtDjj-0002Cj-AF
	for mharc-grub-devel@gnu.org; Sun, 01 Jan 2006 19:39:43 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EtDjg-0002Cb-Nr
	for grub-devel@gnu.org; Sun, 01 Jan 2006 19:39:40 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EtDjf-0002CN-Kk
	for grub-devel@gnu.org; Sun, 01 Jan 2006 19:39:40 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EtDjf-0002CK-Gm
	for grub-devel@gnu.org; Sun, 01 Jan 2006 19:39:39 -0500
Received: from [209.86.89.64] (helo=smtpauth04.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EtDkc-0004eM-Q8
	for grub-devel@gnu.org; Sun, 01 Jan 2006 19:40:39 -0500
Received: from [63.246.184.80] (helo=[192.168.0.100])
	by smtpauth04.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1EtDi4-0000Qd-Em
	for grub-devel@gnu.org; Sun, 01 Jan 2006 19:38:01 -0500
Mime-Version: 1.0 (Apple Message framework v623)
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-Id: <154544dd1923da83d45950b5eeda53e3@penguinppc.org>
Content-Type: multipart/mixed; boundary=Apple-Mail-5--1058709533
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Sun, 1 Jan 2006 18:38:00 -0600
X-Mailer: Apple Mail (2.623)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec7917892f45ece5c17f5341332d51241155350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: [patch] rough Mac OS X loader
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
X-List-Received-Date: Mon, 02 Jan 2006 00:39:40 -0000


--Apple-Mail-5--1058709533
Content-Transfer-Encoding: 7bit
Content-Type: text/plain;
	charset=US-ASCII;
	format=flowed

I've been working on a Mac OS X loader for GRUB. During the usual OS X 
boot process, the firmware loads the BootX bootloader (which is a 
hybrid CHRP script and XCOFF binary), which has a Mach-O loader and 
loads the OS X Mach kernel.

Rather than trying to load and run the Mach kernel directly, I chose to 
focus on the BootX bootloader, since it seems to do a fair amount of 
setup work that I would rather not duplicate in GRUB. Also important: 
if OS X is ever updated (for example, the parameter-passing mechanism 
between BootX and the kernel), we would need to track those changes, 
which is a lot more long-term maintenance.

Unfortunately, BootX attempts to claim all memory from 0 to 96MiB, 
which conflicts with GRUB running in this area. To get around that 
problem, I install a trampoline just above 96MiB which releases all of 
GRUB's memory and jumps into BootX. It's a bit of a hack, and for 
example if the code being copied exceeds some fixed size (currently 
0x200 bytes) things will fail mysteriously. I'm open to suggestions on 
that problem.

I'm afraid I don't know if this code works yet. Because the current 
HFS+ driver doesn't support the HFS wrapper found on all Apple 
filesystems, I can't boot from an HFS+ installation. I've copied BootX 
to a plain HFS partition, and that works somewhat (I expect it fails 
when it cannot find /mach_kernel). I'm relatively optimistic, and I'm 
working on the HFS wrapper support now.

There are a few rough edges still, but if there are no comments I will 
be checking this patch in largely unchanged some day.

-Hollis

--Apple-Mail-5--1058709533
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	x-unix-mode=0644;
	name="macosx.txt"
Content-Disposition: attachment;
	filename=macosx.txt

Index: conf/powerpc-ieee1275.rmk
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
RCS file: /cvsroot/grub/grub2/conf/powerpc-ieee1275.rmk,v
retrieving revision 1.52
diff -u -p -r1.52 powerpc-ieee1275.rmk
--- conf/powerpc-ieee1275.rmk	25 Dec 2005 15:59:50 -0000	1.52
+++ conf/powerpc-ieee1275.rmk	2 Jan 2006 00:34:11 -0000
@@ -9,7 +9,7 @@ COMMON_CFLAGS =3D -ffreestanding -msoft-fl
 MOSTLYCLEANFILES +=3D grubof_symlist.c kernel_syms.lst
 DEFSYMFILES +=3D kernel_syms.lst
=20
-grubof_HEADERS =3D arg.h boot.h device.h disk.h dl.h elf.h env.h err.h =
\
+grubof_HEADERS =3D arg.h boot.h cache.h device.h disk.h dl.h elf.h =
env.h err.h \
 	file.h fs.h kernel.h misc.h mm.h net.h parser.h rescue.h =
symbol.h \
 	term.h types.h powerpc/libgcc.h loader.h \
 	partition.h pc_partition.h ieee1275/ieee1275.h machine/time.h \
@@ -65,7 +65,7 @@ grubof_SOURCES =3D kern/powerpc/ieee1275/c
 	kern/powerpc/ieee1275/init.c term/ieee1275/ofconsole.c 		=
\
 	kern/powerpc/ieee1275/openfw.c disk/ieee1275/ofdisk.c 		=
\
 	kern/parser.c kern/partition.c kern/env.c kern/powerpc/dl.c 	=
\
-	grubof_symlist.c kern/powerpc/cache.S
+	grubof_symlist.c kern/powerpc/cache.S kern/powerpc/misc.S
 grubof_HEADERS =3D grub/powerpc/ieee1275/ieee1275.h
 grubof_CFLAGS =3D $(COMMON_CFLAGS)
 grubof_ASFLAGS =3D $(COMMON_ASFLAGS)
@@ -84,6 +84,8 @@ grub_install_SOURCES =3D util/powerpc/ieee
 pkgdata_MODULES =3D halt.mod \
 	_linux.mod \
 	linux.mod \
+	_macosx.mod \
+	macosx.mod \
 	normal.mod \
 	reboot.mod \
 	suspend.mod
@@ -117,4 +119,12 @@ reboot_mod_CFLAGS =3D $(COMMON_CFLAGS)
 halt_mod_SOURCES =3D commands/ieee1275/halt.c
 halt_mod_CFLAGS =3D $(COMMON_CFLAGS)
=20
+# For _macosx.mod.
+_macosx_mod_SOURCES =3D loader/powerpc/ieee1275/macosx.c
+_macosx_mod_CFLAGS =3D $(COMMON_CFLAGS)
+
+# For macosx.mod.
+macosx_mod_SOURCES =3D loader/powerpc/ieee1275/macosx_normal.c
+macosx_mod_CFLAGS =3D $(COMMON_CFLAGS)
+
 include $(srcdir)/conf/common.mk
Index: include/grub/xcoff.h
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
RCS file: include/grub/xcoff.h
diff -N include/grub/xcoff.h
--- /dev/null	1 Jan 1970 00:00:00 -0000
+++ include/grub/xcoff.h	2 Jan 2006 00:34:11 -0000
@@ -0,0 +1,90 @@
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2005  Free Software Foundation, Inc.
+ *
+ *  GRUB is free software; you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published =
by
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
+/* See =
http://www16.boulder.ibm.com/pseries/en_US/files/aixfiles/XCOFF.htm */
+
+#ifndef GRUB_XCOFF_HEADER
+#define GRUB_XCOFF_HEADER	1
+
+#include <grub/types.h>
+
+struct xcoff_func_desc
+{
+  grub_uint32_t address;
+  grub_uint32_t toc;
+};
+
+struct xcoff_filehdr
+{
+  grub_uint16_t f_magic;
+  grub_uint16_t f_nscns;
+  grub_uint32_t f_timdat;
+  grub_uint32_t f_symptr;
+  grub_uint32_t f_nsyms;
+  grub_uint16_t f_opthdr;
+  grub_uint16_t f_flags;
+};
+
+#define XCOFF32_MAGIC 0x01df
+
+struct xcoff_auxhdr
+{
+  grub_uint16_t o_mflag;
+  grub_uint16_t o_vstamp;
+  grub_uint32_t o_tsize;
+  grub_uint32_t o_dsize;
+  grub_uint32_t o_bsize;
+  grub_uint32_t o_entry;
+  grub_uint32_t o_text_start;
+  grub_uint32_t o_data_start;
+  grub_uint32_t o_toc;
+  grub_uint16_t o_snentry;
+  grub_uint16_t o_sntext;
+  grub_uint16_t o_sndata;
+  grub_uint16_t o_sntoc;
+  grub_uint16_t o_snloader;
+  grub_uint16_t o_snbss;
+  grub_uint16_t o_algntext;
+  grub_uint16_t o_algndata;
+  grub_uint16_t o_modtype;
+  grub_uint8_t o_cpuflag;
+  grub_uint8_t o_cputype;
+  grub_uint32_t o_maxstack;
+  grub_uint32_t o_maxdata;
+  grub_uint32_t o_debugger;
+  char o_resv2[8];
+};
+
+#define XCOFF_MFLAGS_PAGEALIGNED 0x010b
+
+struct xcoff_scnhdr
+{
+  char s_name[8];
+  grub_uint32_t s_paddr;
+  grub_uint32_t s_vaddr;
+  grub_uint32_t s_size;
+  grub_uint32_t s_scnptr;
+  grub_uint32_t s_relptr;
+  grub_uint32_t s_lnnoptr;
+  grub_uint16_t s_nreloc;
+  grub_uint16_t s_nlnno;
+  grub_uint16_t s_flags;
+};
+
+#endif
Index: include/grub/powerpc/ieee1275/kernel.h
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
RCS file: /cvsroot/grub/grub2/include/grub/powerpc/ieee1275/kernel.h,v
retrieving revision 1.3
diff -u -p -r1.3 kernel.h
--- include/grub/powerpc/ieee1275/kernel.h	3 Aug 2005 22:53:50 =
-0000	1.3
+++ include/grub/powerpc/ieee1275/kernel.h	2 Jan 2006 00:34:11 =
-0000
@@ -26,6 +26,9 @@ void EXPORT_FUNC (abort) (void);
 void EXPORT_FUNC (grub_reboot) (void);
 void EXPORT_FUNC (grub_halt) (void);
=20
+void EXPORT_FUNC (grub_jump) (unsigned long text, unsigned long stack,
+			      unsigned long arg1, unsigned long arg2);
+
 /* Where grub-mkimage places the core modules in memory.  */
 #define GRUB_IEEE1275_MODULE_BASE 0x00300000
=20
Index: include/grub/powerpc/ieee1275/loader.h
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
RCS file: /cvsroot/grub/grub2/include/grub/powerpc/ieee1275/loader.h,v
retrieving revision 1.4
diff -u -p -r1.4 loader.h
--- include/grub/powerpc/ieee1275/loader.h	31 Jan 2005 21:44:35 =
-0000	1.4
+++ include/grub/powerpc/ieee1275/loader.h	2 Jan 2006 00:34:11 =
-0000
@@ -24,6 +24,7 @@
    loader.  */
 void grub_rescue_cmd_linux (int argc, char *argv[]);
 void grub_rescue_cmd_initrd (int argc, char *argv[]);
+void grub_rescue_cmd_macosx (int argc, char *argv[]);
=20
 void grub_linux_init (void);
 void grub_linux_fini (void);
Index: kern/powerpc/misc.S
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
RCS file: kern/powerpc/misc.S
diff -N kern/powerpc/misc.S
--- /dev/null	1 Jan 1970 00:00:00 -0000
+++ kern/powerpc/misc.S	2 Jan 2006 00:34:11 -0000
@@ -0,0 +1,30 @@
+/* misc.S - Miscellaneous assembly routines.  */
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2005  Free Software Foundation, Inc.
+ *
+ *  This program is free software; you can redistribute it and/or =
modify
+ *  it under the terms of the GNU General Public License as published =
by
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
+	.text
+
+	/* Jump to a function and switch to a new stack.  */
+	.globl grub_jump
+grub_jump:
+	mtctr 3
+	mr 1, 4
+	mr 3, 5
+	mr 4, 6
+	bctr
Index: loader/powerpc/ieee1275/macosx.c
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
RCS file: loader/powerpc/ieee1275/macosx.c
diff -N loader/powerpc/ieee1275/macosx.c
--- /dev/null	1 Jan 1970 00:00:00 -0000
+++ loader/powerpc/ieee1275/macosx.c	2 Jan 2006 00:34:11 -0000
@@ -0,0 +1,324 @@
+/* macosx.c - boot Mac OS X */
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2005  Free Software Foundation, Inc.
+ *
+ *  This program is free software; you can redistribute it and/or =
modify
+ *  it under the terms of the GNU General Public License as published =
by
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
+/* BootX, the Mac OS X bootloader, is an XCOFF executable with a CHRP =
script
+ * prepended to it.  We skip the script and load the XCOFF file.  */
+
+#include <grub/xcoff.h>
+#include <grub/loader.h>
+#include <grub/dl.h>
+#include <grub/mm.h>
+#include <grub/rescue.h>
+#include <grub/misc.h>
+#include <grub/cache.h>
+#include <grub/ieee1275/ieee1275.h>
+
+#define MAX_XCOFF_POS (8<<10) /* Search first 8 KiB.  */
+#define READ_SIZE 512
+#define END_STRING "</CHRP-BOOT>\n=04"
+
+#define GRUB_MACOSX_CHAIN_AREA    0x06000000
+#define GRUB_MACOSX_RELEASE_AREA  0x06000200
+#define GRUB_MACOSX_STACK_AREA    0x06000400
+
+static grub_dl_t my_mod;
+
+static int loaded;
+static grub_addr_t macosx_entry;
+
+
+static grub_err_t
+grub_macosx_boot (void)
+{
+  grub_dprintf ("loader", "entry point: 0x%x\n", macosx_entry);
+  grub_dprintf ("loader", "jumping to Mac OS X...\n");
+
+  /* Call the trampoline to boot the kernel.  */
+  grub_jump (GRUB_MACOSX_CHAIN_AREA, GRUB_MACOSX_STACK_AREA + 0x200,
+	     macosx_entry, GRUB_MACOSX_RELEASE_AREA);
+
+  return GRUB_ERR_NONE;
+}
+
+static grub_err_t
+grub_macosx_release_mem (void)
+{
+  /* XXX write me */
+#if 0
+  if (macosx_addr && grub_ieee1275_release (macosx_addr, macosx_size))
+    return grub_error (GRUB_ERR_OUT_OF_MEMORY, "Can not release =
memory");
+
+  macosx_addr =3D 0;
+#endif
+
+  return GRUB_ERR_NONE;
+}
+
+static grub_err_t
+grub_macosx_unload (void)
+{
+  grub_err_t err;
+
+  err =3D grub_macosx_release_mem ();
+  grub_dl_unref (my_mod);
+
+  loaded =3D 0;
+
+  return err;
+}
+
+static grub_err_t
+grub_xcoff_load_section (grub_file_t file, grub_off_t xcoff_pos,
+			 struct xcoff_scnhdr *scnhdr)
+{
+  int rc;
+
+  grub_dprintf ("loader", "section %.8s:\n", scnhdr->s_name);
+  grub_dprintf ("loader", "  paddr 0x%08x\n", scnhdr->s_paddr);
+  grub_dprintf ("loader", "  vaddr 0x%08x\n", scnhdr->s_vaddr);
+  grub_dprintf ("loader", "  size 0x%x\n", scnhdr->s_size);
+  grub_dprintf ("loader", "  scnptr 0x%x\n", scnhdr->s_scnptr);
+  grub_dprintf ("loader", "  flags 0x%x\n", scnhdr->s_flags);
+
+  rc =3D grub_claimmap (scnhdr->s_paddr, scnhdr->s_size);
+  if (rc =3D=3D -1)
+    return grub_error (GRUB_ERR_OUT_OF_MEMORY, "could not claim 0x%x",
+		       scnhdr->s_paddr);
+
+  if (scnhdr->s_scnptr)
+    {
+      grub_file_seek (file, xcoff_pos + scnhdr->s_scnptr);
+
+      if (grub_file_read (file, (void *)scnhdr->s_paddr, =
scnhdr->s_size)
+	  !=3D (grub_ssize_t)scnhdr->s_size)
+	return grub_error (GRUB_ERR_READ_ERROR,
+			   "could not load section %.8s\n",
+			   scnhdr->s_name);
+      grub_arch_sync_caches ((void *) scnhdr->s_paddr, scnhdr->s_size);
+    }
+  else
+    /* BSS.  */
+    grub_memset ((void *) scnhdr->s_paddr, 0, scnhdr->s_size);
+
+  return 0;
+}
+
+static grub_err_t
+grub_xcoff_load_file (grub_file_t file, grub_off_t xcoff_pos)
+{
+  struct xcoff_filehdr _filehdr;
+  struct xcoff_auxhdr _auxhdr;
+  struct xcoff_filehdr *filehdr =3D &_filehdr;
+  struct xcoff_auxhdr *auxhdr =3D &_auxhdr;
+  struct xcoff_scnhdr *scnhdrs;
+  struct xcoff_func_desc *desc;
+  int scnhdr_bytes;
+  int i;
+
+  /* Read the file header.  */
+  if (grub_file_read (file, (void *)filehdr, sizeof (struct =
xcoff_filehdr))
+      !=3D sizeof (struct xcoff_filehdr))
+    {
+      grub_error (GRUB_ERR_READ_ERROR, "could not read the XCOFF file =
header");
+      goto out;
+    }
+
+  if (filehdr->f_magic !=3D XCOFF32_MAGIC)
+    {
+      grub_error (GRUB_ERR_BAD_FILE_TYPE, "bad XCOFF magic: 0x%x",
+		  filehdr->f_magic);
+      goto out;
+    }
+
+  grub_dprintf ("loader", "number of sections: %d\n", =
filehdr->f_nscns);
+  grub_dprintf ("loader", "flags: 0x%x\n", filehdr->f_flags);
+
+  /* Read the auxiliary header.  */
+  if (filehdr->f_opthdr !=3D sizeof (struct xcoff_auxhdr))
+    {
+      grub_error (GRUB_ERR_BAD_FILE_TYPE, "missing auxiliary header");
+      goto out;
+    }
+
+  if (grub_file_read (file, (void *)auxhdr, sizeof (struct =
xcoff_auxhdr))
+      !=3D sizeof (struct xcoff_auxhdr))
+    return grub_error (GRUB_ERR_READ_ERROR,
+		       "could not read the XCOFF auxiliary header");
+
+  if (auxhdr->o_mflag !=3D XCOFF_MFLAGS_PAGEALIGNED)
+    return grub_error (GRUB_ERR_BAD_FILE_TYPE,
+		       "unknown auxiliary header flags: 0x%x\n",
+		       auxhdr->o_mflag);
+
+  /* Load all section headers.  */
+  scnhdr_bytes =3D filehdr->f_nscns * sizeof (struct xcoff_scnhdr);
+  scnhdrs =3D grub_malloc (scnhdr_bytes);
+  if (! scnhdrs)
+    return grub_errno;
+
+  if (grub_file_read (file, (void *)scnhdrs, scnhdr_bytes) !=3D =
scnhdr_bytes)
+    return grub_error (GRUB_ERR_READ_ERROR,
+		       "could not read XCOFF section headers");
+
+  for (i =3D 0; i < filehdr->f_nscns; i++)
+    {
+      if (grub_xcoff_load_section (file, xcoff_pos, scnhdrs + i))
+	break;
+    }
+
+  /* Find the entry point.  */
+  desc =3D (struct xcoff_func_desc *)auxhdr->o_entry;
+  macosx_entry =3D desc->address;
+  grub_dprintf ("loader", "entry point 0x%08x\n", macosx_entry);
+
+ out:
+  return grub_errno;
+}
+
+/* Find NULL-terminated `needle' in non-terminated `haystack'.  */
+static void *
+grub_memstr (void *haystack, int len, char *needle)
+{
+  char *ptr =3D haystack;
+  int needle_len =3D grub_strlen (needle);
+  int i;
+
+  for (i =3D 0; i < len - needle_len; i++)
+    {
+      if (0 =3D=3D grub_memcmp (ptr + i, needle, needle_len))
+	return ptr + i;
+    }
+
+  return 0;
+}
+
+/* grub_chain_trampoline is copied somewhere other than its link =
address
+ * and executes after all other code has been blown away. In order to =
call
+ * other functions from here, they must have been copied into a safe =
place and
+ * their addresses passed as parameters. */
+typedef void (*kernel_entry_t) (unsigned long, unsigned long, int (void =
*));
+typedef int (*release_t) (grub_addr_t addr, grub_size_t size);
+static void
+grub_chain_trampoline (kernel_entry_t entry, release_t release)
+{
+  release (0x00003000, 0x06000000 - 0x3000);
+  entry (0, 0, grub_ieee1275_entry_fn);
+}
+
+static int
+grub_macosx_install_trampoline (void)
+{
+  int rc;
+
+  /* XXX don't use magic numbers here */
+  rc =3D grub_claimmap (GRUB_MACOSX_CHAIN_AREA, 0x200);
+  rc |=3D grub_claimmap (GRUB_MACOSX_RELEASE_AREA, 0x200);
+  rc |=3D grub_claimmap (GRUB_MACOSX_STACK_AREA, 0x200);
+  if (rc)
+    return rc;
+
+  grub_memcpy ((void *) GRUB_MACOSX_CHAIN_AREA, grub_chain_trampoline, =
0x200);
+  grub_arch_sync_caches ((void *) GRUB_MACOSX_CHAIN_AREA, 0x200);
+  grub_memcpy ((void *) GRUB_MACOSX_RELEASE_AREA, =
grub_ieee1275_release, 0x200);
+  grub_arch_sync_caches ((void *) GRUB_MACOSX_RELEASE_AREA, 0x200);
+}
+
+void
+grub_rescue_cmd_macosx (int argc, char *argv[])
+{
+  static char _buf[READ_SIZE];
+  char *buf =3D _buf;
+  grub_file_t file =3D 0;
+  grub_off_t pos =3D 0;
+  grub_ssize_t bytes_read;
+
+  grub_dl_ref (my_mod);
+
+  if (argc =3D=3D 0)
+    {
+      grub_error (GRUB_ERR_BAD_ARGUMENT, "no kernel specified");
+      goto out;
+    }
+
+  file =3D grub_file_open (argv[0]);
+  if (! file)
+    goto out;
+
+  /* Search for the end of the script to find the XCOFF header.  */
+  while (pos < MAX_XCOFF_POS) {
+    char *match;
+
+    bytes_read =3D grub_file_read (file, buf, READ_SIZE);
+    if (bytes_read < 0)
+      goto out;
+
+    match =3D grub_memstr (buf, bytes_read, END_STRING);
+    if (match)
+      {
+	pos +=3D (int) (match - buf) + grub_strlen (END_STRING);
+	grub_dprintf ("loader", "XCOFF header at file offset 0x%x\n", =
pos);
+	grub_file_seek (file, pos);
+	break;
+      }
+
+    pos +=3D READ_SIZE;
+  }
+
+  if (pos < MAX_XCOFF_POS)
+    {
+      /* Install the trampoline we need to jump through.  */
+      if (grub_macosx_install_trampoline ())
+	{
+	  grub_error (GRUB_ERR_OUT_OF_RANGE, "Failed to install =
trampoline.\n");
+	  goto out;
+	}
+      /* Load the XCOFF.  */
+      grub_xcoff_load_file (file, pos);
+    }
+
+ out:
+
+  if (file)
+    grub_file_close (file);
+
+  if (grub_errno !=3D GRUB_ERR_NONE)
+    {
+      grub_macosx_release_mem ();
+      grub_dl_unref (my_mod);
+      loaded =3D 0;
+      return;
+    }
+
+  grub_loader_set (grub_macosx_boot, grub_macosx_unload);
+  loaded =3D 1;
+}
+
+=0C
+GRUB_MOD_INIT (macosx)
+{
+  grub_rescue_register_command ("macosx", grub_rescue_cmd_macosx,
+				"load BootX, the Mac OS X bootloader");
+  my_mod =3D mod;
+}
+
+GRUB_MOD_FINI (macosx)
+{
+  grub_rescue_unregister_command ("macosx");
+}
Index: loader/powerpc/ieee1275/macosx_normal.c
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
RCS file: loader/powerpc/ieee1275/macosx_normal.c
diff -N loader/powerpc/ieee1275/macosx_normal.c
--- /dev/null	1 Jan 1970 00:00:00 -0000
+++ loader/powerpc/ieee1275/macosx_normal.c	2 Jan 2006 00:34:11 =
-0000
@@ -0,0 +1,49 @@
+/* macosx_normal.c - boot Mac OS X */
+/*
+ *  GRUB  --  Preliminary Universal Programming Architecture for GRUB
+ *  Copyright (C) 2005  Free Software Foundation, Inc.
+ *
+ *  This program is free software; you can redistribute it and/or =
modify
+ *  it under the terms of the GNU General Public License as published =
by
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
+#include <grub/normal.h>
+#include <grub/dl.h>
+#include <grub/machine/loader.h>
+
+static const struct grub_arg_option options[] =3D
+  {
+    {0, 0, 0, 0, 0, 0}
+  };
+
+static grub_err_t
+grub_cmd_macosx (struct grub_arg_list *state  __attribute__ ((unused)),
+		int argc, char **args)
+{
+  grub_rescue_cmd_macosx (argc, args);
+  return GRUB_ERR_NONE;
+}
+
+GRUB_MOD_INIT(macosx_normal)
+{
+  (void) mod;
+  grub_register_command ("macosx", grub_cmd_macosx, =
GRUB_COMMAND_FLAG_BOTH,
+			 "macosx [KERNELARGS...]",
+			 "Loads BootX, the Mac OS X bootloader.", =
options);
+}
+
+GRUB_MOD_FINI(macosx_normal)
+{
+  grub_unregister_command ("macosx");
+}

--Apple-Mail-5--1058709533--



