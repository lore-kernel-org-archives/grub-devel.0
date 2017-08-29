Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dmlD4-0008Gy-0z
	for mharc-grub-devel@gnu.org; Tue, 29 Aug 2017 14:25:58 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48410)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1dmlD1-0008Gp-C1
	for grub-devel@gnu.org; Tue, 29 Aug 2017 14:25:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1dmlD0-00007d-2V
	for grub-devel@gnu.org; Tue, 29 Aug 2017 14:25:55 -0400
Received: from mail-wr0-x22c.google.com ([2a00:1450:400c:c0c::22c]:34956)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1dmlCz-000076-OB
	for grub-devel@gnu.org; Tue, 29 Aug 2017 14:25:54 -0400
Received: by mail-wr0-x22c.google.com with SMTP id j29so11657924wre.2
	for <grub-devel@gnu.org>; Tue, 29 Aug 2017 11:25:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=q0qS2rrvd/EugYJ4tJq9vsLyLw3KNZeIA90dk3jPmgw=;
	b=Hu0zHZDwroNRKDDi3gs9wcqNIK7MPfRZEvxPHDj4OKxTOLiX3e+Oh36p12Z5a/PuAY
	JRbPeawaTBtswov5aWqmJJkghVzsdX8EzEYvc6MgNbfTXbFwSz3QHpvZiKdG1QRq0duj
	NTyv3TG6FIYzgBt82xRu+f48QXV3U20tsP8r0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=q0qS2rrvd/EugYJ4tJq9vsLyLw3KNZeIA90dk3jPmgw=;
	b=WMp9HTf7N/FglJp/AH4dLjMut1UTP5Wy68JFXsq+TUb8mtsC4r5/G0fH82Au7bYAcR
	NCEMwb5UED/yo6tvTtfvjVumH0Y57QTyVNSm8hU80y2ZG2JVxmNXq4bGyUiJc32krkta
	9QcME5x2Qk2jGB2m5g6cqj3y9l4HsOcBvRLStewQZ8J8hFvV3nsRlTItWoQBCb08B35u
	kxcC2qCKt+sqYOxa7E4RBzVTmJb6Dgzi/zNYFn+D/z2YZV0ArMOoa+pJUlO2OpKGcVOr
	3I8W55eYTaPN5b87zZR3GxmGqCy0L9NqyIB8kN9a8rebtuC34IvbVYCGteSB0qBDrT+P
	Ba2A==
X-Gm-Message-State: AHYfb5gB6u3C6nnrQlhlKm07tduane0AaCTPoGBNdzuO44R/NIqB0Ml2
	boRHlAu8+Bl0gefA/sIhKw==
X-Received: by 10.223.166.240 with SMTP id t103mr748984wrc.54.1504031152229;
	Tue, 29 Aug 2017 11:25:52 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	j21sm2989371wre.82.2017.08.29.11.25.51
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Tue, 29 Aug 2017 11:25:51 -0700 (PDT)
Date: Tue, 29 Aug 2017 19:25:49 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: phcoder@gmail.com, mchang@suse.com, Daniel Kiper <dkiper@net-space.pl>,
	elliott@hpe.com, agraf@suse.de
Subject: Re: [PATCH v3 2/2] efi: Free malloc regions on exit
Message-ID: <20170829182549.yc4wpdvbuvqzoayl@bivouac.eciton.net>
References: <20170829160035.11987-1-agraf@suse.de>
	<20170829160035.11987-3-agraf@suse.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20170829160035.11987-3-agraf@suse.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c0c::22c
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
X-List-Received-Date: Tue, 29 Aug 2017 18:25:57 -0000

On Tue, Aug 29, 2017 at 06:00:35PM +0200, Alexander Graf wrote:
> When we exit grub, we don't free all the memory that we allocated earlier
> for our heap region. This can cause problems with setups where you try
> to descend the boot order using "exit" entries, such as PXE -> HD boot
> scenarios.
> 
> Signed-off-by: Alexander Graf <agraf@suse.de>

Really happy to see this, but repeating a comment here from irc:
This deals with the biggest problem with returning to UEFI - GRUB
allocates 25% of available RAM, which before this patch we don't
release. However, various operations may allocate EFI memory directly,
and those allocations are not currently being tracked.

If further allocations could be tracked from
grub_efi_allocate_pages_real, these could be unwound in
_memory_fini(). Those can safely be allocated from the heap.

/
    Leif

> ---
> 
> v1 -> v2:
> 
>   - add comment explaining the number of regions
>   - move nr of regions into a define
>   - add warning if we exceed the number of freeable regions
>   - reset region counter to 0 on fini
> 
> v2 -> v3:
> 
>   - use dynamic list instead of static array at runtime
>   - use allocate_pool for list, so we are not bound by heap or random numbers
> ---
>  grub-core/kern/efi/init.c |  1 +
>  grub-core/kern/efi/mm.c   | 59 +++++++++++++++++++++++++++++++++++++++++++++++
>  include/grub/efi/efi.h    |  1 +
>  3 files changed, 61 insertions(+)
> 
> diff --git a/grub-core/kern/efi/init.c b/grub-core/kern/efi/init.c
> index 2c31847bf..3dfdf2d22 100644
> --- a/grub-core/kern/efi/init.c
> +++ b/grub-core/kern/efi/init.c
> @@ -80,4 +80,5 @@ grub_efi_fini (void)
>  {
>    grub_efidisk_fini ();
>    grub_console_fini ();
> +  grub_efi_memory_fini ();
>  }
> diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
> index ac2a4c556..3455076e3 100644
> --- a/grub-core/kern/efi/mm.c
> +++ b/grub-core/kern/efi/mm.c
> @@ -49,6 +49,18 @@ static grub_efi_uintn_t finish_desc_size;
>  static grub_efi_uint32_t finish_desc_version;
>  int grub_efi_is_finished = 0;
>  
> +/*
> + * We need to roll back EFI allocations on exit. Remember allocations that
> + * we'll free on exit. In most cases only one will be used.
> + */
> +struct efi_allocation;
> +struct efi_allocation {
> +	struct efi_allocation *next;
> +	grub_efi_physical_address_t start_addr;
> +	grub_efi_uint64_t pages;
> +};
> +static struct efi_allocation *efi_allocated_memory;
> +
>  /* Allocate pages. Return the pointer to the first of allocated pages.  */
>  void *
>  grub_efi_allocate_pages_real (grub_efi_physical_address_t address,
> @@ -386,14 +398,19 @@ add_memory_regions (grub_efi_memory_descriptor_t *memory_map,
>  		    grub_efi_uint64_t required_pages)
>  {
>    grub_efi_memory_descriptor_t *desc;
> +  grub_efi_boot_services_t *b;
> +
> +  b = grub_efi_system_table->boot_services;
>  
>    for (desc = memory_map;
>         desc < memory_map_end;
>         desc = NEXT_MEMORY_DESCRIPTOR (desc, desc_size))
>      {
> +      struct efi_allocation *alloc;
>        grub_efi_uint64_t pages;
>        grub_efi_physical_address_t start;
>        void *addr;
> +      grub_efi_status_t status;
>  
>        start = desc->physical_start;
>        pages = desc->num_pages;
> @@ -411,6 +428,19 @@ add_memory_regions (grub_efi_memory_descriptor_t *memory_map,
>  		    (void *) ((grub_addr_t) start),
>  		    (unsigned) pages);
>  
> +      status = efi_call_3 (b->allocate_pool, GRUB_EFI_LOADER_DATA,
> +                           sizeof(*alloc), (void**)&alloc);
> +      if (status == GRUB_EFI_SUCCESS)
> +        {
> +          alloc->next = efi_allocated_memory;
> +          alloc->start_addr = start;
> +          alloc->pages = pages;
> +          efi_allocated_memory = alloc;
> +        }
> +      else
> +          grub_printf ("Could not malloc memory to remember EFI allocation. "
> +                       "Exiting grub2 won't free all memory.\n");
> +
>        grub_mm_init_region (addr, PAGES_TO_BYTES (pages));
>  
>        required_pages -= pages;
> @@ -422,6 +452,35 @@ add_memory_regions (grub_efi_memory_descriptor_t *memory_map,
>      grub_fatal ("too little memory");
>  }
>  
> +void
> +grub_efi_memory_fini (void)
> +{
> +  struct efi_allocation *alloc;
> +  grub_efi_boot_services_t *b;
> +
> +  b = grub_efi_system_table->boot_services;
> +
> +  for (alloc = efi_allocated_memory; alloc;)
> +    {
> +      struct efi_allocation *next;
> +
> +      /* Free the allocation */
> +      grub_efi_free_pages (alloc->start_addr,
> +                           alloc->pages);
> +
> +      /* Remember the next entry */
> +      next = alloc->next;
> +
> +      /* Free the current list entry */
> +      efi_call_1 (b->free_pool, alloc);
> +
> +      /* And move on to the next */
> +      alloc = next;
> +    }
> +
> +  efi_allocated_memory = NULL;
> +}
> +
>  #if 0
>  /* Print the memory map.  */
>  static void
> diff --git a/include/grub/efi/efi.h b/include/grub/efi/efi.h
> index 3fa082816..c996913e5 100644
> --- a/include/grub/efi/efi.h
> +++ b/include/grub/efi/efi.h
> @@ -55,6 +55,7 @@ EXPORT_FUNC(grub_efi_get_memory_map) (grub_efi_uintn_t *memory_map_size,
>  				      grub_efi_uintn_t *map_key,
>  				      grub_efi_uintn_t *descriptor_size,
>  				      grub_efi_uint32_t *descriptor_version);
> +void grub_efi_memory_fini (void);
>  grub_efi_loaded_image_t *EXPORT_FUNC(grub_efi_get_loaded_image) (grub_efi_handle_t image_handle);
>  void EXPORT_FUNC(grub_efi_print_device_path) (grub_efi_device_path_t *dp);
>  char *EXPORT_FUNC(grub_efi_get_filename) (grub_efi_device_path_t *dp);
> -- 
> 2.12.3
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

