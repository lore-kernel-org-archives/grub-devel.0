Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mcx80-0004pD-6V
	for mharc-grub-devel@gnu.org; Tue, 19 Oct 2021 17:58:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56062)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mcx7z-0004oZ-44
 for grub-devel@gnu.org; Tue, 19 Oct 2021 17:58:35 -0400
Received: from mail-qv1-xf2f.google.com ([2607:f8b0:4864:20::f2f]:40508)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mcx7w-0005Ib-Pa
 for grub-devel@gnu.org; Tue, 19 Oct 2021 17:58:34 -0400
Received: by mail-qv1-xf2f.google.com with SMTP id z15so898516qvj.7
 for <grub-devel@gnu.org>; Tue, 19 Oct 2021 14:58:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=hdIleZHX1cUiKyAmqQI7ZBLKVlpmtH5mZG382H/w2ZY=;
 b=J3YaXb7SfFS/uZObrcRVTpk85SoEzH0nC3GG9tPIQscolmKK7NuSadLIXGSgV6sG4J
 uQNIx+JlaJvhJVRZ9PEkQgqecuI9uc/3zY3g3+ffxyqNKKJ6NpvFAUP3Mx5AgNzlJGXC
 xNH9I0rrKJPvishnlzn1C9Z2iL1TM32nwD5kAi1qjSiYkKwa3ZRqRf5hIfVRUn9Bd3Ye
 64Us9pcke4OwYntaD8BLkJQ+kHoEMmc6hZJzcFBEIumGMCdq+1L09OH+NtoRPw6X5Eo9
 8NZ8bBTu/6cv3DhEXDbwrlO6BWLLlqiDEnctdbJBRoUVdOrBT2mJgSu5iOiGzHS06Xn7
 HXmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=hdIleZHX1cUiKyAmqQI7ZBLKVlpmtH5mZG382H/w2ZY=;
 b=L7xUSL771Zqk6sZpNDVLh9t6pIqcIaj3mgti6FFV69qiWIbqPCDa+hmABa6tF4YmhZ
 gS7vLCEmk5DcXHOaryFgcMlQWs69j9nKOB16OBptaZ9M7/y98h3DYzGfIJMhM6SUaP4G
 fMttA1mrhRYHqFnZcKgMJMOi13Q3UUz75wmZcH8qLI2ItMiEaLb0PRRGRYRpkpthieA3
 5xyEHg5MZVZSBOG3KZ9Yu6s0OpEwl0ivaxS4PV1KMRWfbANNRTGDCRJEezv9clgdD8F3
 LHD6AEYWRXlbDIPwDRgxa/5P4vDtOyAo9FKe99Hl0igBmpft0PXrMkOew6Fc5YRgpuB4
 dISQ==
X-Gm-Message-State: AOAM532zyBiSpbrRJ+EavmPlT7+U8rxk8gYYPa38LwcDTIUtXJTZKnD/
 gknDo3rut6kZEOlwUcQbwMV5/A==
X-Google-Smtp-Source: ABdhPJz8DnKvuSS9ytB72def0ZIDfKDcOOmg0jpQFxdlThzHyO3LO1XekvuJ6lGsGpMSMLu3HQ7E6A==
X-Received: by 2002:a0c:f806:: with SMTP id r6mr2462397qvn.49.1634680711586;
 Tue, 19 Oct 2021 14:58:31 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id w6sm119139qtv.79.2021.10.19.14.58.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 19 Oct 2021 14:58:31 -0700 (PDT)
Date: Tue, 19 Oct 2021 16:58:20 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Axtens <dja@axtens.net>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, leif@nuviainc.com,
 stefanb@linux.ibm.com, ps@pks.im, dkiper@net-space.pl
Subject: Re: [PATCH 11/19] efi: mm: Extract function to add memory regions
Message-ID: <20211019165820.10a21feb@crass-HP-ZBook-15-G2>
In-Reply-To: <20211012073008.4059133-12-dja@axtens.net>
References: <20211012073008.4059133-1-dja@axtens.net>
 <20211012073008.4059133-12-dja@axtens.net>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2f;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf2f.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 19 Oct 2021 21:58:35 -0000

On Tue, 12 Oct 2021 18:30:00 +1100
Daniel Axtens <dja@axtens.net> wrote:

> From: Patrick Steinhardt <ps@pks.im>
> 
> In preparation of support for runtime-allocating additional memory
> region, this patch extracts the function to retrieve the EFI memory map
> and add a subset of it to GRUB's own memory regions.
> 
> Signed-off-by: Patrick Steinhardt <ps@pks.im>
> ---
>  grub-core/kern/efi/mm.c | 23 ++++++++++++++++-------
>  1 file changed, 16 insertions(+), 7 deletions(-)
> 
> diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
> index 4d276bc87a4c..cfc6a67fc0cc 100644
> --- a/grub-core/kern/efi/mm.c
> +++ b/grub-core/kern/efi/mm.c
> @@ -504,7 +504,7 @@ add_memory_regions (grub_efi_memory_descriptor_t *memory_map,
>  
>        addr = grub_efi_allocate_pages_real (start, pages,
>  					   GRUB_EFI_ALLOCATE_ADDRESS,
> -					   GRUB_EFI_LOADER_CODE);      
> +					   GRUB_EFI_LOADER_CODE);
>        if (! addr)
>  	grub_fatal ("cannot allocate conventional memory %p with %u pages",
>  		    (void *) ((grub_addr_t) start),
> @@ -556,8 +556,8 @@ print_memory_map (grub_efi_memory_descriptor_t *memory_map,
>  }
>  #endif
>  
> -void
> -grub_efi_mm_init (void)
> +static grub_err_t
> +grub_efi_mm_add_regions (grub_efi_uint64_t required_bytes)
>  {
>    grub_efi_memory_descriptor_t *memory_map;
>    grub_efi_memory_descriptor_t *memory_map_end;
> @@ -570,7 +570,7 @@ grub_efi_mm_init (void)
>    /* Prepare a memory region to store two memory maps.  */
>    memory_map = grub_efi_allocate_any_pages (2 * BYTES_TO_PAGES (MEMORY_MAP_SIZE));
>    if (! memory_map)
> -    grub_fatal ("cannot allocate memory");
> +    return grub_error (GRUB_ERR_OUT_OF_MEMORY, "cannot allocate memory");

Something more descriptive would be nice, may be even "cannot allocate
memory for memory map"

>  
>    /* Obtain descriptors for available memory.  */
>    map_size = MEMORY_MAP_SIZE;
> @@ -588,14 +588,14 @@ grub_efi_mm_init (void)
>  
>        memory_map = grub_efi_allocate_any_pages (2 * BYTES_TO_PAGES (map_size));
>        if (! memory_map)
> -	grub_fatal ("cannot allocate memory");
> +	return grub_error (GRUB_ERR_OUT_OF_MEMORY, "cannot allocate memory");

Ditto. And maybe nice to have it slightly different, perhaps "cannot
re-allocate memory map"

>  
>        mm_status = grub_efi_get_memory_map (&map_size, memory_map, 0,
>  					   &desc_size, 0);
>      }
>  
>    if (mm_status < 0)
> -    grub_fatal ("cannot get memory map");
> +    return grub_error (GRUB_ERR_OUT_OF_MEMORY, "cannot get memory map");

What are the range of values that mm_status could be? Would it be
useful to include the status code in the error message? IOW, could a
failure here be affected by a configuration that the user could change
to make this work? Also I like the message "failed to retrieve memory
map (status=%d)".

>  
>    memory_map_end = NEXT_MEMORY_DESCRIPTOR (memory_map, map_size);
>  
> @@ -610,7 +610,7 @@ grub_efi_mm_init (void)
>  
>    /* Allocate memory regions for GRUB's memory management.  */
>    add_memory_regions (filtered_memory_map, desc_size,
> -		      filtered_memory_map_end, BYTES_TO_PAGES (DEFAULT_HEAP_SIZE));
> +		      filtered_memory_map_end, BYTES_TO_PAGES (required_bytes));
>  
>  #if 0
>    /* For debug.  */

What about turning this on when MM_DEBUG is on? Seems like it could be
a useful (would been to get rid of/change the grub_fatal calls).

> @@ -628,6 +628,15 @@ grub_efi_mm_init (void)
>    /* Release the memory maps.  */
>    grub_efi_free_pages ((grub_addr_t) memory_map,
>  		       2 * BYTES_TO_PAGES (MEMORY_MAP_SIZE));
> +
> +  return GRUB_ERR_NONE;
> +}
> +
> +void
> +grub_efi_mm_init (void)
> +{
> +  if (grub_efi_mm_add_regions (DEFAULT_HEAP_SIZE) != GRUB_ERR_NONE)
> +    grub_fatal ("%s", grub_errmsg);
>  }
>  
>  #if defined (__aarch64__) || defined (__arm__) || defined (__riscv)

Glenn

