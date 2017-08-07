Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1deiim-0006sL-FR
	for mharc-grub-devel@gnu.org; Mon, 07 Aug 2017 10:09:28 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60093)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1deiih-0006oQ-66
	for grub-devel@gnu.org; Mon, 07 Aug 2017 10:09:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1deiid-0007j3-Jb
	for grub-devel@gnu.org; Mon, 07 Aug 2017 10:09:23 -0400
Received: from mail-yw0-x241.google.com ([2607:f8b0:4002:c05::241]:35864)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1deiid-0007id-Cm
	for grub-devel@gnu.org; Mon, 07 Aug 2017 10:09:19 -0400
Received: by mail-yw0-x241.google.com with SMTP id n83so345130ywn.3
	for <grub-devel@gnu.org>; Mon, 07 Aug 2017 07:09:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=sWQhHFZsJAkrQnY7ihHIJwgK5bNP3XwRLHWUNl7uEoY=;
	b=npKSPheqttdd1Ej/1MMtle1CUsPSxnVsg27Lt0CUym9fCvBHM79tU9dYBq3dVHLV9c
	xxulgiyQLgff7TUvaexymS9I62zYE7RFGOtMAGIqXidbhEr8k9U2szw6OiePtgcIfZyj
	HFKYIuqt1ClLFV/ijEIEvZcrqSzbLaBEYB+9Ru50UqfTUP6B/5U69RakOK+rh6e3S02f
	jlnn55/4UeZcBKaTR3MNt5vXfBBk3lx6tzoF7AGacbe1xuNYMTrDg5tkvr0W1CwuDDHy
	YcT8eozRfslg9/3YVw9OhrrXcfiFqTSKAETWBMVfYq/668v52J1GkB1vtUq9qQgboSPa
	FqSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=sWQhHFZsJAkrQnY7ihHIJwgK5bNP3XwRLHWUNl7uEoY=;
	b=V3D2fHmz2Y8oCOJtJE7JkAyv0R+Y8hdOTmEUlsEOZVaIVqvb/QVZHb6xDJB4S1Js2E
	SLXGhDGF9XF2dvzywj8vuqhj0akN9l2agXSSz5eyLNT6lcfD5imw8B58lUCjIX4TGSyv
	yyBcV8rA1wtnMZ9uw9HgEOt1ZoHYu8XNaJXYthEX7LqMQfQl5Y3kf5bHyz4rMo0rzfh3
	aULMLdMHFxkf3ulrjSiGhziAhSma+aEzf63C9J8V29Z9c/tKlnJ7WrDOMJO0jDKLG6oJ
	bjbCqA/tgiaS0EmdkiIkUSC2vD8GLl/COs8B1p2LPJvuDVaU+pshXhBbLy15Q7o51Bc9
	4NXg==
X-Gm-Message-State: AHYfb5g42Xb/QWlOPt6b610mVqE9Kl+MENZwu2/YZ0szDwkA+6L0h0Ya
	1NSsiu8lidVH096cu34khx9I06OunzaM
X-Received: by 10.13.236.129 with SMTP id v123mr520991ywe.345.1502114958623;
	Mon, 07 Aug 2017 07:09:18 -0700 (PDT)
MIME-Version: 1.0
References: <20170803100432.29913-1-leif.lindholm@linaro.org>
	<20170803100432.29913-13-leif.lindholm@linaro.org>
In-Reply-To: <20170803100432.29913-13-leif.lindholm@linaro.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 07 Aug 2017 14:09:08 +0000
Message-ID: <CAEaD8JMCacjaPpAKpNnUdMhO7RMujwH94zJ1sa0CaOSLwtmijg@mail.gmail.com>
Subject: Re: [PATCH v2 12/14] arm: delete unused efi support from loader/arm
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <dkiper@net-space.pl>
Content-Type: multipart/alternative; boundary="94eb2c0859c8854b4505562a64c2"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::241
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
X-List-Received-Date: Mon, 07 Aug 2017 14:09:26 -0000

--94eb2c0859c8854b4505562a64c2
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

LGTM

Le Thu, Aug 3, 2017 =C3=A0 12:11 PM, Leif Lindholm <leif.lindholm@linaro.or=
g> a
=C3=A9crit :

> The 32-bit arm efi port now shares the 64-bit linux loader, so delete
> the now unused bits from the 32-bit linux loader.
>
> This in turn leaves the grub-core/kern/arm/efi/misc.c unused, so
> delete that too.
>
> Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> ---
>  grub-core/Makefile.am         |   1 -
>  grub-core/kern/arm/efi/misc.c | 202
> ------------------------------------------
>  grub-core/loader/arm/linux.c  |  28 ------
>  include/grub/arm/efi/loader.h |  26 ------
>  include/grub/arm/linux.h      |  16 ----
>  5 files changed, 273 deletions(-)
>  delete mode 100644 grub-core/kern/arm/efi/misc.c
>  delete mode 100644 include/grub/arm/efi/loader.h
>
> diff --git a/grub-core/Makefile.am b/grub-core/Makefile.am
> index 622f946f5..cd3424c07 100644
> --- a/grub-core/Makefile.am
> +++ b/grub-core/Makefile.am
> @@ -256,7 +256,6 @@ KERNEL_HEADER_FILES +=3D
> $(top_srcdir)/include/grub/fdtbus.h
>  endif
>
>  if COND_arm_efi
> -KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/arm/efi/loader.h
>  KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/efi/efi.h
>  KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/efi/disk.h
>  KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/arm/system.h
> diff --git a/grub-core/kern/arm/efi/misc.c b/grub-core/kern/arm/efi/misc.=
c
> deleted file mode 100644
> index 7cd41842a..000000000
> --- a/grub-core/kern/arm/efi/misc.c
> +++ /dev/null
> @@ -1,202 +0,0 @@
> -/* misc.c - various system functions for an arm-based EFI system */
> -/*
> - *  GRUB  --  GRand Unified Bootloader
> - *  Copyright (C) 2013 Free Software Foundation, Inc.
> - *
> - *  GRUB is free software: you can redistribute it and/or modify
> - *  it under the terms of the GNU General Public License as published by
> - *  the Free Software Foundation, either version 3 of the License, or
> - *  (at your option) any later version.
> - *
> - *  GRUB is distributed in the hope that it will be useful,
> - *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> - *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> - *  GNU General Public License for more details.
> - *
> - *  You should have received a copy of the GNU General Public License
> - *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> - */
> -
> -#include <grub/misc.h>
> -#include <grub/mm.h>
> -#include <grub/cpu/linux.h>
> -#include <grub/cpu/system.h>
> -#include <grub/efi/efi.h>
> -#include <grub/machine/loader.h>
> -
> -static inline grub_size_t
> -page_align (grub_size_t size)
> -{
> -  return (size + (1 << 12) - 1) & (~((1 << 12) - 1));
> -}
> -
> -/* Find the optimal number of pages for the memory map. Is it better to
> -   move this code to efi/mm.c?  */
> -static grub_efi_uintn_t
> -find_mmap_size (void)
> -{
> -  static grub_efi_uintn_t mmap_size =3D 0;
> -
> -  if (mmap_size !=3D 0)
> -    return mmap_size;
> -
> -  mmap_size =3D (1 << 12);
> -  while (1)
> -    {
> -      int ret;
> -      grub_efi_memory_descriptor_t *mmap;
> -      grub_efi_uintn_t desc_size;
> -
> -      mmap =3D grub_malloc (mmap_size);
> -      if (! mmap)
> -       return 0;
> -
> -      ret =3D grub_efi_get_memory_map (&mmap_size, mmap, 0, &desc_size, =
0);
> -      grub_free (mmap);
> -
> -      if (ret < 0)
> -       {
> -         grub_error (GRUB_ERR_IO, "cannot get memory map");
> -         return 0;
> -       }
> -      else if (ret > 0)
> -       break;
> -
> -      mmap_size +=3D (1 << 12);
> -    }
> -
> -  /* Increase the size a bit for safety, because GRUB allocates more on
> -     later, and EFI itself may allocate more.  */
> -  mmap_size +=3D (1 << 12);
> -
> -  return page_align (mmap_size);
> -}
> -
> -#define NEXT_MEMORY_DESCRIPTOR(desc, size)      \
> -  ((grub_efi_memory_descriptor_t *) ((char *) (desc) + (size)))
> -#define PAGE_SHIFT 12
> -
> -void *
> -grub_efi_allocate_loader_memory (grub_uint32_t min_offset, grub_uint32_t
> size)
> -{
> -  grub_efi_uintn_t desc_size;
> -  grub_efi_memory_descriptor_t *mmap, *mmap_end;
> -  grub_efi_uintn_t mmap_size, tmp_mmap_size;
> -  grub_efi_memory_descriptor_t *desc;
> -  void *mem =3D NULL;
> -  grub_addr_t min_start =3D 0;
> -
> -  mmap_size =3D find_mmap_size();
> -  if (!mmap_size)
> -    return NULL;
> -
> -  mmap =3D grub_malloc(mmap_size);
> -  if (!mmap)
> -    return NULL;
> -
> -  tmp_mmap_size =3D mmap_size;
> -  if (grub_efi_get_memory_map (&tmp_mmap_size, mmap, 0, &desc_size, 0) <=
=3D
> 0)
> -    {
> -      grub_error (GRUB_ERR_IO, "cannot get memory map");
> -      goto fail;
> -    }
> -
> -  mmap_end =3D NEXT_MEMORY_DESCRIPTOR (mmap, tmp_mmap_size);
> -  /* Find lowest accessible RAM location */
> -  {
> -    int found =3D 0;
> -    for (desc =3D mmap ; !found && (desc < mmap_end) ;
> -        desc =3D NEXT_MEMORY_DESCRIPTOR(desc, desc_size))
> -      {
> -       switch (desc->type)
> -         {
> -         case GRUB_EFI_CONVENTIONAL_MEMORY:
> -         case GRUB_EFI_LOADER_CODE:
> -         case GRUB_EFI_LOADER_DATA:
> -           min_start =3D desc->physical_start + min_offset;
> -           found =3D 1;
> -           break;
> -         default:
> -           break;
> -         }
> -      }
> -  }
> -
> -  /* First, find free pages for the real mode code
> -     and the memory map buffer.  */
> -  for (desc =3D mmap ; desc < mmap_end ;
> -       desc =3D NEXT_MEMORY_DESCRIPTOR(desc, desc_size))
> -    {
> -      grub_uint64_t start, end;
> -
> -      grub_dprintf("mm", "%s: 0x%08x bytes @ 0x%08x\n",
> -                  __FUNCTION__,
> -                  (grub_uint32_t) (desc->num_pages << PAGE_SHIFT),
> -                  (grub_uint32_t) (desc->physical_start));
> -
> -      if (desc->type !=3D GRUB_EFI_CONVENTIONAL_MEMORY)
> -       continue;
> -
> -      start =3D desc->physical_start;
> -      end =3D start + (desc->num_pages << PAGE_SHIFT);
> -      grub_dprintf("mm", "%s: start=3D0x%016llx, end=3D0x%016llx\n",
> -                 __FUNCTION__, start, end);
> -      start =3D start < min_start ? min_start : start;
> -      if (start + size > end)
> -       continue;
> -      grub_dprintf("mm", "%s: let's allocate some (0x%x) pages @
> 0x%08x...\n",
> -                 __FUNCTION__, (size >> PAGE_SHIFT), (grub_addr_t) start=
);
> -      mem =3D grub_efi_allocate_pages (start, (size >> PAGE_SHIFT) + 1);
> -      grub_dprintf("mm", "%s: retval=3D0x%08x\n",
> -                  __FUNCTION__, (grub_addr_t) mem);
> -      if (! mem)
> -       {
> -         grub_error (GRUB_ERR_OUT_OF_MEMORY, "cannot allocate memory");
> -         goto fail;
> -       }
> -      break;
> -    }
> -
> -  if (! mem)
> -    {
> -      grub_error (GRUB_ERR_OUT_OF_MEMORY, "cannot allocate memory");
> -      goto fail;
> -    }
> -
> -  grub_free (mmap);
> -  return mem;
> -
> - fail:
> -  grub_free (mmap);
> -  return NULL;
> -}
> -
> -grub_err_t
> -grub_efi_prepare_platform (void)
> -{
> -  grub_efi_uintn_t mmap_size;
> -  grub_efi_uintn_t map_key;
> -  grub_efi_uintn_t desc_size;
> -  grub_efi_uint32_t desc_version;
> -  grub_efi_memory_descriptor_t *mmap_buf;
> -  grub_err_t err;
> -
> -  /*
> -   * Cloned from IA64
> -   * Must be done after grub_machine_fini because map_key is used by
> -   *exit_boot_services.
> -   */
> -  mmap_size =3D find_mmap_size ();
> -  if (! mmap_size)
> -    return GRUB_ERR_OUT_OF_MEMORY;
> -  mmap_buf =3D grub_efi_allocate_pages (0, page_align (mmap_size) >> 12)=
;
> -  if (! mmap_buf)
> -    return GRUB_ERR_OUT_OF_MEMORY;
> -
> -  err =3D grub_efi_finish_boot_services (&mmap_size, mmap_buf, &map_key,
> -                                      &desc_size, &desc_version);
> -  if (err !=3D GRUB_ERR_NONE)
> -    return err;
> -
> -  return GRUB_ERR_NONE;
> -}
> diff --git a/grub-core/loader/arm/linux.c b/grub-core/loader/arm/linux.c
> index 067f69894..e563eca95 100644
> --- a/grub-core/loader/arm/linux.c
> +++ b/grub-core/loader/arm/linux.c
> @@ -290,15 +290,6 @@ linux_boot (void)
>     */
>    linuxmain =3D (kernel_entry_t) linux_addr;
>
> -#ifdef GRUB_MACHINE_EFI
> -  {
> -    grub_err_t err;
> -    err =3D grub_efi_prepare_platform();
> -    if (err !=3D GRUB_ERR_NONE)
> -      return err;
> -  }
> -#endif
> -
>    grub_arm_disable_caches_mmu ();
>
>    linuxmain (0, machine_type, target_fdt);
> @@ -317,13 +308,7 @@ linux_load (const char *filename, grub_file_t file)
>
>    size =3D grub_file_size (file);
>
> -#ifdef GRUB_MACHINE_EFI
> -  linux_addr =3D (grub_addr_t) grub_efi_allocate_loader_memory
> (LINUX_PHYS_OFFSET, size);
> -  if (!linux_addr)
> -    return grub_errno;
> -#else
>    linux_addr =3D LINUX_ADDRESS;
> -#endif
>    grub_dprintf ("loader", "Loading Linux to 0x%08x\n",
>                 (grub_addr_t) linux_addr);
>
> @@ -428,20 +413,7 @@ grub_cmd_initrd (grub_command_t cmd __attribute__
> ((unused)),
>
>    size =3D grub_get_initrd_size (&initrd_ctx);
>
> -#ifdef GRUB_MACHINE_EFI
> -  if (initrd_start)
> -    grub_efi_free_pages (initrd_start,
> -                        (initrd_end - initrd_start + 0xfff) >> 12);
> -  initrd_start =3D (grub_addr_t) grub_efi_allocate_loader_memory
> (LINUX_INITRD_PHYS_OFFSET, size);
> -
> -  if (!initrd_start)
> -    {
> -      grub_error (GRUB_ERR_OUT_OF_MEMORY, N_("out of memory"));
> -      goto fail;
> -    }
> -#else
>    initrd_start =3D LINUX_INITRD_ADDRESS;
> -#endif
>
>    grub_dprintf ("loader", "Loading initrd to 0x%08x\n",
>                 (grub_addr_t) initrd_start);
> diff --git a/include/grub/arm/efi/loader.h b/include/grub/arm/efi/loader.=
h
> deleted file mode 100644
> index 4bab18e83..000000000
> --- a/include/grub/arm/efi/loader.h
> +++ /dev/null
> @@ -1,26 +0,0 @@
> -/*
> - *  GRUB  --  GRand Unified Bootloader
> - *  Copyright (C) 2013  Free Software Foundation, Inc.
> - *
> - *  GRUB is free software: you can redistribute it and/or modify
> - *  it under the terms of the GNU General Public License as published by
> - *  the Free Software Foundation, either version 3 of the License, or
> - *  (at your option) any later version.
> - *
> - *  GRUB is distributed in the hope that it will be useful,
> - *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> - *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> - *  GNU General Public License for more details.
> - *
> - *  You should have received a copy of the GNU General Public License
> - *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> - */
> -
> -#ifndef GRUB_LOADER_MACHINE_HEADER
> -#define GRUB_LOADER_MACHINE_HEADER     1
> -
> -grub_err_t EXPORT_FUNC (grub_efi_prepare_platform) (void);
> -void * EXPORT_FUNC (grub_efi_allocate_loader_memory) (grub_uint32_t
> min_offset,
> -                                                     grub_uint32_t size)=
;
> -
> -#endif /* ! GRUB_LOADER_MACHINE_HEADER */
> diff --git a/include/grub/arm/linux.h b/include/grub/arm/linux.h
> index 802090239..758e97d72 100644
> --- a/include/grub/arm/linux.h
> +++ b/include/grub/arm/linux.h
> @@ -41,20 +41,6 @@ struct grub_linux_kernel_header {
>  # define LINUX_FDT_ADDRESS    (LINUX_INITRD_ADDRESS - 0x10000)
>  # define grub_arm_firmware_get_boot_data grub_uboot_get_boot_data
>  # define grub_arm_firmware_get_machine_type grub_uboot_get_machine_type
> -#elif defined GRUB_MACHINE_EFI
> -# include <grub/efi/efi.h>
> -# include <grub/machine/loader.h>
> -/* On UEFI platforms - load the images at the lowest available address n=
ot
> -   less than *_PHYS_OFFSET from the first available memory location. */
> -# define LINUX_PHYS_OFFSET        (0x00008000)
> -# define LINUX_INITRD_PHYS_OFFSET (LINUX_PHYS_OFFSET + 0x02000000)
> -# define LINUX_FDT_PHYS_OFFSET    (LINUX_INITRD_PHYS_OFFSET - 0x10000)
> -# define grub_arm_firmware_get_boot_data
> (grub_addr_t)grub_efi_get_firmware_fdt
> -static inline grub_uint32_t
> -grub_arm_firmware_get_machine_type (void)
> -{
> -  return GRUB_ARM_MACHINE_TYPE_FDT;
> -}
>  #elif defined (GRUB_MACHINE_COREBOOT)
>  #include <grub/fdtbus.h>
>  #include <grub/machine/kernel.h>
> @@ -73,6 +59,4 @@ grub_arm_firmware_get_machine_type (void)
>  }
>  #endif
>
> -#define FDT_ADDITIONAL_ENTRIES_SIZE    0x300
> -
>  #endif /* ! GRUB_LINUX_CPU_HEADER */
> --
> 2.11.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--94eb2c0859c8854b4505562a64c2
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">LGTM</div><br><div class=3D"gmail_quote"><div dir=3D"ltr">=
Le=C2=A0Thu, Aug 3, 2017 =C3=A0=C2=A012:11 PM, Leif Lindholm &lt;<a href=3D=
"mailto:leif.lindholm@linaro.org">leif.lindholm@linaro.org</a>&gt; a =C3=A9=
crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 =
0 .8ex;border-left:1px #ccc solid;padding-left:1ex">The 32-bit arm efi port=
 now shares the 64-bit linux loader, so delete<br>
the now unused bits from the 32-bit linux loader.<br>
<br>
This in turn leaves the grub-core/kern/arm/efi/misc.c unused, so<br>
delete that too.<br>
<br>
Signed-off-by: Leif Lindholm &lt;<a href=3D"mailto:leif.lindholm@linaro.org=
" target=3D"_blank">leif.lindholm@linaro.org</a>&gt;<br>
---<br>
=C2=A0grub-core/Makefile.am=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A0=
1 -<br>
=C2=A0grub-core/kern/arm/efi/misc.c | 202 ---------------------------------=
---------<br>
=C2=A0grub-core/loader/arm/linux.c=C2=A0 |=C2=A0 28 ------<br>
=C2=A0include/grub/arm/efi/loader.h |=C2=A0 26 ------<br>
=C2=A0include/grub/arm/linux.h=C2=A0 =C2=A0 =C2=A0 |=C2=A0 16 ----<br>
=C2=A05 files changed, 273 deletions(-)<br>
=C2=A0delete mode 100644 grub-core/kern/arm/efi/misc.c<br>
=C2=A0delete mode 100644 include/grub/arm/efi/loader.h<br>
<br>
diff --git a/grub-core/Makefile.am b/grub-core/Makefile.am<br>
index 622f946f5..cd3424c07 100644<br>
--- a/grub-core/Makefile.am<br>
+++ b/grub-core/Makefile.am<br>
@@ -256,7 +256,6 @@ KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/fdt=
bus.h<br>
=C2=A0endif<br>
<br>
=C2=A0if COND_arm_efi<br>
-KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/arm/efi/loader.h<br>
=C2=A0KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/efi/efi.h<br>
=C2=A0KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/efi/disk.h<br>
=C2=A0KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/arm/system.h<br>
diff --git a/grub-core/kern/arm/efi/misc.c b/grub-core/kern/arm/efi/misc.c<=
br>
deleted file mode 100644<br>
index 7cd41842a..000000000<br>
--- a/grub-core/kern/arm/efi/misc.c<br>
+++ /dev/null<br>
@@ -1,202 +0,0 @@<br>
-/* misc.c - various system functions for an arm-based EFI system */<br>
-/*<br>
- *=C2=A0 GRUB=C2=A0 --=C2=A0 GRand Unified Bootloader<br>
- *=C2=A0 Copyright (C) 2013 Free Software Foundation, Inc.<br>
- *<br>
- *=C2=A0 GRUB is free software: you can redistribute it and/or modify<br>
- *=C2=A0 it under the terms of the GNU General Public License as published=
 by<br>
- *=C2=A0 the Free Software Foundation, either version 3 of the License, or=
<br>
- *=C2=A0 (at your option) any later version.<br>
- *<br>
- *=C2=A0 GRUB is distributed in the hope that it will be useful,<br>
- *=C2=A0 but WITHOUT ANY WARRANTY; without even the implied warranty of<br=
>
- *=C2=A0 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.=C2=A0 See th=
e<br>
- *=C2=A0 GNU General Public License for more details.<br>
- *<br>
- *=C2=A0 You should have received a copy of the GNU General Public License=
<br>
- *=C2=A0 along with GRUB.=C2=A0 If not, see &lt;<a href=3D"http://www.gnu.=
org/licenses/" rel=3D"noreferrer" target=3D"_blank">http://www.gnu.org/lice=
nses/</a>&gt;.<br>
- */<br>
-<br>
-#include &lt;grub/misc.h&gt;<br>
-#include &lt;grub/mm.h&gt;<br>
-#include &lt;grub/cpu/linux.h&gt;<br>
-#include &lt;grub/cpu/system.h&gt;<br>
-#include &lt;grub/efi/efi.h&gt;<br>
-#include &lt;grub/machine/loader.h&gt;<br>
-<br>
-static inline grub_size_t<br>
-page_align (grub_size_t size)<br>
-{<br>
-=C2=A0 return (size + (1 &lt;&lt; 12) - 1) &amp; (~((1 &lt;&lt; 12) - 1));=
<br>
-}<br>
-<br>
-/* Find the optimal number of pages for the memory map. Is it better to<br=
>
-=C2=A0 =C2=A0move this code to efi/mm.c?=C2=A0 */<br>
-static grub_efi_uintn_t<br>
-find_mmap_size (void)<br>
-{<br>
-=C2=A0 static grub_efi_uintn_t mmap_size =3D 0;<br>
-<br>
-=C2=A0 if (mmap_size !=3D 0)<br>
-=C2=A0 =C2=A0 return mmap_size;<br>
-<br>
-=C2=A0 mmap_size =3D (1 &lt;&lt; 12);<br>
-=C2=A0 while (1)<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 int ret;<br>
-=C2=A0 =C2=A0 =C2=A0 grub_efi_memory_descriptor_t *mmap;<br>
-=C2=A0 =C2=A0 =C2=A0 grub_efi_uintn_t desc_size;<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 mmap =3D grub_malloc (mmap_size);<br>
-=C2=A0 =C2=A0 =C2=A0 if (! mmap)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 ret =3D grub_efi_get_memory_map (&amp;mmap_size, mmap=
, 0, &amp;desc_size, 0);<br>
-=C2=A0 =C2=A0 =C2=A0 grub_free (mmap);<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 if (ret &lt; 0)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error (GRUB_ERR_IO, &quot;cannot ge=
t memory map&quot;);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
-=C2=A0 =C2=A0 =C2=A0 else if (ret &gt; 0)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 mmap_size +=3D (1 &lt;&lt; 12);<br>
-=C2=A0 =C2=A0 }<br>
-<br>
-=C2=A0 /* Increase the size a bit for safety, because GRUB allocates more =
on<br>
-=C2=A0 =C2=A0 =C2=A0later, and EFI itself may allocate more.=C2=A0 */<br>
-=C2=A0 mmap_size +=3D (1 &lt;&lt; 12);<br>
-<br>
-=C2=A0 return page_align (mmap_size);<br>
-}<br>
-<br>
-#define NEXT_MEMORY_DESCRIPTOR(desc, size)=C2=A0 =C2=A0 =C2=A0 \<br>
-=C2=A0 ((grub_efi_memory_descriptor_t *) ((char *) (desc) + (size)))<br>
-#define PAGE_SHIFT 12<br>
-<br>
-void *<br>
-grub_efi_allocate_loader_memory (grub_uint32_t min_offset, grub_uint32_t s=
ize)<br>
-{<br>
-=C2=A0 grub_efi_uintn_t desc_size;<br>
-=C2=A0 grub_efi_memory_descriptor_t *mmap, *mmap_end;<br>
-=C2=A0 grub_efi_uintn_t mmap_size, tmp_mmap_size;<br>
-=C2=A0 grub_efi_memory_descriptor_t *desc;<br>
-=C2=A0 void *mem =3D NULL;<br>
-=C2=A0 grub_addr_t min_start =3D 0;<br>
-<br>
-=C2=A0 mmap_size =3D find_mmap_size();<br>
-=C2=A0 if (!mmap_size)<br>
-=C2=A0 =C2=A0 return NULL;<br>
-<br>
-=C2=A0 mmap =3D grub_malloc(mmap_size);<br>
-=C2=A0 if (!mmap)<br>
-=C2=A0 =C2=A0 return NULL;<br>
-<br>
-=C2=A0 tmp_mmap_size =3D mmap_size;<br>
-=C2=A0 if (grub_efi_get_memory_map (&amp;tmp_mmap_size, mmap, 0, &amp;desc=
_size, 0) &lt;=3D 0)<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_ERR_IO, &quot;cannot get memory map&=
quot;);<br>
-=C2=A0 =C2=A0 =C2=A0 goto fail;<br>
-=C2=A0 =C2=A0 }<br>
-<br>
-=C2=A0 mmap_end =3D NEXT_MEMORY_DESCRIPTOR (mmap, tmp_mmap_size);<br>
-=C2=A0 /* Find lowest accessible RAM location */<br>
-=C2=A0 {<br>
-=C2=A0 =C2=A0 int found =3D 0;<br>
-=C2=A0 =C2=A0 for (desc =3D mmap ; !found &amp;&amp; (desc &lt; mmap_end) =
;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 desc =3D NEXT_MEMORY_DESCRIPTOR(desc, desc_siz=
e))<br>
-=C2=A0 =C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0switch (desc-&gt;type)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case GRUB_EFI_CONVENTIONAL_MEMORY:<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case GRUB_EFI_LOADER_CODE:<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case GRUB_EFI_LOADER_DATA:<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0min_start =3D desc-&gt;physical_s=
tart + min_offset;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0found =3D 1;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0default:<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
-=C2=A0 =C2=A0 =C2=A0 }<br>
-=C2=A0 }<br>
-<br>
-=C2=A0 /* First, find free pages for the real mode code<br>
-=C2=A0 =C2=A0 =C2=A0and the memory map buffer.=C2=A0 */<br>
-=C2=A0 for (desc =3D mmap ; desc &lt; mmap_end ;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0desc =3D NEXT_MEMORY_DESCRIPTOR(desc, desc_size=
))<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 grub_uint64_t start, end;<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 grub_dprintf(&quot;mm&quot;, &quot;%s: 0x%08x bytes @=
 0x%08x\n&quot;,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 __FUNCTION_=
_,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (grub_uint3=
2_t) (desc-&gt;num_pages &lt;&lt; PAGE_SHIFT),<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (grub_uint3=
2_t) (desc-&gt;physical_start));<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 if (desc-&gt;type !=3D GRUB_EFI_CONVENTIONAL_MEMORY)<=
br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 start =3D desc-&gt;physical_start;<br>
-=C2=A0 =C2=A0 =C2=A0 end =3D start + (desc-&gt;num_pages &lt;&lt; PAGE_SHI=
FT);<br>
-=C2=A0 =C2=A0 =C2=A0 grub_dprintf(&quot;mm&quot;, &quot;%s: start=3D0x%016=
llx, end=3D0x%016llx\n&quot;,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0__FUNCTION__=
, start, end);<br>
-=C2=A0 =C2=A0 =C2=A0 start =3D start &lt; min_start ? min_start : start;<b=
r>
-=C2=A0 =C2=A0 =C2=A0 if (start + size &gt; end)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>
-=C2=A0 =C2=A0 =C2=A0 grub_dprintf(&quot;mm&quot;, &quot;%s: let&#39;s allo=
cate some (0x%x) pages @ 0x%08x...\n&quot;,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0__FUNCTION__=
, (size &gt;&gt; PAGE_SHIFT), (grub_addr_t) start);<br>
-=C2=A0 =C2=A0 =C2=A0 mem =3D grub_efi_allocate_pages (start, (size &gt;&gt=
; PAGE_SHIFT) + 1);<br>
-=C2=A0 =C2=A0 =C2=A0 grub_dprintf(&quot;mm&quot;, &quot;%s: retval=3D0x%08=
x\n&quot;,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 __FUNCTION_=
_, (grub_addr_t) mem);<br>
-=C2=A0 =C2=A0 =C2=A0 if (! mem)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error (GRUB_ERR_OUT_OF_MEMORY, &quo=
t;cannot allocate memory&quot;);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0goto fail;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
-=C2=A0 =C2=A0 =C2=A0 break;<br>
-=C2=A0 =C2=A0 }<br>
-<br>
-=C2=A0 if (! mem)<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_ERR_OUT_OF_MEMORY, &quot;cannot allo=
cate memory&quot;);<br>
-=C2=A0 =C2=A0 =C2=A0 goto fail;<br>
-=C2=A0 =C2=A0 }<br>
-<br>
-=C2=A0 grub_free (mmap);<br>
-=C2=A0 return mem;<br>
-<br>
- fail:<br>
-=C2=A0 grub_free (mmap);<br>
-=C2=A0 return NULL;<br>
-}<br>
-<br>
-grub_err_t<br>
-grub_efi_prepare_platform (void)<br>
-{<br>
-=C2=A0 grub_efi_uintn_t mmap_size;<br>
-=C2=A0 grub_efi_uintn_t map_key;<br>
-=C2=A0 grub_efi_uintn_t desc_size;<br>
-=C2=A0 grub_efi_uint32_t desc_version;<br>
-=C2=A0 grub_efi_memory_descriptor_t *mmap_buf;<br>
-=C2=A0 grub_err_t err;<br>
-<br>
-=C2=A0 /*<br>
-=C2=A0 =C2=A0* Cloned from IA64<br>
-=C2=A0 =C2=A0* Must be done after grub_machine_fini because map_key is use=
d by<br>
-=C2=A0 =C2=A0*exit_boot_services.<br>
-=C2=A0 =C2=A0*/<br>
-=C2=A0 mmap_size =3D find_mmap_size ();<br>
-=C2=A0 if (! mmap_size)<br>
-=C2=A0 =C2=A0 return GRUB_ERR_OUT_OF_MEMORY;<br>
-=C2=A0 mmap_buf =3D grub_efi_allocate_pages (0, page_align (mmap_size) &gt=
;&gt; 12);<br>
-=C2=A0 if (! mmap_buf)<br>
-=C2=A0 =C2=A0 return GRUB_ERR_OUT_OF_MEMORY;<br>
-<br>
-=C2=A0 err =3D grub_efi_finish_boot_services (&amp;mmap_size, mmap_buf, &a=
mp;map_key,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp;desc_size,=
 &amp;desc_version);<br>
-=C2=A0 if (err !=3D GRUB_ERR_NONE)<br>
-=C2=A0 =C2=A0 return err;<br>
-<br>
-=C2=A0 return GRUB_ERR_NONE;<br>
-}<br>
diff --git a/grub-core/loader/arm/linux.c b/grub-core/loader/arm/linux.c<br=
>
index 067f69894..e563eca95 100644<br>
--- a/grub-core/loader/arm/linux.c<br>
+++ b/grub-core/loader/arm/linux.c<br>
@@ -290,15 +290,6 @@ linux_boot (void)<br>
=C2=A0 =C2=A0 */<br>
=C2=A0 =C2=A0linuxmain =3D (kernel_entry_t) linux_addr;<br>
<br>
-#ifdef GRUB_MACHINE_EFI<br>
-=C2=A0 {<br>
-=C2=A0 =C2=A0 grub_err_t err;<br>
-=C2=A0 =C2=A0 err =3D grub_efi_prepare_platform();<br>
-=C2=A0 =C2=A0 if (err !=3D GRUB_ERR_NONE)<br>
-=C2=A0 =C2=A0 =C2=A0 return err;<br>
-=C2=A0 }<br>
-#endif<br>
-<br>
=C2=A0 =C2=A0grub_arm_disable_caches_mmu ();<br>
<br>
=C2=A0 =C2=A0linuxmain (0, machine_type, target_fdt);<br>
@@ -317,13 +308,7 @@ linux_load (const char *filename, grub_file_t file)<br=
>
<br>
=C2=A0 =C2=A0size =3D grub_file_size (file);<br>
<br>
-#ifdef GRUB_MACHINE_EFI<br>
-=C2=A0 linux_addr =3D (grub_addr_t) grub_efi_allocate_loader_memory (LINUX=
_PHYS_OFFSET, size);<br>
-=C2=A0 if (!linux_addr)<br>
-=C2=A0 =C2=A0 return grub_errno;<br>
-#else<br>
=C2=A0 =C2=A0linux_addr =3D LINUX_ADDRESS;<br>
-#endif<br>
=C2=A0 =C2=A0grub_dprintf (&quot;loader&quot;, &quot;Loading Linux to 0x%08=
x\n&quot;,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (grub_addr_t) linux=
_addr);<br>
<br>
@@ -428,20 +413,7 @@ grub_cmd_initrd (grub_command_t cmd __attribute__ ((un=
used)),<br>
<br>
=C2=A0 =C2=A0size =3D grub_get_initrd_size (&amp;initrd_ctx);<br>
<br>
-#ifdef GRUB_MACHINE_EFI<br>
-=C2=A0 if (initrd_start)<br>
-=C2=A0 =C2=A0 grub_efi_free_pages (initrd_start,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 (initrd_end - initrd_start + 0xfff) &gt;&gt; 12);<br>
-=C2=A0 initrd_start =3D (grub_addr_t) grub_efi_allocate_loader_memory (LIN=
UX_INITRD_PHYS_OFFSET, size);<br>
-<br>
-=C2=A0 if (!initrd_start)<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_ERR_OUT_OF_MEMORY, N_(&quot;out of m=
emory&quot;));<br>
-=C2=A0 =C2=A0 =C2=A0 goto fail;<br>
-=C2=A0 =C2=A0 }<br>
-#else<br>
=C2=A0 =C2=A0initrd_start =3D LINUX_INITRD_ADDRESS;<br>
-#endif<br>
<br>
=C2=A0 =C2=A0grub_dprintf (&quot;loader&quot;, &quot;Loading initrd to 0x%0=
8x\n&quot;,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (grub_addr_t) initr=
d_start);<br>
diff --git a/include/grub/arm/efi/loader.h b/include/grub/arm/efi/loader.h<=
br>
deleted file mode 100644<br>
index 4bab18e83..000000000<br>
--- a/include/grub/arm/efi/loader.h<br>
+++ /dev/null<br>
@@ -1,26 +0,0 @@<br>
-/*<br>
- *=C2=A0 GRUB=C2=A0 --=C2=A0 GRand Unified Bootloader<br>
- *=C2=A0 Copyright (C) 2013=C2=A0 Free Software Foundation, Inc.<br>
- *<br>
- *=C2=A0 GRUB is free software: you can redistribute it and/or modify<br>
- *=C2=A0 it under the terms of the GNU General Public License as published=
 by<br>
- *=C2=A0 the Free Software Foundation, either version 3 of the License, or=
<br>
- *=C2=A0 (at your option) any later version.<br>
- *<br>
- *=C2=A0 GRUB is distributed in the hope that it will be useful,<br>
- *=C2=A0 but WITHOUT ANY WARRANTY; without even the implied warranty of<br=
>
- *=C2=A0 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.=C2=A0 See th=
e<br>
- *=C2=A0 GNU General Public License for more details.<br>
- *<br>
- *=C2=A0 You should have received a copy of the GNU General Public License=
<br>
- *=C2=A0 along with GRUB.=C2=A0 If not, see &lt;<a href=3D"http://www.gnu.=
org/licenses/" rel=3D"noreferrer" target=3D"_blank">http://www.gnu.org/lice=
nses/</a>&gt;.<br>
- */<br>
-<br>
-#ifndef GRUB_LOADER_MACHINE_HEADER<br>
-#define GRUB_LOADER_MACHINE_HEADER=C2=A0 =C2=A0 =C2=A01<br>
-<br>
-grub_err_t EXPORT_FUNC (grub_efi_prepare_platform) (void);<br>
-void * EXPORT_FUNC (grub_efi_allocate_loader_memory) (grub_uint32_t min_of=
fset,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint32_t size);<br>
-<br>
-#endif /* ! GRUB_LOADER_MACHINE_HEADER */<br>
diff --git a/include/grub/arm/linux.h b/include/grub/arm/linux.h<br>
index 802090239..758e97d72 100644<br>
--- a/include/grub/arm/linux.h<br>
+++ b/include/grub/arm/linux.h<br>
@@ -41,20 +41,6 @@ struct grub_linux_kernel_header {<br>
=C2=A0# define LINUX_FDT_ADDRESS=C2=A0 =C2=A0 (LINUX_INITRD_ADDRESS - 0x100=
00)<br>
=C2=A0# define grub_arm_firmware_get_boot_data grub_uboot_get_boot_data<br>
=C2=A0# define grub_arm_firmware_get_machine_type grub_uboot_get_machine_ty=
pe<br>
-#elif defined GRUB_MACHINE_EFI<br>
-# include &lt;grub/efi/efi.h&gt;<br>
-# include &lt;grub/machine/loader.h&gt;<br>
-/* On UEFI platforms - load the images at the lowest available address not=
<br>
-=C2=A0 =C2=A0less than *_PHYS_OFFSET from the first available memory locat=
ion. */<br>
-# define LINUX_PHYS_OFFSET=C2=A0 =C2=A0 =C2=A0 =C2=A0 (0x00008000)<br>
-# define LINUX_INITRD_PHYS_OFFSET (LINUX_PHYS_OFFSET + 0x02000000)<br>
-# define LINUX_FDT_PHYS_OFFSET=C2=A0 =C2=A0 (LINUX_INITRD_PHYS_OFFSET - 0x=
10000)<br>
-# define grub_arm_firmware_get_boot_data (grub_addr_t)grub_efi_get_firmwar=
e_fdt<br>
-static inline grub_uint32_t<br>
-grub_arm_firmware_get_machine_type (void)<br>
-{<br>
-=C2=A0 return GRUB_ARM_MACHINE_TYPE_FDT;<br>
-}<br>
=C2=A0#elif defined (GRUB_MACHINE_COREBOOT)<br>
=C2=A0#include &lt;grub/fdtbus.h&gt;<br>
=C2=A0#include &lt;grub/machine/kernel.h&gt;<br>
@@ -73,6 +59,4 @@ grub_arm_firmware_get_machine_type (void)<br>
=C2=A0}<br>
=C2=A0#endif<br>
<br>
-#define FDT_ADDITIONAL_ENTRIES_SIZE=C2=A0 =C2=A0 0x300<br>
-<br>
=C2=A0#endif /* ! GRUB_LINUX_CPU_HEADER */<br>
--<br>
2.11.0<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--94eb2c0859c8854b4505562a64c2--

