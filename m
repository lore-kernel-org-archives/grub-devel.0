Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gm1o1-000099-7Y
	for mharc-grub-devel@gnu.org; Tue, 22 Jan 2019 14:33:53 -0500
Received: from eggs.gnu.org ([209.51.188.92]:44976)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@suse.de>) id 1gm1ns-0007eT-4l
	for grub-devel@gnu.org; Tue, 22 Jan 2019 14:33:51 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <agraf@suse.de>) id 1gm1eB-0001Qc-UE
	for grub-devel@gnu.org; Tue, 22 Jan 2019 14:23:46 -0500
Received: from mx2.suse.de ([195.135.220.15]:37846 helo=mx1.suse.de)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <agraf@suse.de>) id 1gm1eB-0001O3-HQ
	for grub-devel@gnu.org; Tue, 22 Jan 2019 14:23:43 -0500
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
Received: from relay2.suse.de (unknown [195.135.220.254])
	by mx1.suse.de (Postfix) with ESMTP id 8F7DAB06A;
	Tue, 22 Jan 2019 16:09:20 +0000 (UTC)
Subject: Re: [PATCH v4 06/10] RISC-V: Add Linux load logic
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Daniel Kiper <dkiper@net-space.pl>
Cc: David Abdurachmanov <david.abdurachmanov@gmail.com>,
	Andreas Schwab <schwab@suse.de>, greentime <greentime@andestech.com>,
	leif.lindholm@linaro.org, atish.patra@wdc.com,
	Michael Chang <mchang@suse.com>, Alistair Francis
	<Alistair.Francis@wdc.com>, Lukas Auer <lukas.auer@aisec.fraunhofer.de>,
	Paul Walmsley <paul.walmsley@sifive.com>, rickchen36@gmail.com,
	Bin Meng <bmeng.cn@gmail.com>
References: <20181125233815.56392-1-agraf@suse.de>
	<20181125233815.56392-7-agraf@suse.de>
	<20190117122429.ri2k6x7ydd6o3kp4@tomti.i.net-space.pl>
From: Alexander Graf <agraf@suse.de>
Openpgp: preference=signencrypt
Autocrypt: addr=agraf@suse.de; prefer-encrypt=mutual; keydata=
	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
Message-ID: <977f5e45-c3eb-087c-6bc3-c7f6bb84c0b2@suse.de>
Date: Tue, 22 Jan 2019 17:09:18 +0100
User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10.14; rv:60.0)
	Gecko/20100101 Thunderbird/60.4.0
MIME-Version: 1.0
In-Reply-To: <20190117122429.ri2k6x7ydd6o3kp4@tomti.i.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x (no
	timestamps) [generic]
X-Received-From: 195.135.220.15
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 22 Jan 2019 19:33:51 -0000



On 17.01.19 13:24, Daniel Kiper wrote:
> On Mon, Nov 26, 2018 at 12:38:11AM +0100, Alexander Graf wrote:
>> We currently only support to run grub on RISC-V as UEFI payload. Ideal=
ly,
>> we also only want to support running Linux underneath as UEFI payload.
>>
>> Prepare that with a Linux boot case that is not enabled in Linux yet. =
At
>> least it will give people something to test against when they enable t=
he
>> Linux UEFI port.
>>
>> Signed-off-by: Alexander Graf <agraf@suse.de>
>> Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
>>
>> ---
>>
>> v1 -> v2:
>>
>>   - adapt to new grub_open_file() API
>>   - adapt to new grub_create_loader_cmdline() API
>>
>> v3 -> v4:
>>
>>   - Change copyright from 2013 to 2018
>>   - Coding style fixes
>> ---
>>  grub-core/loader/riscv/linux.c | 351 ++++++++++++++++++++++++++++++++=
+++++++++
>>  include/grub/riscv32/linux.h   |  41 +++++
>>  include/grub/riscv64/linux.h   |  43 +++++
>>  3 files changed, 435 insertions(+)
>>  create mode 100644 grub-core/loader/riscv/linux.c
>>  create mode 100644 include/grub/riscv32/linux.h
>>  create mode 100644 include/grub/riscv64/linux.h
>>
>> diff --git a/grub-core/loader/riscv/linux.c b/grub-core/loader/riscv/l=
inux.c
>> new file mode 100644
>> index 000000000..fc8c508c8
>> --- /dev/null
>> +++ b/grub-core/loader/riscv/linux.c
>> @@ -0,0 +1,351 @@
>> +/*
>> + *  GRUB  --  GRand Unified Bootloader
>> + *  Copyright (C) 2018  Free Software Foundation, Inc.
>> + *
>> + *  GRUB is free software: you can redistribute it and/or modify
>> + *  it under the terms of the GNU General Public License as published=
 by
>> + *  the Free Software Foundation, either version 3 of the License, or
>> + *  (at your option) any later version.
>> + *
>> + *  GRUB is distributed in the hope that it will be useful,
>> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
>> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
>> + *  GNU General Public License for more details.
>> + *
>> + *  You should have received a copy of the GNU General Public License
>> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
>> + */
>> +
>> +#include <grub/charset.h>
>> +#include <grub/command.h>
>> +#include <grub/err.h>
>> +#include <grub/file.h>
>> +#include <grub/fdt.h>
>> +#include <grub/linux.h>
>> +#include <grub/loader.h>
>> +#include <grub/mm.h>
>> +#include <grub/types.h>
>> +#include <grub/cpu/linux.h>
>> +#include <grub/efi/efi.h>
>> +#include <grub/efi/fdtload.h>
>> +#include <grub/efi/memory.h>
>> +#include <grub/efi/pe32.h>
>> +#include <grub/i18n.h>
>> +#include <grub/lib/cmdline.h>
>> +
>> +GRUB_MOD_LICENSE ("GPLv3+");
>> +
>> +static grub_dl_t my_mod;
>> +static int loaded;
>> +
>> +static void *kernel_addr;
>> +static grub_uint64_t kernel_size;
>> +
>> +static char *linux_args;
>> +static grub_uint32_t cmdline_size;
>> +
>> +static grub_addr_t initrd_start;
>> +static grub_addr_t initrd_end;
>> +
>> +grub_err_t
>> +grub_arch_efi_linux_check_image (struct linux_riscv_kernel_header * l=
h)
>> +{
>> +  if (lh->magic !=3D GRUB_LINUX_RISCV_MAGIC_SIGNATURE)
>> +    return grub_error(GRUB_ERR_BAD_OS, "invalid magic number");
>> +
>> +  if ((lh->code0 & 0xffff) !=3D GRUB_PE32_MAGIC)
>> +    return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
>> +		       N_("plain image kernel not supported - rebuild with CONFIG_(=
U)EFI_STUB enabled"));
>> +
>> +  grub_dprintf ("linux", "UEFI stub kernel:\n");
>> +  grub_dprintf ("linux", "PE/COFF header @ %08x\n", lh->hdr_offset);
>> +
>> +  return GRUB_ERR_NONE;
>> +}
>> +
>> +static grub_err_t
>> +finalize_params_linux (void)
>> +{
>> +  int node, retval;
>> +
>=20
> Please drop this empty line.
>=20
>> +  void *fdt;
>> +
>> +  fdt =3D grub_fdt_load (0x400);
>=20
> Why this number? Please define constant or add a comment here.
> Whichever is better. And I can see the same value in ARM64. So,
> maybe it is worth using the same constant here and there. Anyway,
> please fix it somehow.

This file is a 1:1 copy from the arm version. Ideally, they should get
merged eventually. But any issues you found here apply similarly to the
arm copy.

>=20
>> +  if (!fdt)
>> +    goto failure;
>> +
>> +  node =3D grub_fdt_find_subnode (fdt, 0, "chosen");
>> +  if (node < 0)
>> +    node =3D grub_fdt_add_subnode (fdt, 0, "chosen");
>> +
>> +  if (node < 1)
>> +    goto failure;
>> +
>> +  /* Set initrd info */
>> +  if (initrd_start && initrd_end > initrd_start)
>> +    {
>> +      grub_dprintf ("linux", "Initrd @ %p-%p\n",
>> +		    (void *) initrd_start, (void *) initrd_end);
>> +
>> +      retval =3D grub_fdt_set_prop64 (fdt, node, "linux,initrd-start"=
,
>> +				    initrd_start);
>> +      if (retval)
>> +	goto failure;
>> +      retval =3D grub_fdt_set_prop64 (fdt, node, "linux,initrd-end",
>> +				    initrd_end);
>> +      if (retval)
>> +	goto failure;
>> +    }
>> +
>> +  if (grub_fdt_install() !=3D GRUB_ERR_NONE)
>> +    goto failure;
>> +
>> +  return GRUB_ERR_NONE;
>> +
>> + failure:
>=20
> s/failure/fail/?

Why? I mean, sure, I can change it. But why?

>=20
>> +  grub_fdt_unload();
>=20
> s/grub_fdt_unload()/grub_fdt_unload ()/ May I ask you to fix similar
> mistakes in the other patches too?

Can you please write a checkpatch.pl or similar to catch them? At this
point, all those coding style issues just add to frustration on both
sides I think. To me, the GNU style comes very close in uglyness to the
TianoCore one - and my fingers just simply refuse to naturally adhere to =
it.

That said, same as above. This is a copy from the arm64 linux.c.

>=20
>> +  return grub_error(GRUB_ERR_BAD_OS, "failed to install/update FDT");
>> +}
>> +
>> +grub_err_t
>> +grub_arch_efi_linux_boot_image (grub_addr_t addr, grub_size_t size, c=
har *args)
>> +{
>> +  grub_efi_memory_mapped_device_path_t *mempath;
>> +  grub_efi_handle_t image_handle;
>> +  grub_efi_boot_services_t *b;
>> +  grub_efi_status_t status;
>> +  grub_efi_loaded_image_t *loaded_image;
>> +  int len;
>> +
>> +  mempath =3D grub_malloc (2 * sizeof (grub_efi_memory_mapped_device_=
path_t));
>> +  if (!mempath)
>> +    return grub_errno;
>> +
>> +  mempath[0].header.type =3D GRUB_EFI_HARDWARE_DEVICE_PATH_TYPE;
>> +  mempath[0].header.subtype =3D GRUB_EFI_MEMORY_MAPPED_DEVICE_PATH_SU=
BTYPE;
>> +  mempath[0].header.length =3D grub_cpu_to_le16_compile_time (sizeof =
(*mempath));
>> +  mempath[0].memory_type =3D GRUB_EFI_LOADER_DATA;
>> +  mempath[0].start_address =3D addr;
>> +  mempath[0].end_address =3D addr + size;
>> +
>> +  mempath[1].header.type =3D GRUB_EFI_END_DEVICE_PATH_TYPE;
>> +  mempath[1].header.subtype =3D GRUB_EFI_END_ENTIRE_DEVICE_PATH_SUBTY=
PE;
>> +  mempath[1].header.length =3D sizeof (grub_efi_device_path_t);
>> +
>> +  b =3D grub_efi_system_table->boot_services;
>> +  status =3D b->load_image (0, grub_efi_image_handle,
>> +			  (grub_efi_device_path_t *) mempath,
>> +			  (void *) addr, size, &image_handle);
>> +  if (status !=3D GRUB_EFI_SUCCESS)
>> +    return grub_error (GRUB_ERR_BAD_OS, "cannot load image");
>> +
>> +  grub_dprintf ("linux", "linux command line: '%s'\n", args);
>> +
>> +  /* Convert command line to UCS-2 */
>> +  loaded_image =3D grub_efi_get_loaded_image (image_handle);
>> +  loaded_image->load_options_size =3D len =3D
>> +    (grub_strlen (args) + 1) * sizeof (grub_efi_char16_t);
>> +  loaded_image->load_options =3D
>> +    grub_efi_allocate_any_pages (GRUB_EFI_BYTES_TO_PAGES (loaded_imag=
e->load_options_size));
>> +  if (!loaded_image->load_options)
>> +    return grub_errno;
>=20
> I am afraid that grub_errno may not be set by
> grub_efi_allocate_any_pages() to correct value.

True. What is the intended fix? Have the efi helpers set errno or set
errno here? Leif?

>=20
>> +  loaded_image->load_options_size =3D
>> +    2 * grub_utf8_to_utf16 (loaded_image->load_options, len,
>> +			    (grub_uint8_t *) args, len, NULL);
>> +
>> +  grub_dprintf ("linux", "starting image %p\n", image_handle);
>> +  status =3D b->start_image (image_handle, 0, NULL);
>> +
>> +  /* When successful, not reached */
>> +  b->unload_image (image_handle);
>> +  grub_efi_free_pages ((grub_addr_t) loaded_image->load_options,
>> +		       GRUB_EFI_BYTES_TO_PAGES (loaded_image->load_options_size));
>> +
>> +  return grub_errno;
>=20
> This return value seems wrong too.

Same question as above, yes.

>=20
>> +}
>> +
>> +static grub_err_t
>> +grub_linux_boot (void)
>> +{
>> +  if (finalize_params_linux () !=3D GRUB_ERR_NONE)
>> +    return grub_errno;
>=20
> Could you double check that grub_errno is set correctly by
> finalize_params_linux()?

That one too I would defer to Leif.

>=20
>> +  return (grub_arch_efi_linux_boot_image((grub_addr_t)kernel_addr,
>> +                                         kernel_size, linux_args));
>> +}
>> +
>> +static grub_err_t
>> +grub_linux_unload (void)
>> +{
>> +  grub_dl_unref (my_mod);
>=20
> I think that would be safer if you call grub_dl_unref() just before ret=
urn
> at the end of this function.

Same.

>=20
>> +  loaded =3D 0;
>> +  if (initrd_start)
>> +    grub_efi_free_pages ((grub_efi_physical_address_t) initrd_start,
>> +			 GRUB_EFI_BYTES_TO_PAGES (initrd_end - initrd_start));
>> +  initrd_start =3D initrd_end =3D 0;
>> +  grub_free (linux_args);
>> +  if (kernel_addr)
>> +    grub_efi_free_pages ((grub_addr_t) kernel_addr,
>> +			 GRUB_EFI_BYTES_TO_PAGES (kernel_size));
>> +  grub_fdt_unload ();
>> +  return GRUB_ERR_NONE;
>> +}
>> +
>> +static grub_err_t
>> +grub_cmd_initrd (grub_command_t cmd __attribute__ ((unused)),
>> +		 int argc, char *argv[])
>> +{
>> +  struct grub_linux_initrd_context initrd_ctx =3D { 0, 0, 0 };
>> +  int initrd_size, initrd_pages;
>> +  void *initrd_mem =3D NULL;
>> +
>> +  if (argc =3D=3D 0)
>> +    {
>> +      grub_error (GRUB_ERR_BAD_ARGUMENT, N_("filename expected"));
>> +      goto fail;
>> +    }
>> +
>> +  if (!loaded)
>> +    {
>> +      grub_error (GRUB_ERR_BAD_ARGUMENT,
>> +		  N_("you need to load the kernel first"));
>> +      goto fail;
>> +    }
>> +
>> +  if (grub_initrd_init (argc, argv, &initrd_ctx))
>> +    goto fail;
>> +
>> +  initrd_size =3D grub_get_initrd_size (&initrd_ctx);
>> +  grub_dprintf ("linux", "Loading initrd\n");
>> +
>> +  initrd_pages =3D (GRUB_EFI_BYTES_TO_PAGES (initrd_size));
>> +  initrd_mem =3D grub_efi_allocate_any_pages (initrd_pages);
>> +  if (!initrd_mem)
>> +    {
>> +      grub_error (GRUB_ERR_OUT_OF_MEMORY, N_("out of memory"));
>> +      goto fail;
>> +    }
>> +
>> +  if (grub_initrd_load (&initrd_ctx, argv, initrd_mem))
>> +    goto fail;
>> +
>> +  initrd_start =3D (grub_addr_t) initrd_mem;
>> +  initrd_end =3D initrd_start + initrd_size;
>> +  grub_dprintf ("linux", "[addr=3D%p, size=3D0x%x]\n",
>> +		(void *) initrd_start, initrd_size);
>> +
>> + fail:
>> +  grub_initrd_close (&initrd_ctx);
>> +  if (initrd_mem && !initrd_start)
>> +    grub_efi_free_pages ((grub_addr_t) initrd_mem, initrd_pages);
>> +
>> +  return grub_errno;
>=20
> Again, is grub_errno value correct here?

Same.

>=20
>> +}
>> +
>> +static grub_err_t
>> +grub_cmd_linux (grub_command_t cmd __attribute__ ((unused)),
>> +		int argc, char *argv[])
>> +{
>> +  grub_file_t file =3D 0;
>> +  struct linux_riscv_kernel_header lh;
>> +
>> +  grub_dl_ref (my_mod);
>> +
>> +  if (argc =3D=3D 0)
>> +    {
>> +      grub_error (GRUB_ERR_BAD_ARGUMENT, N_("filename expected"));
>> +      goto fail;
>> +    }
>> +
>> +  file =3D grub_file_open (argv[0], GRUB_FILE_TYPE_LINUX_KERNEL);
>> +  if (!file)
>> +    goto fail;
>> +
>> +  kernel_size =3D grub_file_size (file);
>> +
>> +  if (grub_file_read (file, &lh, sizeof (lh)) < (long) sizeof (lh))
>> +    return grub_errno;
>> +
>> +  if (grub_arch_efi_linux_check_image (&lh) !=3D GRUB_ERR_NONE)
>> +    goto fail;
>> +
>> +  grub_loader_unset();
>> +
>> +  grub_dprintf ("linux", "kernel file size: %lld\n", (long long) kern=
el_size);
>> +  kernel_addr =3D grub_efi_allocate_any_pages (GRUB_EFI_BYTES_TO_PAGE=
S (kernel_size));
>> +  grub_dprintf ("linux", "kernel numpages: %lld\n",
>> +		(long long) GRUB_EFI_BYTES_TO_PAGES (kernel_size));
>> +  if (!kernel_addr)
>> +    {
>> +      grub_error (GRUB_ERR_OUT_OF_MEMORY, N_("out of memory"));
>> +      goto fail;
>> +    }
>> +
>> +  grub_file_seek (file, 0);
>> +  if (grub_file_read (file, kernel_addr, kernel_size)
>> +      < (grub_int64_t) kernel_size)
>> +    {
>> +      if (!grub_errno)
>> +	grub_error (GRUB_ERR_BAD_OS, N_("premature end of file %s"), argv[0]=
);
>> +      goto fail;
>> +    }
>> +
>> +  grub_dprintf ("linux", "kernel @ %p\n", kernel_addr);
>> +
>> +  cmdline_size =3D grub_loader_cmdline_size (argc, argv) + sizeof (LI=
NUX_IMAGE);
>> +  linux_args =3D grub_malloc (cmdline_size);
>> +  if (!linux_args)
>> +    {
>> +      grub_error (GRUB_ERR_OUT_OF_MEMORY, N_("out of memory"));
>> +      goto fail;
>> +    }
>> +  grub_memcpy (linux_args, LINUX_IMAGE, sizeof (LINUX_IMAGE));
>> +  grub_create_loader_cmdline (argc, argv,
>> +			      linux_args + sizeof (LINUX_IMAGE) - 1,
>> +			      cmdline_size,
>> +			      GRUB_VERIFY_KERNEL_CMDLINE);
>> +
>> +  if (grub_errno =3D=3D GRUB_ERR_NONE)
>> +    {
>> +      grub_loader_set (grub_linux_boot, grub_linux_unload, 0);
>> +      loaded =3D 1;
>> +    }
>> +
>> + fail:
>> +  if (file)
>> +    grub_file_close (file);
>> +
>> +  if (grub_errno !=3D GRUB_ERR_NONE)
>> +    {
>> +      grub_dl_unref (my_mod);
>> +      loaded =3D 0;
>> +    }
>> +
>> +  if (linux_args && !loaded)
>> +    grub_free (linux_args);
>> +
>> +  if (kernel_addr && !loaded)
>> +    grub_efi_free_pages ((grub_addr_t) kernel_addr,
>> +			 GRUB_EFI_BYTES_TO_PAGES (kernel_size));
>> +
>> +  return grub_errno;
>> +}
>> +
>> +static grub_command_t cmd_linux, cmd_initrd;
>> +
>> +GRUB_MOD_INIT (linux)
>> +{
>> +  cmd_linux =3D grub_register_command ("linux", grub_cmd_linux, 0,
>> +				     N_("Load Linux."));
>> +  cmd_initrd =3D grub_register_command ("initrd", grub_cmd_initrd, 0,
>> +				      N_("Load initrd."));
>> +  my_mod =3D mod;
>> +}
>> +
>> +GRUB_MOD_FINI (linux)
>> +{
>> +  grub_unregister_command (cmd_linux);
>> +  grub_unregister_command (cmd_initrd);
>> +}
>> diff --git a/include/grub/riscv32/linux.h b/include/grub/riscv32/linux=
.h
>> new file mode 100644
>> index 000000000..9d15ff5c1
>> --- /dev/null
>> +++ b/include/grub/riscv32/linux.h
>> @@ -0,0 +1,41 @@
>> +/*
>> + *  GRUB  --  GRand Unified Bootloader
>> + *  Copyright (C) 2018  Free Software Foundation, Inc.
>> + *
>> + *  GRUB is free software: you can redistribute it and/or modify
>> + *  it under the terms of the GNU General Public License as published=
 by
>> + *  the Free Software Foundation, either version 3 of the License, or
>> + *  (at your option) any later version.
>> + *
>> + *  GRUB is distributed in the hope that it will be useful,
>> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
>> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
>> + *  GNU General Public License for more details.
>> + *
>> + *  You should have received a copy of the GNU General Public License
>> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
>> + */
>> +
>> +#ifndef GRUB_RISCV32_LINUX_HEADER
>> +#define GRUB_RISCV32_LINUX_HEADER 1
>> +
>> +#define GRUB_LINUX_RISCV_MAGIC_SIGNATURE 0x52534356 /* 'RSCV' */
>> +
>> +/* From linux/Documentation/riscv/booting.txt */
>> +struct linux_riscv_kernel_header
>> +{
>> +  grub_uint32_t code0;		/* Executable code */
>> +  grub_uint32_t code1;		/* Executable code */
>> +  grub_uint64_t text_offset;    /* Image load offset */
>=20
> Tabs instead of spaces please.
>=20
>> +  grub_uint64_t res0;		/* reserved */
>> +  grub_uint64_t res1;		/* reserved */
>> +  grub_uint64_t res2;		/* reserved */
>> +  grub_uint64_t res3;		/* reserved */
>> +  grub_uint64_t res4;		/* reserved */
>> +  grub_uint32_t magic;		/* Magic number, little endian, "RSCV" */
>> +  grub_uint32_t hdr_offset;	/* Offset of PE/COFF header */
>=20
> Wrong number of tabs?

Looks correct in my editor?

>=20
>> +};
>> +
>> +# define linux_arch_kernel_header linux_riscv_kernel_header
>> +
>> +#endif /* ! GRUB_RISCV32_LINUX_HEADER */
>> diff --git a/include/grub/riscv64/linux.h b/include/grub/riscv64/linux=
.h
>> new file mode 100644
>> index 000000000..ef71742fb
>> --- /dev/null
>> +++ b/include/grub/riscv64/linux.h
>> @@ -0,0 +1,43 @@
>> +/*
>> + *  GRUB  --  GRand Unified Bootloader
>> + *  Copyright (C) 2018  Free Software Foundation, Inc.
>> + *
>> + *  GRUB is free software: you can redistribute it and/or modify
>> + *  it under the terms of the GNU General Public License as published=
 by
>> + *  the Free Software Foundation, either version 3 of the License, or
>> + *  (at your option) any later version.
>> + *
>> + *  GRUB is distributed in the hope that it will be useful,
>> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
>> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
>> + *  GNU General Public License for more details.
>> + *
>> + *  You should have received a copy of the GNU General Public License
>> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
>> + */
>> +
>> +#ifndef GRUB_RISCV64_LINUX_HEADER
>> +#define GRUB_RISCV64_LINUX_HEADER 1
>> +
>> +#define GRUB_LINUX_RISCV_MAGIC_SIGNATURE 0x52534356 /* 'RSCV' */
>> +
>> +#define GRUB_EFI_PE_MAGIC	0x5A4D
>> +
>> +/* From linux/Documentation/riscv/booting.txt */
>> +struct linux_riscv_kernel_header
>> +{
>> +  grub_uint32_t code0;		/* Executable code */
>> +  grub_uint32_t code1;		/* Executable code */
>> +  grub_uint64_t text_offset;    /* Image load offset */
>=20
> Ditto.

Sure, happy to fix whitespace :)


Alex

