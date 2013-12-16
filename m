Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vsaxb-0008Uv-Bn
	for mharc-grub-devel@gnu.org; Mon, 16 Dec 2013 11:23:59 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53020)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VsaxU-0008Lk-UI
	for grub-devel@gnu.org; Mon, 16 Dec 2013 11:23:57 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VsaxO-0003m4-Vf
	for grub-devel@gnu.org; Mon, 16 Dec 2013 11:23:52 -0500
Received: from mail-qc0-f179.google.com ([209.85.216.179]:64073)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VsaxO-0003lw-Pw
	for grub-devel@gnu.org; Mon, 16 Dec 2013 11:23:46 -0500
Received: by mail-qc0-f179.google.com with SMTP id i8so3807628qcq.24
	for <grub-devel@gnu.org>; Mon, 16 Dec 2013 08:23:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-type:content-disposition
	:content-transfer-encoding:in-reply-to:user-agent;
	bh=2bYG8Eb7Y7omTKb74GLZoFdm9PAI0wnbcOeZpjafY9A=;
	b=NkzNecbwAGhn0jlCGgLvg0YhRaXQKx0io4osjVAWNDxaHxG0eWZzCrjJ3cvRbA+GK+
	keLpMz7bHO+TNEfx05KMZtepazK6CaBLH4AoY6unNDVSplv6gtPIAYks4YQmXc0m4Wxd
	EdQ9Jh4yepZPyrHFVtZP5M4zDyNymJieQH1rvFOS6kvQtKkitPUMjDhDf611lVf9ge51
	FrYWf9QvuakmAf6mPbkcPmY9vnJlvBptQLyuqrVJ1e7LTZTuRIIgY/0VBswVFt5q6L4W
	oABKW/TCEkwUfeODpF+PuJSFS62TiFccNPiz4dXqEX3PWW0tGfF2E+SvMyNHHW8V7bFs
	KTMg==
X-Gm-Message-State: ALoCoQmYPrbmVfuD4qC5A/5zpFHivH5hNAZFx0xyIvfcQpnLkMZqOCkLZFq1/7JUQSp9sQtzBRdw
X-Received: by 10.229.71.5 with SMTP id f5mr33742910qcj.18.1387211026394;
	Mon, 16 Dec 2013 08:23:46 -0800 (PST)
Received: from rocoto.smurfnet.nu ([2001:4b98:dc0:41:216:3eff:fea7:75f3])
	by mx.google.com with ESMTPSA id p20sm46383151qay.0.2013.12.16.08.23.44
	for <multiple recipients>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Mon, 16 Dec 2013 08:23:45 -0800 (PST)
Date: Mon, 16 Dec 2013 17:24:03 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Andrey Borzenkov <arvidjaar@gmail.com>
Subject: Re: [PATCH] add arm64 UEFI Linux loader
Message-ID: <20131216162403.GW22356@rocoto.smurfnet.nu>
References: <20131216135551.GV22356@rocoto.smurfnet.nu>
	<20131216201301.24356028@opensuse.site>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="EP0wieDxd4TSJjHq"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20131216201301.24356028@opensuse.site>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.216.179
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Mon, 16 Dec 2013 16:23:57 -0000


--EP0wieDxd4TSJjHq
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Mon, Dec 16, 2013 at 08:13:01PM +0400, Andrey Borzenkov wrote:
> В Mon, 16 Dec 2013 14:55:51 +0100
> Leif Lindholm <leif.lindholm@linaro.org> пишет:
> 
> > This loader supports booting using the UEFI stub method only.
> 
> And where is patch? :)

Doh!
Here.

--EP0wieDxd4TSJjHq
Content-Type: text/x-diff; charset=us-ascii
Content-Disposition: attachment; filename="0002-arm64-add-EFI-Linux-loader.patch"

From 03ebc609f33df1ddcdf10668cacf69f1861a5acf Mon Sep 17 00:00:00 2001
From: Leif Lindholm <leif.lindholm@linaro.org>
Date: Wed, 4 Dec 2013 15:21:16 +0000
Subject: [PATCH 2/2] arm64: add EFI Linux loader

Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
---
 grub-core/Makefile.core.def    |    3 +-
 grub-core/loader/arm64/linux.c |  486 ++++++++++++++++++++++++++++++++++++++++
 include/grub/arm64/linux.h     |   54 +++++
 include/grub/efi/api.h         |    4 +
 4 files changed, 546 insertions(+), 1 deletion(-)
 create mode 100644 grub-core/loader/arm64/linux.c
 create mode 100644 include/grub/arm64/linux.h

diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index 4102e73..ffa4f4b 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -1667,7 +1667,8 @@ module = {
   sparc64_ieee1275 = loader/sparc64/ieee1275/linux.c;
   ia64_efi = loader/ia64/efi/linux.c;
   arm = loader/arm/linux.c;
-  arm = lib/fdt.c;
+  arm64 = loader/arm64/linux.c;
+  fdt = lib/fdt.c;
   common = loader/linux.c;
   common = lib/cmdline.c;
   enable = noemu;
diff --git a/grub-core/loader/arm64/linux.c b/grub-core/loader/arm64/linux.c
new file mode 100644
index 0000000..e94a76a
--- /dev/null
+++ b/grub-core/loader/arm64/linux.c
@@ -0,0 +1,486 @@
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2013  Free Software Foundation, Inc.
+ *
+ *  GRUB is free software: you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation, either version 3 of the License, or
+ *  (at your option) any later version.
+ *
+ *  GRUB is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
+ */
+
+#include <grub/command.h>
+#include <grub/err.h>
+#include <grub/file.h>
+#include <grub/fdt.h>
+#include <grub/loader.h>
+#include <grub/mm.h>
+#include <grub/types.h>
+#include <grub/cpu/linux.h>
+#include <grub/efi/efi.h>
+#include <grub/efi/pe32.h>
+#include <grub/i18n.h>
+#include <grub/lib/cmdline.h>
+
+GRUB_MOD_LICENSE ("GPLv3+");
+
+#define GRUB_EFI_PAGE_SHIFT	12
+#define BYTES_TO_PAGES(bytes)   (((bytes) + 0xfff) >> GRUB_EFI_PAGE_SHIFT)
+
+static grub_efi_guid_t fdt_guid = GRUB_EFI_DEVICE_TREE_GUID;
+
+typedef void (*kernel_stub) (grub_efi_handle_t, grub_efi_system_table_t *);
+typedef void (*kernel_image) (void *);
+
+static grub_dl_t my_mod;
+static int loaded;
+static void *kernel_mem;
+static grub_uint64_t kernel_size;
+static void *initrd_mem;
+static grub_uint32_t initrd_size;
+
+static grub_uint32_t cmdline_size;
+
+static grub_addr_t initrd_start;
+static grub_addr_t initrd_end;
+
+static void *orig_fdt;
+static void *fdt;
+
+static char *linux_args;
+
+static void
+get_fdt (void)
+{
+  grub_efi_configuration_table_t *tables;
+  unsigned int i;
+  int fdt_loaded;
+  int size;
+
+  if (!orig_fdt)
+    {
+      fdt_loaded = 0;
+      /* Look for FDT in UEFI config tables. */
+      tables = grub_efi_system_table->configuration_table;
+
+      for (i = 0; i < grub_efi_system_table->num_table_entries; i++)
+	if (grub_memcmp (&tables[i].vendor_guid, &fdt_guid, sizeof (fdt_guid))
+	    == 0)
+	  {
+	    orig_fdt = tables[i].vendor_table;
+	    grub_dprintf ("linux", "found registered FDT @ 0x%p\n", orig_fdt);
+	    break;
+	  }
+    }
+  else
+    fdt_loaded = 1;
+
+  size =
+    orig_fdt ? grub_fdt_get_totalsize (orig_fdt) : GRUB_FDT_EMPTY_TREE_SZ;
+  size += grub_strlen (linux_args) + 0x400;
+
+  grub_dprintf ("linux", "allocating %d bytes for fdt\n", size);
+  fdt = grub_efi_allocate_pages (0, BYTES_TO_PAGES (size));
+  if (!fdt)
+    return;
+
+  if (orig_fdt)
+    {
+      grub_memmove (fdt, orig_fdt, size);
+      grub_fdt_set_totalsize (fdt, size);
+      if (fdt_loaded)
+	grub_free (orig_fdt);
+    }
+  else
+    {
+      grub_fdt_create_empty_tree (fdt, size);
+    }
+}
+
+static grub_err_t
+check_kernel (struct linux_kernel_header *lh)
+{
+  if (lh->magic != GRUB_LINUX_MAGIC)
+    return GRUB_ERR_BAD_OS;
+
+  if ((lh->code0 & 0xffff) != 0x5A4D)
+    {
+      grub_error (GRUB_ERR_BAD_OS,
+		  N_
+		  ("Plain Image kernel not supported - rebuild with CONFIG_UEFI_STUB enabled.\n"));
+      return GRUB_ERR_BAD_OS;
+    }
+
+  grub_dprintf ("linux", "UEFI stub kernel:\n");
+  grub_dprintf ("linux", "text_offset = 0x%012llx\n",
+		(long long unsigned) lh->text_offset);
+  grub_dprintf ("linux", "PE/COFF header @ %08x\n", lh->hdr_offset);
+
+  return GRUB_ERR_NONE;
+}
+
+static grub_err_t
+finalize_params (void)
+{
+  grub_efi_boot_services_t *b;
+  grub_efi_status_t status;
+  int node, retval;
+
+  get_fdt ();
+  if (!fdt)
+    goto failure;
+
+  node = grub_fdt_find_subnode (fdt, 0, "chosen");
+  if (node < 0)
+    node = grub_fdt_add_subnode (fdt, 0, "chosen");
+
+  if (node < 1)
+    goto failure;
+
+  retval = grub_fdt_set_prop (fdt, node, "bootargs", linux_args,
+			      grub_strlen (linux_args) + 1);
+  if (retval)
+    {
+      grub_error (GRUB_ERR_BAD_OS, N_("failed to set command line\n"));
+      goto failure;
+    }
+
+  grub_dprintf ("linux", "linux command line: '%s'\n", linux_args);
+
+  /* Set initrd info */
+  if (initrd_start && initrd_end > initrd_start)
+    {
+      grub_dprintf ("linux", "Initrd @ 0x%012lx-0x%012lx\n",
+		    initrd_start, initrd_end);
+
+      retval = grub_fdt_set_prop64 (fdt, node, "linux,initrd-start",
+				    initrd_start);
+      if (retval)
+	goto failure;
+      retval = grub_fdt_set_prop64 (fdt, node, "linux,initrd-end",
+				    initrd_end);
+      if (retval)
+	goto failure;
+    }
+
+  b = grub_efi_system_table->boot_services;
+  status = b->install_configuration_table (&fdt_guid, fdt);
+  if (status != GRUB_EFI_SUCCESS)
+    goto failure;
+
+  grub_dprintf ("linux", "Installed/updated FDT configuration table @ %p\n",
+		fdt);
+
+  return GRUB_ERR_NONE;
+
+failure:
+  grub_free (fdt);
+  fdt = NULL;
+  return GRUB_ERR_BAD_OS;
+}
+
+static void *
+load_dtb (const char *filename)
+{
+  grub_file_t dtb;
+  void *tmp_fdt;
+  int size;
+
+  tmp_fdt = NULL;
+  dtb = grub_file_open (filename);
+  if (!dtb)
+    {
+      grub_error (GRUB_ERR_FILE_NOT_FOUND, N_("failed to open file"));
+      return NULL;
+    }
+
+  size = grub_file_size (dtb);
+  if (size == 0)
+    goto out;
+
+  tmp_fdt = grub_malloc (size);
+  if (!tmp_fdt)
+    goto out;
+
+  if (grub_file_read (dtb, tmp_fdt, size) != size)
+    {
+      grub_free (tmp_fdt);
+      return NULL;
+    }
+
+  if (grub_fdt_check_header (tmp_fdt, size) != 0)
+    {
+      grub_free (tmp_fdt);
+      return NULL;
+    }
+
+out:
+  grub_file_close (dtb);
+  return tmp_fdt;
+}
+
+static grub_err_t
+grub_cmd_devicetree (grub_command_t cmd __attribute__ ((unused)),
+		     int argc, char *argv[])
+{
+  void *blob;
+
+  if (!loaded)
+    {
+      grub_error (GRUB_ERR_BAD_ARGUMENT,
+		  N_("you need to load the kernel first"));
+      return GRUB_ERR_BAD_OS;
+    }
+
+  if (argc != 1)
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("filename expected"));
+
+  blob = load_dtb (argv[0]);
+  if (!blob)
+    return GRUB_ERR_FILE_NOT_FOUND;
+
+  orig_fdt = blob;
+
+  return GRUB_ERR_NONE;
+}
+
+static grub_err_t
+grub_linux_boot (void)
+{
+  grub_efi_loaded_image_t *image;
+  struct linux_kernel_header *lh = kernel_mem;
+  struct grub_pe32_optional_header *oh;
+  kernel_stub entry;
+  grub_err_t retval;
+
+  retval = finalize_params ();
+  if (retval != GRUB_ERR_NONE)
+    return retval;
+
+  /*
+   * Terminate command line of usurped image, to inform
+   * stub loader to get command line out of DT.
+   */
+  image = grub_efi_get_loaded_image (grub_efi_image_handle);
+  image->load_options = NULL;
+  image->load_options_size = 0;
+
+  oh = (void *) ((grub_addr_t) kernel_mem + sizeof ("PE\0") + lh->hdr_offset
+		 + sizeof (struct grub_pe32_coff_header));
+
+  entry = (void *) ((grub_addr_t) kernel_mem + oh->entry_addr);
+  grub_dprintf ("linux", "Entry point: %p\n", (void *) entry);
+  entry (grub_efi_image_handle, grub_efi_system_table);
+
+  /* When successful, not reached */
+  return GRUB_ERR_NONE;
+}
+
+static grub_err_t
+grub_linux_unload (void)
+{
+  grub_dl_unref (my_mod);
+  loaded = 0;
+  if (initrd_mem)
+    grub_efi_free_pages ((grub_efi_physical_address_t) initrd_mem,
+			 BYTES_TO_PAGES (initrd_size));
+  if (kernel_mem)
+    grub_efi_free_pages ((grub_efi_physical_address_t) kernel_mem,
+			 BYTES_TO_PAGES (kernel_size));
+  if (fdt)
+    grub_efi_free_pages ((grub_efi_physical_address_t) fdt,
+			 BYTES_TO_PAGES (grub_fdt_get_totalsize (fdt)));
+
+  return GRUB_ERR_NONE;
+}
+
+static grub_err_t
+grub_cmd_initrd (grub_command_t cmd __attribute__ ((unused)),
+		 int argc, char *argv[])
+{
+  grub_file_t *files = 0;
+  int i, nfiles = 0;
+  grub_size_t size = 0;
+  grub_uint8_t *ptr;
+
+  if (argc == 0)
+    {
+      grub_error (GRUB_ERR_BAD_ARGUMENT, N_("filename expected"));
+      goto fail;
+    }
+
+  if (!loaded)
+    {
+      grub_error (GRUB_ERR_BAD_ARGUMENT,
+		  N_("you need to load the kernel first"));
+      goto fail;
+    }
+
+  files = grub_zalloc (argc * sizeof (files[0]));
+  if (!files)
+    goto fail;
+
+  for (i = 0; i < argc; i++)
+    {
+      grub_file_filter_disable_compression ();
+      files[i] = grub_file_open (argv[i]);
+      if (!files[i])
+	goto fail;
+      nfiles++;
+      size += ALIGN_UP (grub_file_size (files[i]), 4);
+    }
+
+  initrd_mem = grub_efi_allocate_pages (0, BYTES_TO_PAGES (size));
+
+  if (!initrd_mem)
+    {
+      grub_error (GRUB_ERR_OUT_OF_MEMORY, N_("can't allocate initrd"));
+      goto fail;
+    }
+
+  initrd_start = (grub_addr_t) initrd_mem;
+  initrd_end = initrd_start + size;
+
+  ptr = initrd_mem;
+
+  for (i = 0; i < nfiles; i++)
+    {
+      grub_ssize_t cursize = grub_file_size (files[i]);
+      if (grub_file_read (files[i], ptr, cursize) != cursize)
+	{
+	  if (!grub_errno)
+	    grub_error (GRUB_ERR_FILE_READ_ERROR,
+			N_("premature end of file %s"), argv[i]);
+	  goto fail;
+	}
+      ptr += cursize;
+      grub_memset (ptr, 0, ALIGN_UP_OVERHEAD (cursize, 4));
+      ptr += ALIGN_UP_OVERHEAD (cursize, 4);
+    }
+
+fail:
+  for (i = 0; i < nfiles; i++)
+    grub_file_close (files[i]);
+  grub_free (files);
+
+  if (initrd_mem && grub_errno)
+    grub_efi_free_pages ((grub_efi_physical_address_t) initrd_mem,
+			 BYTES_TO_PAGES (size));
+
+  return grub_errno;
+}
+
+static grub_err_t
+grub_cmd_linux (grub_command_t cmd __attribute__ ((unused)),
+		int argc, char *argv[])
+{
+  grub_file_t file = 0;
+  struct linux_kernel_header lh;
+
+  grub_dl_ref (my_mod);
+
+  if (argc == 0)
+    {
+      grub_error (GRUB_ERR_BAD_ARGUMENT, N_("filename expected"));
+      goto fail;
+    }
+
+  file = grub_file_open (argv[0]);
+  if (!file)
+    goto fail;
+
+  kernel_size = grub_file_size (file);
+
+  if (grub_file_read (file, &lh, sizeof (lh)) < (long) sizeof (lh))
+    return GRUB_ERR_FILE_READ_ERROR;
+
+  if (check_kernel (&lh) != GRUB_ERR_NONE)
+    goto fail;
+
+  grub_dprintf ("linux", "kernel file size: %lld\n", (long long) kernel_size);
+  kernel_mem = grub_efi_allocate_pages (0, BYTES_TO_PAGES (kernel_size));
+  grub_dprintf ("linux", "kernel numpages: %lld\n",
+		(long long) BYTES_TO_PAGES (kernel_size));
+  if (!kernel_mem)
+    {
+      grub_error (GRUB_ERR_OUT_OF_MEMORY, N_("can't allocate kernel"));
+      goto fail;
+    }
+
+  grub_file_seek (file, 0);
+  if (grub_file_read (file, kernel_mem, kernel_size)
+      != (grub_int64_t) kernel_size)
+    {
+      grub_error (GRUB_ERR_FILE_READ_ERROR, N_("Can't read kernel %s"),
+		  argv[0]);
+      goto fail;
+    }
+
+  grub_dprintf ("linux", "kernel_mem @ %p\n", kernel_mem);
+
+  cmdline_size = grub_loader_cmdline_size (argc, argv);
+
+  linux_args = grub_malloc (cmdline_size + sizeof (LINUX_IMAGE));
+  if (!linux_args)
+    grub_error (GRUB_ERR_OUT_OF_MEMORY, "cannot allocate command line");
+  grub_memcpy (linux_args, LINUX_IMAGE, sizeof (LINUX_IMAGE));
+  grub_create_loader_cmdline (argc, argv,
+			      linux_args + sizeof (LINUX_IMAGE) - 1,
+			      cmdline_size);
+
+  if (grub_errno == GRUB_ERR_NONE)
+    {
+      grub_loader_set (grub_linux_boot, grub_linux_unload, 0);
+      loaded = 1;
+    }
+
+fail:
+
+  if (file)
+    grub_file_close (file);
+
+  if (grub_errno != GRUB_ERR_NONE)
+    {
+      grub_dl_unref (my_mod);
+      loaded = 0;
+    }
+
+  if (linux_args && !loaded)
+    grub_efi_free_pages ((grub_efi_physical_address_t) linux_args,
+			 BYTES_TO_PAGES (cmdline_size));
+
+  if (kernel_mem && !loaded)
+    grub_efi_free_pages ((grub_efi_physical_address_t) kernel_mem,
+			 BYTES_TO_PAGES (kernel_size));
+
+  return grub_errno;
+}
+
+
+static grub_command_t cmd_linux, cmd_initrd, cmd_devicetree;
+
+GRUB_MOD_INIT (linux)
+{
+  cmd_linux = grub_register_command ("linux", grub_cmd_linux, 0,
+				     N_("Load Linux."));
+  cmd_initrd = grub_register_command ("initrd", grub_cmd_initrd, 0,
+				      N_("Load initrd."));
+  cmd_devicetree =
+    grub_register_command ("devicetree", grub_cmd_devicetree, 0,
+			   N_("Load DTB file."));
+  my_mod = mod;
+}
+
+GRUB_MOD_FINI (linux)
+{
+  grub_unregister_command (cmd_linux);
+  grub_unregister_command (cmd_initrd);
+  grub_unregister_command (cmd_devicetree);
+}
diff --git a/include/grub/arm64/linux.h b/include/grub/arm64/linux.h
new file mode 100644
index 0000000..53e60c6
--- /dev/null
+++ b/include/grub/arm64/linux.h
@@ -0,0 +1,54 @@
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2013  Free Software Foundation, Inc.
+ *
+ *  GRUB is free software: you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation, either version 3 of the License, or
+ *  (at your option) any later version.
+ *
+ *  GRUB is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
+ */
+
+#ifndef GRUB_LINUX_CPU_HEADER
+#define GRUB_LINUX_CPU_HEADER 1
+
+#include <grub/efi/efi.h>
+
+#define GRUB_EFI_KERNEL_STUB_ENTRY_OFFSET 0
+#define GRUB_LINUX_MAX_LOAD_ADDR 0xffffffffffffULL
+
+#define GRUB_LINUX_MAGIC 0x644d5241 /* 'ARM\x64' */
+
+/* From linux/Documentation/arm64/booting.txt */
+struct linux_kernel_header
+{
+  grub_uint32_t code0;		/* Executable code */
+  grub_uint32_t code1;		/* Executable code */
+  grub_uint64_t text_offset;    /* Image load offset */
+  grub_uint64_t res0;		/* reserved */
+  grub_uint64_t res1;		/* reserved */
+  grub_uint64_t res2;		/* reserved */
+  grub_uint64_t res3;		/* reserved */
+  grub_uint64_t res4;		/* reserved */
+  grub_uint32_t magic;		/* Magic number, little endian, "ARM\x64" */
+  grub_uint32_t hdr_offset;	/* Offset of PE/COFF header */
+};
+
+#define grub_linux_get_params() NULL
+extern grub_err_t grub_linux_init_params (void);
+extern grub_err_t grub_linux_finalize_params (void);
+extern grub_err_t grub_linux_register_kernel (struct linux_kernel_header *lh);
+extern grub_err_t grub_linux_register_cmdline (void * addr);
+extern grub_err_t grub_linux_register_initrd (void * addr, grub_size_t size);
+
+extern void grub_efi_linux_arch_register_commands (void);
+extern void grub_efi_linux_arch_unregister_commands (void);
+
+#endif /* ! GRUB_LINUX_CPU_HEADER */
diff --git a/include/grub/efi/api.h b/include/grub/efi/api.h
index 68fc90f..c72126e 100644
--- a/include/grub/efi/api.h
+++ b/include/grub/efi/api.h
@@ -276,6 +276,10 @@
       { 0x82, 0x79, 0xa8, 0x4b, 0x79, 0x61, 0x78, 0x98 } \
   }
 
+#define GRUB_EFI_DEVICE_TREE_GUID \
+  { 0xb1b621d5, 0xf19c, 0x41a5, \
+      { 0x83, 0x0b, 0xd9, 0x15, 0x2c, 0x69, 0xaa, 0xe0 } \
+  }
 struct grub_efi_sal_system_table
 {
   grub_uint32_t signature;
-- 
1.7.10.4


--EP0wieDxd4TSJjHq--

