Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c8tz2-00025m-Q1
	for mharc-grub-devel@gnu.org; Mon, 21 Nov 2016 14:10:28 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60526)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1c8tz0-000254-1a
	for grub-devel@gnu.org; Mon, 21 Nov 2016 14:10:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1c8tyv-0000cO-8N
	for grub-devel@gnu.org; Mon, 21 Nov 2016 14:10:26 -0500
Received: from mail-qt0-x243.google.com ([2607:f8b0:400d:c0d::243]:35123)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1c8tyv-0000cH-1p
	for grub-devel@gnu.org; Mon, 21 Nov 2016 14:10:21 -0500
Received: by mail-qt0-x243.google.com with SMTP id m48so26713134qta.2
	for <grub-devel@gnu.org>; Mon, 21 Nov 2016 11:10:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:cc:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-transfer-encoding;
	bh=7X9VrteN4GitsECbeDvS3T5/jdZLFswnlEVwIGTgg6g=;
	b=cbeg9dINHFREMhnD/soRSZwIc6vwP7yfVFL+2TEZm477p76M9U3OSTiHQLne97xSyk
	d69oaI+5nPEit6/oUhqVqHD/wyWUA/GQEoZ8OmFKrbx/3qK/8CScdQPHNj1O7MQ2wfUC
	PZdGVAqKVAlCv+2GWb97kmV9vCcS8LZveNiUReCGkgjeZicq/bVEU/b3H1D2RLxpWgRg
	pyjqgVTqbAFseUHhHZh0oOiZAgGmg1Gl8CKmE8yzUxrRCvYHllHZDniH4+5eYp8dfKox
	/OiK3RHBzcx0rOVCH+ajqNXNM99whc/ZoTzdQCWZwVs6Z6OrY4EVLBYv23LCEjtBVRIL
	M0Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:cc:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=7X9VrteN4GitsECbeDvS3T5/jdZLFswnlEVwIGTgg6g=;
	b=nJFEpJ/3gDZg6+QRgFP2iRIRMON7VHr+jgrlx6t0peicx9IjsLmDul9Tax05oenGe3
	z2WdW6b7ZQa1T0gzGI73jv6RWl5EpdRCHuf/BNpMXTp+8XcxLxC6CVXephygx5Lt0ruE
	U0hBhPtUug10ICHYxSgdlhCVIWib0d3vWCOUhMCxHGgNRvBuQC8C0K51o5nw7rth6CtW
	3f1HJJG+0d9EJ2QeLVR4OBEnqO9gf+PUXK7Te/ZYLl8y7khlb5+pwwJw9115ekX8cHab
	3ajb4nCBiLxOgOIv3R6lnKIwtICvgeoojSRjjHSFdN9SmL7PqxzIYUjHnr20otlasxoa
	rlXg==
X-Gm-Message-State: AKaTC00UjThLxThJUehCbxNMjHZ5w8IWheQX5uiGd7Sc5OuxfSebQOXitXtguHzhx9KGIw==
X-Received: by 10.25.8.6 with SMTP id 6mr3497499lfi.48.1479755419831;
	Mon, 21 Nov 2016 11:10:19 -0800 (PST)
Received: from [192.168.1.44] (ppp109-252-90-55.pppoe.spdop.ru.
	[109.252.90.55]) by smtp.gmail.com with ESMTPSA id
	z26sm5586678lja.49.2016.11.21.11.10.18
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 21 Nov 2016 11:10:19 -0800 (PST)
Subject: Re: [PATCH v2] efi: Move fdt helper into own file
To: Alexander Graf <agraf@suse.de>, grub-devel@gnu.org
References: <1479741782-125672-1-git-send-email-agraf@suse.de>
Cc: Daniel Kiper <dkiper@net-space.pl>, leif.lindholm@linaro.org
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <4a6712d2-8f20-05cc-30a2-689dfac13ea1@gmail.com>
Date: Mon, 21 Nov 2016 22:10:18 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.4.0
MIME-Version: 1.0
In-Reply-To: <1479741782-125672-1-git-send-email-agraf@suse.de>
Content-Type: text/plain; charset=windows-1251
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400d:c0d::243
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
X-List-Received-Date: Mon, 21 Nov 2016 19:10:27 -0000

21.11.2016 18:23, Alexander Graf пишет:
> We only support FDT files with EFI on arm and arm64 systems, not
> on x86. So move the helper that finds a prepopulated FDT UUID
> into its own file and only build it for architectures where it
> also gets called.
> 
> Signed-off-by: Alexander Graf <agraf@suse.de>
> 
> ---
> 
> v1 -> v2:
> 
>   - Remove unused header includes
> ---
>  grub-core/Makefile.core.def |  2 ++
>  grub-core/kern/efi/fdt.c    | 44 ++++++++++++++++++++++++++++++++++++++++++++
>  grub-core/kern/efi/init.c   | 22 ----------------------
>  include/grub/efi/efi.h      |  2 ++
>  4 files changed, 48 insertions(+), 22 deletions(-)
>  create mode 100644 grub-core/kern/efi/fdt.c
> 
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index 21ad0dd..2dfa22a 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -212,8 +212,10 @@ kernel = {
>  
>    arm_efi = kern/arm/efi/init.c;
>    arm_efi = kern/arm/efi/misc.c;
> +  arm_efi = kern/efi/fdt.c;
>  
>    arm64_efi = kern/arm64/efi/init.c;
> +  arm64_efi = kern/efi/fdt.c;
>  
>    i386_pc = kern/i386/pc/init.c;
>    i386_pc = kern/i386/pc/mmap.c;
> diff --git a/grub-core/kern/efi/fdt.c b/grub-core/kern/efi/fdt.c
> new file mode 100644
> index 0000000..f74d505
> --- /dev/null
> +++ b/grub-core/kern/efi/fdt.c
> @@ -0,0 +1,44 @@
> +/* fdt.c - EFI Flattened Device Tree interaction */
> +/*
> + *  GRUB  --  GRand Unified Bootloader
> + *  Copyright (C) 2006,2007  Free Software Foundation, Inc.
> + *

What about this one? This is new file so it should be 2016.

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
> +#include <grub/efi/efi.h>
> +#include <grub/mm.h>
> +
> +void *
> +grub_efi_get_firmware_fdt (void)
> +{
> +  grub_efi_configuration_table_t *tables;
> +  grub_efi_guid_t fdt_guid = GRUB_EFI_DEVICE_TREE_GUID;
> +  void *firmware_fdt = NULL;
> +  unsigned int i;
> +
> +  /* Look for FDT in UEFI config tables. */
> +  tables = grub_efi_system_table->configuration_table;
> +
> +  for (i = 0; i < grub_efi_system_table->num_table_entries; i++)
> +    if (grub_memcmp (&tables[i].vendor_guid, &fdt_guid, sizeof (fdt_guid)) == 0)
> +      {
> +	firmware_fdt = tables[i].vendor_table;
> +	grub_dprintf ("linux", "found registered FDT @ %p\n", firmware_fdt);
> +	break;
> +      }
> +
> +  return firmware_fdt;
> +}
> +
> diff --git a/grub-core/kern/efi/init.c b/grub-core/kern/efi/init.c
> index fb90ecd..e9c85de 100644
> --- a/grub-core/kern/efi/init.c
> +++ b/grub-core/kern/efi/init.c
> @@ -72,28 +72,6 @@ grub_machine_get_bootlocation (char **device, char **path)
>      }
>  }
>  
> -void *
> -grub_efi_get_firmware_fdt (void)
> -{
> -  grub_efi_configuration_table_t *tables;
> -  grub_efi_guid_t fdt_guid = GRUB_EFI_DEVICE_TREE_GUID;
> -  void *firmware_fdt = NULL;
> -  unsigned int i;
> -
> -  /* Look for FDT in UEFI config tables. */
> -  tables = grub_efi_system_table->configuration_table;
> -
> -  for (i = 0; i < grub_efi_system_table->num_table_entries; i++)
> -    if (grub_memcmp (&tables[i].vendor_guid, &fdt_guid, sizeof (fdt_guid)) == 0)
> -      {
> -	firmware_fdt = tables[i].vendor_table;
> -	grub_dprintf ("linux", "found registered FDT @ %p\n", firmware_fdt);
> -	break;
> -      }
> -
> -  return firmware_fdt;
> -}
> -
>  void
>  grub_efi_fini (void)
>  {
> diff --git a/include/grub/efi/efi.h b/include/grub/efi/efi.h
> index 2acf85e..e9c601f 100644
> --- a/include/grub/efi/efi.h
> +++ b/include/grub/efi/efi.h
> @@ -81,7 +81,9 @@ extern void (*EXPORT_VAR(grub_efi_net_config)) (grub_efi_handle_t hnd,
>  						char **device,
>  						char **path);
>  
> +#if defined(__arm__) || defined(__aarch64__)
>  void *EXPORT_FUNC(grub_efi_get_firmware_fdt)(void);
> +#endif
>  
>  grub_addr_t grub_efi_modules_addr (void);
>  
> 


