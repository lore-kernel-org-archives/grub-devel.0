Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GYZog-00067N-8D
	for mharc-grub-devel@gnu.org; Fri, 13 Oct 2006 23:04:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GYZoe-00063l-FO
	for grub-devel@gnu.org; Fri, 13 Oct 2006 23:04:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GYZoc-00060Q-OZ
	for grub-devel@gnu.org; Fri, 13 Oct 2006 23:03:59 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GYZoc-0005zo-BZ
	for grub-devel@gnu.org; Fri, 13 Oct 2006 23:03:58 -0400
Received: from [192.55.52.88] (helo=mga01.intel.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GYZxC-0002Qe-2S
	for grub-devel@gnu.org; Fri, 13 Oct 2006 23:12:50 -0400
Received: from fmsmga002.fm.intel.com ([10.253.24.26])
	by mga01.intel.com with ESMTP; 13 Oct 2006 20:03:54 -0700
Received: from orsmsx334.jf.intel.com ([10.22.226.45])
	by fmsmga002.fm.intel.com with ESMTP; 13 Oct 2006 20:03:54 -0700
X-ExtLoop1: 1
X-IronPort-AV: i="4.09,309,1157353200"; d="scan'208"; a="3732914:sNHT24458679"
Received: from orsmsx311.amr.corp.intel.com ([192.168.65.40]) by
	orsmsx334.jf.intel.com with Microsoft SMTPSVC(6.0.3790.1830); 
	Fri, 13 Oct 2006 20:03:53 -0700
Received: from pdsmsx404.ccr.corp.intel.com ([172.16.12.64]) by
	orsmsx311.amr.corp.intel.com with Microsoft SMTPSVC(6.0.3790.211); 
	Fri, 13 Oct 2006 20:03:53 -0700
Received: from pdsmsx412.ccr.corp.intel.com ([172.16.12.94]) by
	pdsmsx404.ccr.corp.intel.com with Microsoft SMTPSVC(6.0.3790.1830); 
	Sat, 14 Oct 2006 11:03:51 +0800
Content-class: urn:content-classes:message
MIME-Version: 1.0
Content-Type: text/plain;
	charset="gb2312"
Content-Transfer-Encoding: quoted-printable
x-mimeole: Produced By Microsoft Exchange V6.5
Date: Sat, 14 Oct 2006 11:03:51 +0800
Message-ID: <3E68BD4534D7FC4995E20ECE949EA0C72DA67B@pdsmsx412.ccr.corp.intel.com>
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Thread-Topic: [PATCH] generic ELF loading
Thread-Index: AcbvGEJH+kIKDdimQDqooab9dLsUuQAI01jQ
From: "Mao, Bibo" <bibo.mao@intel.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
X-OriginalArrivalTime: 14 Oct 2006 03:03:51.0535 (UTC)
	FILETIME=[605C67F0:01C6EF3D]
Subject: RE: [PATCH] generic ELF loading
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
X-List-Received-Date: Sat, 14 Oct 2006 03:04:00 -0000

   I do not know whether it is possible to add one element in structure
grub_elf_file structure to identify ELF type (ELFCLASS32/ELFCLASS64)
and ELF machine type, this element can be set at function grub_elf_open.

Thanks
Bibo,mao

>-----Original Message-----
>From: grub-devel-bounces+bibo.mao=3Dintel.com@gnu.org
>[mailto:grub-devel-bounces+bibo.mao=3Dintel.com@gnu.org] On Behalf Of =
Hollis
>Blanchard
>Sent: 2006=C4=EA10=D4=C214=C8=D5 6:38
>To: grub-devel
>Subject: [PATCH] generic ELF loading
>
>This patch adds generic ELF loading infrastructure for both 32-bit and
>64-bit ELF. It provides an "iterate" function for program headers, and =
a
>"load" function for convenience.
>
>I have converted the PowerPC Linux loader to use this infrastructure
>(see next mail), and possibly the i386 multiboot loader as well (though
>I will need others to test it). The module loader looks a little more
>annoying because it actually loads *sections*, not segments.
>
>I will be away next week but intend to commit this soon after, so =
please
>review.
>
>This code is literally duplicated, once for 32-bit and once for 64-bit.
>I'm trying to come up with a better way of doing that, and I'm
>considering something like this:
>
>        elf32.c:
>        #define Elf_Ehdr Elf32_Ehdr
>        #define Elf_Phdr Elf32_Phdr
>        #include "elfclass.c"
>
>        elf64.c:
>        #define Elf_Ehdr Elf64_Ehdr
>        #define Elf_Phdr Elf64_Phdr
>        #include "elfclass.c"
>
>If you strongly object to #including C files, or have a better way of
>doing this, please speak up.
>
>-Hollis
>
>diff -r b53dfa2812ad include/grub/elfload.h
>--- /dev/null	Thu Jan 01 00:00:00 1970 +0000
>+++ b/include/grub/elfload.h	Fri Oct 13 16:23:22 2006 -0500
>@@ -0,0 +1,57 @@
>+/*
>+ *  GRUB  --  GRand Unified Bootloader
>+ *  Copyright (C) 2003, 2004, 2005, 2006  Free Software Foundation, =
Inc.
>+ *
>+ *  This program is free software; you can redistribute it and/or =
modify
>+ *  it under the terms of the GNU General Public License as published =
by
>+ *  the Free Software Foundation; either version 2 of the License, or
>+ *  (at your option) any later version.
>+ *
>+ *  This program is distributed in the hope that it will be useful,
>+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
>+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
>+ *  GNU General Public License for more details.
>+ *
>+ *  You should have received a copy of the GNU General Public License
>+ *  along with this program; if not, write to the Free Software
>+ *  Foundation, Inc., 675 Mass Ave, Cambridge, MA 02139, USA.
>+ */
>+
>+#ifndef GRUB_ELFLOAD_HEADER
>+#define GRUB_ELFLOAD_HEADER	1
>+
>+#include <grub/err.h>
>+#include <grub/elf.h>
>+#include <grub/file.h>
>+#include <grub/symbol.h>
>+#include <grub/types.h>
>+
>+struct grub_elf_file
>+{
>+  grub_file_t file;
>+  union {
>+    Elf64_Ehdr ehdr64;
>+    Elf32_Ehdr ehdr32;
>+  } ehdr;
>+  void *phdrs;
>+};
>+typedef struct grub_elf_file *grub_elf_t;
>+
>+grub_elf_t EXPORT_FUNC(grub_elf_open) (const char *name);
>+grub_err_t EXPORT_FUNC(grub_elf_close) (grub_elf_t elf);
>+
>+int EXPORT_FUNC(grub_elf_is_elf32) (grub_elf_t elf);
>+grub_err_t EXPORT_FUNC(grub_elf32_phdr_iterate) (grub_elf_t elf,
>+			 int (*hook) (grub_elf_t, Elf32_Phdr *, void *),
>+			 void *hook_arg);
>+grub_err_t EXPORT_FUNC(grub_elf32_load) (grub_elf_t elf,
>+					 int (*) (Elf32_Phdr *));
>+
>+int EXPORT_FUNC(grub_elf_is_elf64) (grub_elf_t elf);
>+grub_err_t EXPORT_FUNC(grub_elf64_phdr_iterate) (grub_elf_t elf,
>+			 int (*hook) (grub_elf_t, Elf64_Phdr *, void *),
>+			 void *hook_arg);
>+grub_err_t EXPORT_FUNC(grub_elf64_load) (grub_elf_t elf,
>+					 int (*) (Elf64_Phdr *));
>+
>+#endif /* ! GRUB_ELFLOAD_HEADER */
>diff -r b53dfa2812ad kern/elf.c
>--- /dev/null	Thu Jan 01 00:00:00 1970 +0000
>+++ b/kern/elf.c	Fri Oct 13 16:23:22 2006 -0500
>@@ -0,0 +1,280 @@
>+/* elf.c - load ELF files */
>+/*
>+ *  GRUB  --  GRand Unified Bootloader
>+ *  Copyright (C) 2003, 2004, 2005, 2006  Free Software Foundation, =
Inc.
>+ *
>+ *  This program is free software; you can redistribute it and/or =
modify
>+ *  it under the terms of the GNU General Public License as published =
by
>+ *  the Free Software Foundation; either version 2 of the License, or
>+ *  (at your option) any later version.
>+ *
>+ *  This program is distributed in the hope that it will be useful,
>+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
>+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
>+ *  GNU General Public License for more details.
>+ *
>+ *  You should have received a copy of the GNU General Public License
>+ *  along with this program; if not, write to the Free Software
>+ *  Foundation, Inc., 675 Mass Ave, Cambridge, MA 02139, USA.
>+ */
>+
>+#include <grub/err.h>
>+#include <grub/elf.h>
>+#include <grub/elfload.h>
>+#include <grub/file.h>
>+#include <grub/misc.h>
>+#include <grub/mm.h>
>+
>+/* Check if EHDR is a valid ELF header.  */
>+static grub_err_t
>+grub_elf_check_header (grub_elf_t elf)
>+{
>+  Elf32_Ehdr *e =3D &elf->ehdr.ehdr32;
>+
>+  if (e->e_ident[EI_MAG0] !=3D ELFMAG0
>+      || e->e_ident[EI_MAG1] !=3D ELFMAG1
>+      || e->e_ident[EI_MAG2] !=3D ELFMAG2
>+      || e->e_ident[EI_MAG3] !=3D ELFMAG3
>+      || e->e_ident[EI_VERSION] !=3D EV_CURRENT
>+      || e->e_version !=3D EV_CURRENT)
>+    return grub_error (GRUB_ERR_BAD_OS, "invalid arch independent ELF
>magic");
>+
>+  return GRUB_ERR_NONE;
>+}
>+
>+grub_err_t
>+grub_elf_close (grub_elf_t elf)
>+{
>+  grub_file_t file =3D elf->file;
>+
>+  grub_free (elf->phdrs);
>+  grub_free (elf);
>+
>+  if (file)
>+    grub_file_close (file);
>+
>+  return grub_errno;
>+}
>+
>+grub_elf_t
>+grub_elf_open (const char *name)
>+{
>+  grub_elf_t elf;
>+
>+  elf =3D grub_malloc (sizeof (*elf));
>+  if (! elf)
>+    return 0;
>+
>+  elf->file =3D 0;
>+  elf->phdrs =3D 0;
>+
>+  elf->file =3D grub_file_open (name);
>+  if (! elf->file)
>+    goto fail;
>+
>+  if (grub_file_read (elf->file, (char *) &elf->ehdr, sizeof =
(elf->ehdr))
>+      !=3D sizeof (elf->ehdr))
>+    {
>+      grub_error (GRUB_ERR_READ_ERROR, "Cannot read ELF header.");
>+      goto fail;
>+    }
>+
>+  if (grub_elf_check_header (elf))
>+    goto fail;
>+
>+  return elf;
>+
>+fail:
>+  grub_elf_close (elf);
>+  return 0;
>+}
>+
>+
>
>
>+/* 32-bit */
>+
>+int
>+grub_elf_is_elf32 (grub_elf_t elf)
>+{
>+  return elf->ehdr.ehdr32.e_ident[EI_CLASS] =3D=3D ELFCLASS32;
>+}
>+
>+typedef int (*grub_elf32_load_hook_t) (Elf32_Phdr *phdr);
>+
>+static int
>+grub_elf32_load_segment (grub_elf_t elf, Elf32_Phdr *phdr,
>+		         void *hook)
>+{
>+  grub_elf32_load_hook_t load_hook =3D (grub_elf32_load_hook_t) hook;
>+
>+  if (phdr->p_type !=3D PT_LOAD)
>+    return 0;
>+
>+  if (load_hook && load_hook (phdr))
>+    return 1;
>+
>+  grub_dprintf ("loader", "Loading segment at %llx, size 0x%llx\n",
>+		(unsigned long long) phdr->p_paddr,
>+		(unsigned long long) phdr->p_filesz);
>+
>+  if (grub_file_seek (elf->file, phdr->p_offset) =3D=3D (grub_off_t) =
-1)
>+    {
>+      return grub_error (GRUB_ERR_BAD_OS, "Invalid offset in program
>header");
>+    }
>+
>+  if (grub_file_read (elf->file, (void *) (long) phdr->p_paddr,
>phdr->p_filesz)
>+      !=3D (grub_ssize_t) phdr->p_filesz)
>+    {
>+      return grub_error (GRUB_ERR_BAD_OS, "Couldn't load segment");
>+    }
>+
>+  if (phdr->p_filesz < phdr->p_memsz)
>+    grub_memset ((void *) (unsigned long) (phdr->p_paddr + =
phdr->p_filesz),
>+		 0, phdr->p_memsz - phdr->p_filesz);
>+
>+  return 0;
>+}
>+
>+static grub_err_t
>+grub_elf32_load_phdrs (grub_elf_t elf)
>+{
>+  grub_ssize_t phdrs_size;
>+
>+  phdrs_size =3D elf->ehdr.ehdr32.e_phnum * =
elf->ehdr.ehdr32.e_phentsize;
>+
>+  grub_dprintf ("elf", "loading program headers: offset 0x%llx, size =
0x%x\n",
>+		(unsigned long long) elf->ehdr.ehdr32.e_phoff,
>+		phdrs_size);
>+
>+  elf->phdrs =3D grub_malloc (phdrs_size);
>+  if (! elf->phdrs)
>+    return grub_errno;
>+
>+  if ((grub_file_seek (elf->file, elf->ehdr.ehdr32.e_phoff) =3D=3D =
(grub_off_t)
>-1)
>+      || (grub_file_read (elf->file, elf->phdrs, phdrs_size) !=3D =
phdrs_size))
>+    return grub_error (GRUB_ERR_READ_ERROR, "Cannot read program =
headers");
>+
>+  return GRUB_ERR_NONE;
>+}
>+
>+grub_err_t
>+grub_elf32_phdr_iterate (grub_elf_t elf,
>+			 int (*hook) (grub_elf_t, Elf32_Phdr *, void *),
>+			 void *hook_arg)
>+{
>+  Elf32_Phdr *phdrs;
>+  unsigned int i;
>+
>+  if (! elf->phdrs)
>+    if (grub_elf32_load_phdrs (elf))
>+      return grub_errno;
>+
>+  phdrs =3D (Elf32_Phdr *) elf->phdrs;
>+  for (i =3D 0; i < elf->ehdr.ehdr32.e_phnum; i++)
>+    if (hook (elf, phdrs + i, hook_arg))
>+      break;
>+
>+  return grub_errno;
>+}
>+
>+/* Load every loadable segment into memory.  */
>+grub_err_t
>+grub_elf32_load (grub_elf_t elf, int (*phdr_hook) (Elf32_Phdr *))
>+{
>+  return grub_elf32_phdr_iterate (elf, grub_elf32_load_segment,
>+				  phdr_hook);
>+}
>+
>+
>
>
>+/* 64-bit */
>+
>+int
>+grub_elf_is_elf64 (grub_elf_t elf)
>+{
>+  return elf->ehdr.ehdr64.e_ident[EI_CLASS] =3D=3D ELFCLASS64;
>+}
>+
>+typedef int (*grub_elf64_load_hook_t) (Elf64_Phdr *phdr);
>+
>+static int
>+grub_elf64_load_segment (grub_elf_t elf, Elf64_Phdr *phdr,
>+		         void *hook)
>+{
>+  grub_elf64_load_hook_t load_hook =3D (grub_elf64_load_hook_t) hook;
>+
>+  if (phdr->p_type !=3D PT_LOAD)
>+    return 0;
>+
>+  if (load_hook && load_hook (phdr))
>+    return 1;
>+
>+  grub_dprintf ("loader", "Loading segment at %llx, size 0x%llx\n",
>+		(unsigned long long) phdr->p_paddr,
>+		(unsigned long long) phdr->p_filesz);
>+
>+  if (grub_file_seek (elf->file, phdr->p_offset) =3D=3D (grub_off_t) =
-1)
>+    {
>+      return grub_error (GRUB_ERR_BAD_OS, "Invalid offset in program
>header");
>+    }
>+
>+  if (grub_file_read (elf->file, (void *) (long) phdr->p_paddr,
>phdr->p_filesz)
>+      !=3D (grub_ssize_t) phdr->p_filesz)
>+    {
>+      return grub_error (GRUB_ERR_BAD_OS, "Couldn't load segment");
>+    }
>+
>+  if (phdr->p_filesz < phdr->p_memsz)
>+    grub_memset ((void *) (unsigned long) (phdr->p_paddr + =
phdr->p_filesz),
>+		 0, phdr->p_memsz - phdr->p_filesz);
>+
>+  return 0;
>+}
>+
>+static grub_err_t
>+grub_elf64_load_phdrs (grub_elf_t elf)
>+{
>+  grub_ssize_t phdrs_size;
>+
>+  phdrs_size =3D elf->ehdr.ehdr64.e_phnum * =
elf->ehdr.ehdr64.e_phentsize;
>+
>+  grub_dprintf ("elf", "loading program headers: offset 0x%llx, size =
0x%x\n",
>+		(unsigned long long) elf->ehdr.ehdr64.e_phoff,
>+		phdrs_size);
>+
>+  elf->phdrs =3D grub_malloc (phdrs_size);
>+  if (! elf->phdrs)
>+    return grub_errno;
>+
>+  if ((grub_file_seek (elf->file, elf->ehdr.ehdr64.e_phoff) =3D=3D =
(grub_off_t)
>-1)
>+      || (grub_file_read (elf->file, elf->phdrs, phdrs_size) !=3D =
phdrs_size))
>+    return grub_error (GRUB_ERR_READ_ERROR, "Cannot read program =
headers");
>+
>+  return GRUB_ERR_NONE;
>+}
>+
>+grub_err_t
>+grub_elf64_phdr_iterate (grub_elf_t elf,
>+			 int (*hook) (grub_elf_t, Elf64_Phdr *, void *),
>+			 void *hook_arg)
>+{
>+  Elf64_Phdr *phdrs;
>+  unsigned int i;
>+
>+  if (! elf->phdrs)
>+    if (grub_elf64_load_phdrs (elf))
>+      return grub_errno;
>+
>+  phdrs =3D (Elf64_Phdr *) elf->phdrs;
>+  for (i =3D 0; i < elf->ehdr.ehdr64.e_phnum; i++)
>+    if (hook (elf, phdrs + i, hook_arg))
>+      break;
>+
>+  return grub_errno;
>+}
>+
>+/* Load every loadable segment into memory.  */
>+grub_err_t
>+grub_elf64_load (grub_elf_t elf, int (*phdr_hook) (Elf64_Phdr *))
>+{
>+  return grub_elf64_phdr_iterate (elf, grub_elf64_load_segment,
>+				  phdr_hook);
>+}
>
>
>
>
>_______________________________________________
>Grub-devel mailing list
>Grub-devel@gnu.org
>http://lists.gnu.org/mailman/listinfo/grub-devel


