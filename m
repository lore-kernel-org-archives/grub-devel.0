Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W5QQc-0004Sg-NC
	for mharc-grub-devel@gnu.org; Mon, 20 Jan 2014 20:46:58 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59317)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1W5QQX-0004R5-BP
	for grub-devel@gnu.org; Mon, 20 Jan 2014 20:46:56 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1W5QQT-0002Jp-Ut
	for grub-devel@gnu.org; Mon, 20 Jan 2014 20:46:53 -0500
Received: from mail-oa0-x229.google.com ([2607:f8b0:4003:c02::229]:45595)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1W5QQT-0002Jd-L7
	for grub-devel@gnu.org; Mon, 20 Jan 2014 20:46:49 -0500
Received: by mail-oa0-f41.google.com with SMTP id j17so2520771oag.14
	for <grub-devel@gnu.org>; Mon, 20 Jan 2014 17:46:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=gPQ7JKHFal5na8si/Tua9xWR4bBAWlVBA01voqtDfrA=;
	b=CPyKSkDtVozrSXfcSa0DnEaId9kb0pr79Uji5F9YjkI2UXGaDRqMmSkF5wUzIlzbEf
	r12nxjLyoEjcTg1UpYE5on79Wbj45mLsgevPXRVqdAbu/6lKD/40Ewa1VjhyyBkzRHh3
	yxIn7SGS/7Cfo68aunoHuTLyztX/HU9BglCbk2CFAnqFTcD0qigjnGDMf5qZvPpIZ5n0
	XYNRoSuTFnw3gZmCeI1mM4qj3P0bH8J3Qn+2uT2lzdzT71Od1dH+WbLlF1PjwFkS96Rj
	J9p3aSthnp8xiFt4aZDttPJJ6eHK3PV+CNUODZwWPwgkEu66wn7snxantX1FY2hEXGjk
	u0kw==
MIME-Version: 1.0
X-Received: by 10.60.65.5 with SMTP id t5mr18405210oes.19.1390268808692; Mon,
	20 Jan 2014 17:46:48 -0800 (PST)
Received: by 10.182.161.71 with HTTP; Mon, 20 Jan 2014 17:46:48 -0800 (PST)
In-Reply-To: <1390260488-18091-1-git-send-email-lkundrak@v3.sk>
References: <1390260488-18091-1-git-send-email-lkundrak@v3.sk>
Date: Mon, 20 Jan 2014 20:46:48 -0500
Message-ID: <CAKCeAn_TnmttA=WZttFcpWgWprYK39YgEeRaRAHewm9p0FBg3g@mail.gmail.com>
Subject: Re: [PATCH] Add linuxefi module
From: SevenBits <sevenbitstech@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11c1d6a87c0adf04f0712e01
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c02::229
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
X-List-Received-Date: Tue, 21 Jan 2014 01:46:56 -0000

--001a11c1d6a87c0adf04f0712e01
Content-Type: text/plain; charset=ISO-8859-1

On Monday, January 20, 2014, Lubomir Rintel <lkundrak@v3.sk> wrote:

> From: Matthew Garrett <matthew.garrett@nebula.com>
>
> This adds linuxefi module that provides a way to load Linux kernel and RAM
> disk
> image via EFI services with linuxefi and initrdefi commands, analogous to
> linux
> and initrd commands.


Why? What's wrong with the standard linux and initrd commands? They work
just fine under UEFI.


>
> [lkundrak@v3.sk: Clarify the commit message]
> [lkundrak@v3.sk: Add Changelog]
> ---
> Hi,
>
> this is taken from Fedora (and RHEL) package as it is. I've only done minor
> changes (described in commit message).
>
> Please have a look and let me know if there's anything I could do to have
> his
> mainlined, so that we can get rid of the pile of patches we ship in Fedora.
> Other Linux distributions interested in Linux on EFI support may find this
> useful too.
>
> Thank you!
> Lubo
>
>  ChangeLog                         |   9 +
>  grub-core/Makefile.core.def       |   8 +
>  grub-core/kern/efi/mm.c           |  32 ++++
>  grub-core/loader/i386/efi/linux.c | 371
> ++++++++++++++++++++++++++++++++++++++
>  include/grub/efi/efi.h            |   3 +
>  include/grub/i386/linux.h         |   1 +
>  6 files changed, 424 insertions(+)
>  create mode 100644 grub-core/loader/i386/efi/linux.c
>
> diff --git a/ChangeLog b/ChangeLog
> index 10abfe2..432c786 100644
> --- a/ChangeLog
> +++ b/ChangeLog
> @@ -1,3 +1,12 @@
> +2014-01-20  Matthew Garrett  <matthew.garrett@nebula.com>
> +
> +       * grub-core/Makefile.core.def: Add linuxefi module.
> +       * grub-core/kern/efi/mm.c (grub_efi_allocate_pages_max): Add.
> +       * grub-core/loader/i386/efi/linux.c: Add.
> +       * include/grub/efi/efi.h: Prototype for
> grub_efi_allocate_pages_max.
> +       * include/grub/i386/linux.h (struct linux_kernel_header): Add
> +       handover_offset.
> +
>  2014-01-19  Colin Watson  <cjwatson@ubuntu.com>
>
>         * grub-core/osdep/freebsd/hostdisk.c (grub_util_fd_open): Ignore
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index 42443bc..ec46506 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -1706,6 +1706,14 @@ module = {
>  };
>
>  module = {
> +  name = linuxefi;
> +  efi = loader/i386/efi/linux.c;
> +  efi = lib/cmdline.c;
> +  enable = i386_efi;
> +  enable = x86_64_efi;
> +};
> +
> +module = {
>    name = chain;
>    efi = loader/efi/chainloader.c;
>    i386_pc = loader/i386/pc/chainloader.c;
> diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
> index be37afd..ddeca60 100644
> --- a/grub-core/kern/efi/mm.c
> +++ b/grub-core/kern/efi/mm.c
> @@ -49,6 +49,38 @@ static grub_efi_uintn_t finish_desc_size;
>  static grub_efi_uint32_t finish_desc_version;
>  int grub_efi_is_finished = 0;
>
> +/* Allocate pages below a specified address */
> +void *
> +grub_efi_allocate_pages_max (grub_efi_physical_address_t max,
> +                            grub_efi_uintn_t pages)
> +{
> +  grub_efi_status_t status;
> +  grub_efi_boot_services_t *b;
> +  grub_efi_physical_address_t address = max;
> +
> +  if (max > 0xffffffff)
> +    return 0;
> +
> +  b = grub_efi_system_table->boot_services;
> +  status = efi_call_4 (b->allocate_pages, GRUB_EFI_ALLOCATE_MAX_ADDRESS,
> GRUB_EFI_LOADER_DATA, pages, &address);
> +
> +  if (status != GRUB_EFI_SUCCESS)
> +    return 0;
> +
> +  if (address == 0)
> +    {
> +      /* Uggh, the address 0 was allocated... This is too annoying,
> +        so reallocate another one.  */
> +      address = max;
> +      status = efi_call_4 (b->allocate_pages,
> GRUB_EFI_ALLOCATE_MAX_ADDRESS, GRUB_EFI_LOADER_DATA, pages, &address);
> +      grub_efi_free_pages (0, pages);
> +      if (status != GRUB_EFI_SUCCESS)
> +       return 0;
> +    }
> +
> +  return (void *) ((grub_addr_t) address);
> +}
> +
>  /* Allocate pages. Return the pointer to the first of allocated pages.  */
>  void *
>  grub_efi_allocate_pages (grub_efi_physical_address_t address,
> diff --git a/grub-core/loader/i386/efi/linux.c
> b/grub-core/loader/i386/efi/linux.c
> new file mode 100644
> index 0000000..b79e632
> --- /dev/null
> +++ b/grub-core/loader/i386/efi/linux.c
> @@ -0,0 +1,371 @@
> +/*
> + *  GRUB  --  GRand Unified Bootloader
> + *  Copyright (C) 2012  Free Software Foundation, Inc.
> + *
> + *  GRUB is free software: you can redistribute it and/or modify
> + *  it under the terms of the GNU General Public License as published by
> + *  the Free Software Foundation, either version 3 of the License, or
> + *  (at your option) any later version.
> + *
> + *  GRUB is distributed in the hope that it will be useful,
> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> + *  GNU General Public License for more details.
> + *
> + *  You should have received a copy of the GNU General Public License
> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> + */
> +
> +#include <grub/loader.h>
> +#include <grub/file.h>
> +#include <grub/err.h>
> +#include <grub/types.h>
> +#include <grub/mm.h>
> +#include <grub/cpu/linux.h>
> +#include <grub/command.h>
> +#include <grub/i18n.h>
> +#include <grub/lib/cmdline.h>
> +#include <grub/efi/efi.h>
> +
> +GRUB_MOD_LICENSE ("GPLv3+");
> +
> +static grub_dl_t my_mod;
> +static int loaded;
> +static void *kernel_mem;
> +static grub_uint64_t kernel_size;
> +static grub_uint8_t *initrd_mem;
> +static grub_uint32_t handover_offset;
> +struct linux_kernel_params *params;
> +static char *linux_cmdline;
> +
> +#define BYTES_TO_PAGES(bytes)   (((bytes) + 0xfff) >> 12)
> +
> +#define SHIM_LOCK_GUID \
> +  { 0x605dab50, 0xe046, 0x4300, {0xab, 0xb6, 0x3d, 0xd8, 0x10, 0xdd,
> 0x8b, 0x23} }
> +
> +struct grub_efi_shim_lock
> +{
> +  grub_efi_status_t (*verify) (void *buffer, grub_uint32_t size);
> +};
> +typedef struct grub_efi_shim_lock grub_efi_shim_lock_t;
> +
> +static grub_efi_boolean_t
> +grub_linuxefi_secure_validate (void *data, grub_uint32_t size)
> +{
> +  grub_efi_guid_t guid = SHIM_LOCK_GUID;
> +  grub_efi_shim_lock_t *shim_lock;
> +
> +  shim_lock = grub_efi_locate_protocol(&guid, NULL);
> +
> +  if (!shim_lock)
> +    return 1;
> +
> +  if (shim_lock->verify(data, size) == GRUB_EFI_SUCCESS)
> +    return 1;
> +
> +  return 0;
> +}
> +
> +typedef void(*handover_func)(void *, grub_efi_system_table_t *, struct
> linux_kernel_params *);
> +
> +static grub_err_t
> +grub_linuxefi_boot (void)
> +{
> +  handover_func hf;
> +  int offset = 0;
> +
> +#ifdef __x86_64__
> +  offset = 512;
> +#endif
> +
> +  hf = (handover_func)((char *)kernel_mem + handover_offset + offset);
> +
> +  asm volatile ("cli");
> +
> +  hf (grub_efi_image_handle, grub_efi_system_table, params);
> +
> +  /* Not reached */
> +  return GRUB_ERR_NONE;
> +}
> +
> +static grub_err_t
> +grub_linuxefi_unload (void)
> +{
> +  grub_dl_unref (my_mod);
> +  loaded = 0;
> +  if (initrd_mem)
> +    grub_efi_free_pages((grub_efi_physical_address_t)initrd_mem,
> BYTES_TO_PAGES(params->ramdisk_size));
> +  if (linux_cmdline)
> +    grub_efi_free_pages((grub_efi_physical_address_t)linux_cmdline,
> BYTES_TO_PAGES(params->cmdline_size + 1));
> +  if (kernel_mem)
> +    grub_efi_free_pages((grub_efi_physical_address_t)kernel_mem,
> BYTES_TO_PAGES(kernel_size));
> +  if (params)
> +    grub_efi_free_pages((grub_efi_physical_address_t)params,
> BYTES_TO_PAGES(16384));
> +  return GRUB_ERR_NONE;
> +}
> +
> +static grub_err_t
> +grub_cmd_initrd (grub_command_t cmd __attribute__ ((unused)),
> +                 int argc, char *argv[])
> +{
> +  grub_file_t *files = 0;
> +  int i, nfiles = 0;
> +  grub_size_t size = 0;
> +  grub_uint8_t *ptr;
> +
> +  if (argc == 0)
> +    {
> +      grub_error (GRUB_ERR_BAD_ARGUMENT, N_("filename expected"));
> +      goto fail;
> +    }
> +
> +  if (!loaded)
> +    {
> +      grub_error (GRUB_ERR_BAD_ARGUMENT, N_("you need to load the kernel
> first"));
> +      goto fail;
> +    }
> +
> +  files = grub_zalloc (argc * sizeof (files[0]));
> +  if (!files)
> +    goto fail;
> +
> +  for (i = 0; i < argc; i++)
> +    {
> +      grub_file_filter_disable_compression ();
> +      files[i] = grub_file_open (argv[i]);
> +      if (! files[i])
> +        goto fail;
> +      nfiles++;
> +      size += ALIGN_UP (grub_file_size (files[i]), 4);
> +    }
> +
> +  initrd_mem = grub_efi_allocate_pages_max (0x3fffffff,
> BYTES_TO_PAGES(size));
> +
> +  if (!initrd_mem)
> +    {
> +      grub_error (GRUB_ERR_OUT_OF_MEMORY, N_("can't allocate initrd"));
> +      goto fail;
> +    }
> +
> +  params->ramdisk_size = size;
> +  params->ramdisk_image = (grub_uint32_t)(grub_uint64_t) initrd_mem;
> +
> +  ptr = initrd_mem;
> +
> +  for (i = 0; i < nfiles; i++)
> +    {
> +      grub_ssize_t cursize = grub_file_size (files[i]);
> +      if (grub_file_read (files[i], ptr, cursize) != cursize)
> +        {
> +          if (!grub_errno)
> +            grub_error (GRUB_ERR_FILE_READ_ERROR, N_("premature end of
> file %s"),
> +                        argv[i]);
> +          goto fail;
> +        }
> +      ptr += cursize;
> +      grub_memset (ptr, 0, ALIGN_UP_OVERHEAD (cursize, 4));
> +      ptr += ALIGN_UP_OVERHEAD (cursize, 4);
> +    }
> +
> +  params->ramdisk_size = size;
> +
> + fail:
> +  for (i = 0; i < nfiles; i++)
> +    grub_file_close (files[i]);
> +  grub_free (files);
> +
> +  if (initrd_mem && grub_errno)
> +    grub_efi_free_pages((grub_efi_physical_address_t)initrd_mem,
> BYTES_TO_PAGES(size));
> +
> +  return grub_errno;
> +}
> +
> +static grub_err_t
> +grub_cmd_linux (grub_command_t cmd __attribute__ ((unused)),
> +               int argc, char *argv[])
> +{
> +  grub_file_t file = 0;
> +  struct linux_kernel_header lh;
> +  grub_ssize_t len, start, filelen;
> +  void *kernel;
> +
> +  grub_dl_ref (my_mod);
> +
> +  if (argc == 0)
> +    {
> +      grub_error (GRUB_ERR_BAD_ARGUMENT, N_("filename expected"));
> +      goto fail;
> +    }
> +
> +  file = grub_file_open (argv[0]);
> +  if (! file)
> +    goto fail;
> +
> +  filelen = grub_file_size (file);
> +
> +  kernel = grub_malloc(filelen);
> +
> +  if (!kernel)
> +    {
> +      grub_error (GRUB_ERR_OUT_OF_MEMORY, N_("cannot allocate kernel
> buffer"));
> +      goto fail;
> +    }
> +
> +  if (grub_file_read (file, kernel, filelen) != filelen)
> +    {
> +      grub_error (GRUB_ERR_FILE_READ_ERROR, N_("Can't read kernel %s"),
> argv[0]);
> +      goto fail;
> +    }
> +
> +  if (! grub_linuxefi_secure_validate (kernel, filelen))
> +    {
> +      grub_error (GRUB_ERR_INVALID_COMMAND, N_("%s has invalid
> signature"), argv[0]);
> +      grub_free (kernel);
> +      goto fail;
> +    }
> +
> +  grub_file_seek (file, 0);
> +
> +  grub_free(kernel);
> +
> +  params = grub_efi_allocate_pages_max (0x3fffffff,
> BYTES_TO_PAGES(16384));
> +
> +  if (! params)
> +    {
> +      grub_error (GRUB_ERR_OUT_OF_MEMORY, "cannot allocate kernel
> parameters");
> +      goto fail;
> +    }
> +
> +  memset (params, 0, 16384);
> +
> +  if (grub_file_read (file, &lh, sizeof (lh)) != sizeof (lh))
> +    {
> +      if (!grub_errno)
> +       grub_error (GRUB_ERR_BAD_OS, N_("premature end of file %s"),
> +                   argv[0]);
> +      goto fail;
> +    }
> +
> +  if (lh.boot_flag != grub_cpu_to_le16 (0xaa55))
> +    {
> +      grub_error (GRUB_ERR_BAD_OS, N_("invalid magic number"));
> +      goto fail;
> +    }
> +
> +  if (lh.setup_sects > GRUB_LINUX_MAX_SETUP_SECTS)
> +    {
> +      grub_error (GRUB_ERR_BAD_OS, N_("too many setup sectors"));
> +      goto fail;
> +    }
> +
> +  if (lh.version < grub_cpu_to_le16 (0x020b))
> +    {
> +      grub_error (GRUB_ERR_BAD_OS, N_("kernel too old"));
> +      goto fail;
> +    }
> +
> +  if (!lh.handover_offset)
> +    {
> +      grub_error (GRUB_ERR_BAD_OS, N_("kernel doesn't support EFI
> handover"));
> +      goto fail;
> +    }
> +
> +  linux_cmdline = grub_efi_allocate_pages_max(0x3fffffff,
> +                                        BYTES_TO_PAGES(lh.cmdline_size +
> 1));
> +
> +  if (!linux_cmdline)
> +    {
> +      grub_error (GRUB_ERR_OUT_OF_MEMORY, N_("can't allocate cmdline"));
> +      goto fail;
> +    }
> +
> +  grub_memcpy (linux_cmdline, LINUX_IMAGE, sizeof (LINUX_IMAGE));
> +  grub_create_loader_cmdline (argc, argv,
> +                              linux_cmdline + sizeof (LINUX_IMAGE) - 1,
> +                             lh.cmdline_size - (sizeof (LINUX_IMAGE) -
> 1));
> +
> +  lh.cmd_line_ptr = (grub_uint32_t)(grub_uint64_t)linux_cmdline;
> +
> +  handover_offset = lh.handover_offset;
> +
> +  start = (lh.setup_sects + 1) * 512;
> +  len = grub_file_size(file) - start;
> +
> +  kernel_mem = grub_efi_allocate_pages(lh.pref_address,
> +                                      BYTES_TO_PAGES(lh.init_size));
> +
> +  if (!kernel_mem)
> +    kernel_mem = grub_efi_allocate_pages_max(0x3fffffff,
> +                                            BYTES_TO_PAGES(lh.init_size));
> +
> +  if (!kernel_mem)
> +    {
> +      grub_error (GRUB_ERR_OUT_OF_MEMORY, N_("can't allocate kernel"));
> +      goto fail;
> +    }
> +
> +  if (grub_file_seek (file, start) == (grub_off_t) -1)
> +    {
> +      grub_error (GRUB_ERR_BAD_OS, N_("premature end of file %s"),
> +                 argv[0]);
> +      goto fail;
> +    }
> +
> +  if (grub_file_read (file, kernel_mem, len) != len && !grub_errno)
> +    {
> +      grub_error (GRUB_ERR_BAD_OS, N_("premature end of file %s"),
> +                 argv[0]);
> +    }
> +
> +  if (grub_errno == GRUB_ERR_NONE)
> +    {
> +      grub_loader_set (grub_linuxefi_boot, grub_linuxefi_unload, 0);
> +      loaded = 1;
> +      lh.code32_start = (grub_uint32_t)(grub_uint64_t) kernel_mem;
> +    }
> +
> +  memcpy(params, &lh, 2 * 512);
> +
> +  params->type_of_loader = 0x21;
> +
> + fail:
> +
> +  if (file)
> +    grub_file_close (file);
> +
> +  if (grub_errno != GRUB_ERR_NONE)
> +    {
> +      grub_dl_unref (my_mod);
> +      loaded = 0;
> +    }
> +
> +  if (linux_cmdline && !loaded)
> +    grub_efi_free_pages((grub_efi_physical_address_t)linux_cmdline,
> BYTES_TO_PAGES(lh.cmdline_size + 1));
> +
> +  if (kernel_mem && !loaded)
> +    grub_efi_free_pages((grub_efi_physical_address_t)kernel_mem,
> BYTES_TO_PAGES(kernel_size));
> +
> +  if (params && !loaded)
> +    grub_efi_free_pages((grub_efi_physical_address_t)params,
> BYTES_TO_PAGES(16384));
> +
> +--
> 1.8.3.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org <javascript:;>
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a11c1d6a87c0adf04f0712e01
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

On Monday, January 20, 2014, Lubomir Rintel &lt;<a href=3D"mailto:lkundrak@=
v3.sk">lkundrak@v3.sk</a>&gt; wrote:<br><blockquote class=3D"gmail_quote" s=
tyle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">From=
: Matthew Garrett &lt;<a>matthew.garrett@nebula.com</a>&gt;<br>

<br>
This adds linuxefi module that provides a way to load Linux kernel and RAM =
disk<br>
image via EFI services with linuxefi and initrdefi commands, analogous to l=
inux<br>
and initrd commands.</blockquote><div><br></div><div>Why? What&#39;s wrong=
=A0with the standard linux and initrd commands? They work just fine under U=
EFI.=A0</div><div>=A0</div><blockquote class=3D"gmail_quote" style=3D"margi=
n:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">

<br>
[<a>lkundrak@v3.sk</a>: Clarify the commit message]<br>
[<a>lkundrak@v3.sk</a>: Add Changelog]<br>
---<br>
Hi,<br>
<br>
this is taken from Fedora (and RHEL) package as it is. I&#39;ve only done m=
inor<br>
changes (described in commit message).<br>
<br>
Please have a look and let me know if there&#39;s anything I could do to ha=
ve his<br>
mainlined, so that we can get rid of the pile of patches we ship in Fedora.=
<br>
Other Linux distributions interested in Linux on EFI support may find this<=
br>
useful too.<br>
<br>
Thank you!<br>
Lubo<br>
<br>
=A0ChangeLog =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 | =A0 9 +<br>
=A0grub-core/Makefile.core.def =A0 =A0 =A0 | =A0 8 +<br>
=A0grub-core/kern/efi/mm.c =A0 =A0 =A0 =A0 =A0 | =A032 ++++<br>
=A0grub-core/loader/i386/efi/linux.c | 371 ++++++++++++++++++++++++++++++++=
++++++<br>
=A0include/grub/efi/efi.h =A0 =A0 =A0 =A0 =A0 =A0| =A0 3 +<br>
=A0include/grub/i386/linux.h =A0 =A0 =A0 =A0 | =A0 1 +<br>
=A06 files changed, 424 insertions(+)<br>
=A0create mode 100644 grub-core/loader/i386/efi/linux.c<br>
<br>
diff --git a/ChangeLog b/ChangeLog<br>
index 10abfe2..432c786 100644<br>
--- a/ChangeLog<br>
+++ b/ChangeLog<br>
@@ -1,3 +1,12 @@<br>
+2014-01-20 =A0Matthew Garrett =A0&lt;<a>matthew.garrett@nebula.com</a>&gt;=
<br>
+<br>
+ =A0 =A0 =A0 * grub-core/Makefile.core.def: Add linuxefi module.<br>
+ =A0 =A0 =A0 * grub-core/kern/efi/mm.c (grub_efi_allocate_pages_max): Add.=
<br>
+ =A0 =A0 =A0 * grub-core/loader/i386/efi/linux.c: Add.<br>
+ =A0 =A0 =A0 * include/grub/efi/efi.h: Prototype for grub_efi_allocate_pag=
es_max.<br>
+ =A0 =A0 =A0 * include/grub/i386/linux.h (struct linux_kernel_header): Add=
<br>
+ =A0 =A0 =A0 handover_offset.<br>
+<br>
=A02014-01-19 =A0Colin Watson =A0&lt;<a>cjwatson@ubuntu.com</a>&gt;<br>
<br>
=A0 =A0 =A0 =A0 * grub-core/osdep/freebsd/hostdisk.c (grub_util_fd_open): I=
gnore<br>
diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def<br>
index 42443bc..ec46506 100644<br>
--- a/grub-core/Makefile.core.def<br>
+++ b/grub-core/Makefile.core.def<br>
@@ -1706,6 +1706,14 @@ module =3D {<br>
=A0};<br>
<br>
=A0module =3D {<br>
+ =A0name =3D linuxefi;<br>
+ =A0efi =3D loader/i386/efi/linux.c;<br>
+ =A0efi =3D lib/cmdline.c;<br>
+ =A0enable =3D i386_efi;<br>
+ =A0enable =3D x86_64_efi;<br>
+};<br>
+<br>
+module =3D {<br>
=A0 =A0name =3D chain;<br>
=A0 =A0efi =3D loader/efi/chainloader.c;<br>
=A0 =A0i386_pc =3D loader/i386/pc/chainloader.c;<br>
diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c<br>
index be37afd..ddeca60 100644<br>
--- a/grub-core/kern/efi/mm.c<br>
+++ b/grub-core/kern/efi/mm.c<br>
@@ -49,6 +49,38 @@ static grub_efi_uintn_t finish_desc_size;<br>
=A0static grub_efi_uint32_t finish_desc_version;<br>
=A0int grub_efi_is_finished =3D 0;<br>
<br>
+/* Allocate pages below a specified address */<br>
+void *<br>
+grub_efi_allocate_pages_max (grub_efi_physical_address_t max,<br>
+ =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0grub_efi_uintn_t p=
ages)<br>
+{<br>
+ =A0grub_efi_status_t status;<br>
+ =A0grub_efi_boot_services_t *b;<br>
+ =A0grub_efi_physical_address_t address =3D max;<br>
+<br>
+ =A0if (max &gt; 0xffffffff)<br>
+ =A0 =A0return 0;<br>
+<br>
+ =A0b =3D grub_efi_system_table-&gt;boot_services;<br>
+ =A0status =3D efi_call_4 (b-&gt;allocate_pages, GRUB_EFI_ALLOCATE_MAX_ADD=
RESS, GRUB_EFI_LOADER_DATA, pages, &amp;address);<br>
+<br>
+ =A0if (status !=3D GRUB_EFI_SUCCESS)<br>
+ =A0 =A0return 0;<br>
+<br>
+ =A0if (address =3D=3D 0)<br>
+ =A0 =A0{<br>
+ =A0 =A0 =A0/* Uggh, the address 0 was allocated... This is too annoying,<=
br>
+ =A0 =A0 =A0 =A0so reallocate another one. =A0*/<br>
+ =A0 =A0 =A0address =3D max;<br>
+ =A0 =A0 =A0status =3D efi_call_4 (b-&gt;allocate_pages, GRUB_EFI_ALLOCATE=
_MAX_ADDRESS, GRUB_EFI_LOADER_DATA, pages, &amp;address);<br>
+ =A0 =A0 =A0grub_efi_free_pages (0, pages);<br>
+ =A0 =A0 =A0if (status !=3D GRUB_EFI_SUCCESS)<br>
+ =A0 =A0 =A0 return 0;<br>
+ =A0 =A0}<br>
+<br>
+ =A0return (void *) ((grub_addr_t) address);<br>
+}<br>
+<br>
=A0/* Allocate pages. Return the pointer to the first of allocated pages. =
=A0*/<br>
=A0void *<br>
=A0grub_efi_allocate_pages (grub_efi_physical_address_t address,<br>
diff --git a/grub-core/loader/i386/efi/linux.c b/grub-core/loader/i386/efi/=
linux.c<br>
new file mode 100644<br>
index 0000000..b79e632<br>
--- /dev/null<br>
+++ b/grub-core/loader/i386/efi/linux.c<br>
@@ -0,0 +1,371 @@<br>
+/*<br>
+ * =A0GRUB =A0-- =A0GRand Unified Bootloader<br>
+ * =A0Copyright (C) 2012 =A0Free Software Foundation, Inc.<br>
+ *<br>
+ * =A0GRUB is free software: you can redistribute it and/or modify<br>
+ * =A0it under the terms of the GNU General Public License as published by=
<br>
+ * =A0the Free Software Foundation, either version 3 of the License, or<br=
>
+ * =A0(at your option) any later version.<br>
+ *<br>
+ * =A0GRUB is distributed in the hope that it will be useful,<br>
+ * =A0but WITHOUT ANY WARRANTY; without even the implied warranty of<br>
+ * =A0MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. =A0See the<br>
+ * =A0GNU General Public License for more details.<br>
+ *<br>
+ * =A0You should have received a copy of the GNU General Public License<br=
>
+ * =A0along with GRUB. =A0If not, see &lt;<a href=3D"http://www.gnu.org/li=
censes/" target=3D"_blank">http://www.gnu.org/licenses/</a>&gt;.<br>
+ */<br>
+<br>
+#include &lt;grub/loader.h&gt;<br>
+#include &lt;grub/file.h&gt;<br>
+#include &lt;grub/err.h&gt;<br>
+#include &lt;grub/types.h&gt;<br>
+#include &lt;grub/mm.h&gt;<br>
+#include &lt;grub/cpu/linux.h&gt;<br>
+#include &lt;grub/command.h&gt;<br>
+#include &lt;grub/i18n.h&gt;<br>
+#include &lt;grub/lib/cmdline.h&gt;<br>
+#include &lt;grub/efi/efi.h&gt;<br>
+<br>
+GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
+<br>
+static grub_dl_t my_mod;<br>
+static int loaded;<br>
+static void *kernel_mem;<br>
+static grub_uint64_t kernel_size;<br>
+static grub_uint8_t *initrd_mem;<br>
+static grub_uint32_t handover_offset;<br>
+struct linux_kernel_params *params;<br>
+static char *linux_cmdline;<br>
+<br>
+#define BYTES_TO_PAGES(bytes) =A0 (((bytes) + 0xfff) &gt;&gt; 12)<br>
+<br>
+#define SHIM_LOCK_GUID \<br>
+ =A0{ 0x605dab50, 0xe046, 0x4300, {0xab, 0xb6, 0x3d, 0xd8, 0x10, 0xdd, 0x8=
b, 0x23} }<br>
+<br>
+struct grub_efi_shim_lock<br>
+{<br>
+ =A0grub_efi_status_t (*verify) (void *buffer, grub_uint32_t size);<br>
+};<br>
+typedef struct grub_efi_shim_lock grub_efi_shim_lock_t;<br>
+<br>
+static grub_efi_boolean_t<br>
+grub_linuxefi_secure_validate (void *data, grub_uint32_t size)<br>
+{<br>
+ =A0grub_efi_guid_t guid =3D SHIM_LOCK_GUID;<br>
+ =A0grub_efi_shim_lock_t *shim_lock;<br>
+<br>
+ =A0shim_lock =3D grub_efi_locate_protocol(&amp;guid, NULL);<br>
+<br>
+ =A0if (!shim_lock)<br>
+ =A0 =A0return 1;<br>
+<br>
+ =A0if (shim_lock-&gt;verify(data, size) =3D=3D GRUB_EFI_SUCCESS)<br>
+ =A0 =A0return 1;<br>
+<br>
+ =A0return 0;<br>
+}<br>
+<br>
+typedef void(*handover_func)(void *, grub_efi_system_table_t *, struct lin=
ux_kernel_params *);<br>
+<br>
+static grub_err_t<br>
+grub_linuxefi_boot (void)<br>
+{<br>
+ =A0handover_func hf;<br>
+ =A0int offset =3D 0;<br>
+<br>
+#ifdef __x86_64__<br>
+ =A0offset =3D 512;<br>
+#endif<br>
+<br>
+ =A0hf =3D (handover_func)((char *)kernel_mem + handover_offset + offset);=
<br>
+<br>
+ =A0asm volatile (&quot;cli&quot;);<br>
+<br>
+ =A0hf (grub_efi_image_handle, grub_efi_system_table, params);<br>
+<br>
+ =A0/* Not reached */<br>
+ =A0return GRUB_ERR_NONE;<br>
+}<br>
+<br>
+static grub_err_t<br>
+grub_linuxefi_unload (void)<br>
+{<br>
+ =A0grub_dl_unref (my_mod);<br>
+ =A0loaded =3D 0;<br>
+ =A0if (initrd_mem)<br>
+ =A0 =A0grub_efi_free_pages((grub_efi_physical_address_t)initrd_mem, BYTES=
_TO_PAGES(params-&gt;ramdisk_size));<br>
+ =A0if (linux_cmdline)<br>
+ =A0 =A0grub_efi_free_pages((grub_efi_physical_address_t)linux_cmdline, BY=
TES_TO_PAGES(params-&gt;cmdline_size + 1));<br>
+ =A0if (kernel_mem)<br>
+ =A0 =A0grub_efi_free_pages((grub_efi_physical_address_t)kernel_mem, BYTES=
_TO_PAGES(kernel_size));<br>
+ =A0if (params)<br>
+ =A0 =A0grub_efi_free_pages((grub_efi_physical_address_t)params, BYTES_TO_=
PAGES(16384));<br>
+ =A0return GRUB_ERR_NONE;<br>
+}<br>
+<br>
+static grub_err_t<br>
+grub_cmd_initrd (grub_command_t cmd __attribute__ ((unused)),<br>
+ =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 int argc, char *argv[])<br>
+{<br>
+ =A0grub_file_t *files =3D 0;<br>
+ =A0int i, nfiles =3D 0;<br>
+ =A0grub_size_t size =3D 0;<br>
+ =A0grub_uint8_t *ptr;<br>
+<br>
+ =A0if (argc =3D=3D 0)<br>
+ =A0 =A0{<br>
+ =A0 =A0 =A0grub_error (GRUB_ERR_BAD_ARGUMENT, N_(&quot;filename expected&=
quot;));<br>
+ =A0 =A0 =A0goto fail;<br>
+ =A0 =A0}<br>
+<br>
+ =A0if (!loaded)<br>
+ =A0 =A0{<br>
+ =A0 =A0 =A0grub_error (GRUB_ERR_BAD_ARGUMENT, N_(&quot;you need to load t=
he kernel first&quot;));<br>
+ =A0 =A0 =A0goto fail;<br>
+ =A0 =A0}<br>
+<br>
+ =A0files =3D grub_zalloc (argc * sizeof (files[0]));<br>
+ =A0if (!files)<br>
+ =A0 =A0goto fail;<br>
+<br>
+ =A0for (i =3D 0; i &lt; argc; i++)<br>
+ =A0 =A0{<br>
+ =A0 =A0 =A0grub_file_filter_disable_compression ();<br>
+ =A0 =A0 =A0files[i] =3D grub_file_open (argv[i]);<br>
+ =A0 =A0 =A0if (! files[i])<br>
+ =A0 =A0 =A0 =A0goto fail;<br>
+ =A0 =A0 =A0nfiles++;<br>
+ =A0 =A0 =A0size +=3D ALIGN_UP (grub_file_size (files[i]), 4);<br>
+ =A0 =A0}<br>
+<br>
+ =A0initrd_mem =3D grub_efi_allocate_pages_max (0x3fffffff, BYTES_TO_PAGES=
(size));<br>
+<br>
+ =A0if (!initrd_mem)<br>
+ =A0 =A0{<br>
+ =A0 =A0 =A0grub_error (GRUB_ERR_OUT_OF_MEMORY, N_(&quot;can&#39;t allocat=
e initrd&quot;));<br>
+ =A0 =A0 =A0goto fail;<br>
+ =A0 =A0}<br>
+<br>
+ =A0params-&gt;ramdisk_size =3D size;<br>
+ =A0params-&gt;ramdisk_image =3D (grub_uint32_t)(grub_uint64_t) initrd_mem=
;<br>
+<br>
+ =A0ptr =3D initrd_mem;<br>
+<br>
+ =A0for (i =3D 0; i &lt; nfiles; i++)<br>
+ =A0 =A0{<br>
+ =A0 =A0 =A0grub_ssize_t cursize =3D grub_file_size (files[i]);<br>
+ =A0 =A0 =A0if (grub_file_read (files[i], ptr, cursize) !=3D cursize)<br>
+ =A0 =A0 =A0 =A0{<br>
+ =A0 =A0 =A0 =A0 =A0if (!grub_errno)<br>
+ =A0 =A0 =A0 =A0 =A0 =A0grub_error (GRUB_ERR_FILE_READ_ERROR, N_(&quot;pre=
mature end of file %s&quot;),<br>
+ =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0argv[i]);<br>
+ =A0 =A0 =A0 =A0 =A0goto fail;<br>
+ =A0 =A0 =A0 =A0}<br>
+ =A0 =A0 =A0ptr +=3D cursize;<br>
+ =A0 =A0 =A0grub_memset (ptr, 0, ALIGN_UP_OVERHEAD (cursize, 4));<br>
+ =A0 =A0 =A0ptr +=3D ALIGN_UP_OVERHEAD (cursize, 4);<br>
+ =A0 =A0}<br>
+<br>
+ =A0params-&gt;ramdisk_size =3D size;<br>
+<br>
+ fail:<br>
+ =A0for (i =3D 0; i &lt; nfiles; i++)<br>
+ =A0 =A0grub_file_close (files[i]);<br>
+ =A0grub_free (files);<br>
+<br>
+ =A0if (initrd_mem &amp;&amp; grub_errno)<br>
+ =A0 =A0grub_efi_free_pages((grub_efi_physical_address_t)initrd_mem, BYTES=
_TO_PAGES(size));<br>
+<br>
+ =A0return grub_errno;<br>
+}<br>
+<br>
+static grub_err_t<br>
+grub_cmd_linux (grub_command_t cmd __attribute__ ((unused)),<br>
+ =A0 =A0 =A0 =A0 =A0 =A0 =A0 int argc, char *argv[])<br>
+{<br>
+ =A0grub_file_t file =3D 0;<br>
+ =A0struct linux_kernel_header lh;<br>
+ =A0grub_ssize_t len, start, filelen;<br>
+ =A0void *kernel;<br>
+<br>
+ =A0grub_dl_ref (my_mod);<br>
+<br>
+ =A0if (argc =3D=3D 0)<br>
+ =A0 =A0{<br>
+ =A0 =A0 =A0grub_error (GRUB_ERR_BAD_ARGUMENT, N_(&quot;filename expected&=
quot;));<br>
+ =A0 =A0 =A0goto fail;<br>
+ =A0 =A0}<br>
+<br>
+ =A0file =3D grub_file_open (argv[0]);<br>
+ =A0if (! file)<br>
+ =A0 =A0goto fail;<br>
+<br>
+ =A0filelen =3D grub_file_size (file);<br>
+<br>
+ =A0kernel =3D grub_malloc(filelen);<br>
+<br>
+ =A0if (!kernel)<br>
+ =A0 =A0{<br>
+ =A0 =A0 =A0grub_error (GRUB_ERR_OUT_OF_MEMORY, N_(&quot;cannot allocate k=
ernel buffer&quot;));<br>
+ =A0 =A0 =A0goto fail;<br>
+ =A0 =A0}<br>
+<br>
+ =A0if (grub_file_read (file, kernel, filelen) !=3D filelen)<br>
+ =A0 =A0{<br>
+ =A0 =A0 =A0grub_error (GRUB_ERR_FILE_READ_ERROR, N_(&quot;Can&#39;t read =
kernel %s&quot;), argv[0]);<br>
+ =A0 =A0 =A0goto fail;<br>
+ =A0 =A0}<br>
+<br>
+ =A0if (! grub_linuxefi_secure_validate (kernel, filelen))<br>
+ =A0 =A0{<br>
+ =A0 =A0 =A0grub_error (GRUB_ERR_INVALID_COMMAND, N_(&quot;%s has invalid =
signature&quot;), argv[0]);<br>
+ =A0 =A0 =A0grub_free (kernel);<br>
+ =A0 =A0 =A0goto fail;<br>
+ =A0 =A0}<br>
+<br>
+ =A0grub_file_seek (file, 0);<br>
+<br>
+ =A0grub_free(kernel);<br>
+<br>
+ =A0params =3D grub_efi_allocate_pages_max (0x3fffffff, BYTES_TO_PAGES(163=
84));<br>
+<br>
+ =A0if (! params)<br>
+ =A0 =A0{<br>
+ =A0 =A0 =A0grub_error (GRUB_ERR_OUT_OF_MEMORY, &quot;cannot allocate kern=
el parameters&quot;);<br>
+ =A0 =A0 =A0goto fail;<br>
+ =A0 =A0}<br>
+<br>
+ =A0memset (params, 0, 16384);<br>
+<br>
+ =A0if (grub_file_read (file, &amp;lh, sizeof (lh)) !=3D sizeof (lh))<br>
+ =A0 =A0{<br>
+ =A0 =A0 =A0if (!grub_errno)<br>
+ =A0 =A0 =A0 grub_error (GRUB_ERR_BAD_OS, N_(&quot;premature end of file %=
s&quot;),<br>
+ =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 argv[0]);<br>
+ =A0 =A0 =A0goto fail;<br>
+ =A0 =A0}<br>
+<br>
+ =A0if (lh.boot_flag !=3D grub_cpu_to_le16 (0xaa55))<br>
+ =A0 =A0{<br>
+ =A0 =A0 =A0grub_error (GRUB_ERR_BAD_OS, N_(&quot;invalid magic number&quo=
t;));<br>
+ =A0 =A0 =A0goto fail;<br>
+ =A0 =A0}<br>
+<br>
+ =A0if (lh.setup_sects &gt; GRUB_LINUX_MAX_SETUP_SECTS)<br>
+ =A0 =A0{<br>
+ =A0 =A0 =A0grub_error (GRUB_ERR_BAD_OS, N_(&quot;too many setup sectors&q=
uot;));<br>
+ =A0 =A0 =A0goto fail;<br>
+ =A0 =A0}<br>
+<br>
+ =A0if (lh.version &lt; grub_cpu_to_le16 (0x020b))<br>
+ =A0 =A0{<br>
+ =A0 =A0 =A0grub_error (GRUB_ERR_BAD_OS, N_(&quot;kernel too old&quot;));<=
br>
+ =A0 =A0 =A0goto fail;<br>
+ =A0 =A0}<br>
+<br>
+ =A0if (!lh.handover_offset)<br>
+ =A0 =A0{<br>
+ =A0 =A0 =A0grub_error (GRUB_ERR_BAD_OS, N_(&quot;kernel doesn&#39;t suppo=
rt EFI handover&quot;));<br>
+ =A0 =A0 =A0goto fail;<br>
+ =A0 =A0}<br>
+<br>
+ =A0linux_cmdline =3D grub_efi_allocate_pages_max(0x3fffffff,<br>
+ =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0BYTES_TO_PAGES(lh.cmdline_size + 1));<br>
+<br>
+ =A0if (!linux_cmdline)<br>
+ =A0 =A0{<br>
+ =A0 =A0 =A0grub_error (GRUB_ERR_OUT_OF_MEMORY, N_(&quot;can&#39;t allocat=
e cmdline&quot;));<br>
+ =A0 =A0 =A0goto fail;<br>
+ =A0 =A0}<br>
+<br>
+ =A0grub_memcpy (linux_cmdline, LINUX_IMAGE, sizeof (LINUX_IMAGE));<br>
+ =A0grub_create_loader_cmdline (argc, argv,<br>
+ =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0linux_cmdline =
+ sizeof (LINUX_IMAGE) - 1,<br>
+ =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 lh.cmdline_size -=
 (sizeof (LINUX_IMAGE) - 1));<br>
+<br>
+ =A0lh.cmd_line_ptr =3D (grub_uint32_t)(grub_uint64_t)linux_cmdline;<br>
+<br>
+ =A0handover_offset =3D lh.handover_offset;<br>
+<br>
+ =A0start =3D (lh.setup_sects + 1) * 512;<br>
+ =A0len =3D grub_file_size(file) - start;<br>
+<br>
+ =A0kernel_mem =3D grub_efi_allocate_pages(lh.pref_address,<br>
+ =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0BYTES_TO_PAGES(lh.init_size));<br>
+<br>
+ =A0if (!kernel_mem)<br>
+ =A0 =A0kernel_mem =3D grub_efi_allocate_pages_max(0x3fffffff,<br>
+ =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0BYTES_TO_PAGES(lh.init_size));<br>
+<br>
+ =A0if (!kernel_mem)<br>
+ =A0 =A0{<br>
+ =A0 =A0 =A0grub_error (GRUB_ERR_OUT_OF_MEMORY, N_(&quot;can&#39;t allocat=
e kernel&quot;));<br>
+ =A0 =A0 =A0goto fail;<br>
+ =A0 =A0}<br>
+<br>
+ =A0if (grub_file_seek (file, start) =3D=3D (grub_off_t) -1)<br>
+ =A0 =A0{<br>
+ =A0 =A0 =A0grub_error (GRUB_ERR_BAD_OS, N_(&quot;premature end of file %s=
&quot;),<br>
+ =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 argv[0]);<br>
+ =A0 =A0 =A0goto fail;<br>
+ =A0 =A0}<br>
+<br>
+ =A0if (grub_file_read (file, kernel_mem, len) !=3D len &amp;&amp; !grub_e=
rrno)<br>
+ =A0 =A0{<br>
+ =A0 =A0 =A0grub_error (GRUB_ERR_BAD_OS, N_(&quot;premature end of file %s=
&quot;),<br>
+ =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 argv[0]);<br>
+ =A0 =A0}<br>
+<br>
+ =A0if (grub_errno =3D=3D GRUB_ERR_NONE)<br>
+ =A0 =A0{<br>
+ =A0 =A0 =A0grub_loader_set (grub_linuxefi_boot, grub_linuxefi_unload, 0);=
<br>
+ =A0 =A0 =A0loaded =3D 1;<br>
+ =A0 =A0 =A0lh.code32_start =3D (grub_uint32_t)(grub_uint64_t) kernel_mem;=
<br>
+ =A0 =A0}<br>
+<br>
+ =A0memcpy(params, &amp;lh, 2 * 512);<br>
+<br>
+ =A0params-&gt;type_of_loader =3D 0x21;<br>
+<br>
+ fail:<br>
+<br>
+ =A0if (file)<br>
+ =A0 =A0grub_file_close (file);<br>
+<br>
+ =A0if (grub_errno !=3D GRUB_ERR_NONE)<br>
+ =A0 =A0{<br>
+ =A0 =A0 =A0grub_dl_unref (my_mod);<br>
+ =A0 =A0 =A0loaded =3D 0;<br>
+ =A0 =A0}<br>
+<br>
+ =A0if (linux_cmdline &amp;&amp; !loaded)<br>
+ =A0 =A0grub_efi_free_pages((grub_efi_physical_address_t)linux_cmdline, BY=
TES_TO_PAGES(lh.cmdline_size + 1));<br>
+<br>
+ =A0if (kernel_mem &amp;&amp; !loaded)<br>
+ =A0 =A0grub_efi_free_pages((grub_efi_physical_address_t)kernel_mem, BYTES=
_TO_PAGES(kernel_size));<br>
+<br>
+ =A0if (params &amp;&amp; !loaded)<br>
+ =A0 =A0grub_efi_free_pages((grub_efi_physical_address_t)params, BYTES_TO_=
PAGES(16384));<br>
+<br>
+--<br>
1.8.3.1<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"javascript:;" onclick=3D"_e(event, &#39;cvml&#39;, &#39;Grub-dev=
el@gnu.org&#39;)">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote>

--001a11c1d6a87c0adf04f0712e01--

