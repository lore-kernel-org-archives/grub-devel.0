Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mczFd-0001C8-5i
	for mharc-grub-devel@gnu.org; Tue, 19 Oct 2021 20:14:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48322)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mczFc-0001Bx-2T
 for grub-devel@gnu.org; Tue, 19 Oct 2021 20:14:36 -0400
Received: from mail-qk1-x730.google.com ([2607:f8b0:4864:20::730]:43848)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mczFZ-0001pt-MP
 for grub-devel@gnu.org; Tue, 19 Oct 2021 20:14:35 -0400
Received: by mail-qk1-x730.google.com with SMTP id b15so1638330qkl.10
 for <grub-devel@gnu.org>; Tue, 19 Oct 2021 17:14:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=hdIleZHX1cUiKyAmqQI7ZBLKVlpmtH5mZG382H/w2ZY=;
 b=Flydid1L2Z02mGO7tY/AvKXKnWn0mKK+JLuMxQbcefQxCm0X6a3oAMf4Jl8QoWY3WN
 x90I/e2MIUhLkQXqJ7MAF/avyxVTv8k/AgpenNySXlQV9Xt8isKgavkXIHMpvY97b9pc
 Cp62O1vOFVF88cSbtTDM7MVUsQ5yg7Z0ib3Fui3VUOA9lGGaPz0z+reIkXFRWNpf4GVY
 NS4WW1Q7Cjqygtm8f3SEnSpeffb5HEePWXj7AD3FC80wjIlJe29Hd7RThMUEFvEns8o6
 G3p2pGH/1059llFNmHDwO1nLy2ZcHiaW+YO0BORJnb91NmqZ0YI2DHXRXzZjZmNXh0Y0
 Cm1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=hdIleZHX1cUiKyAmqQI7ZBLKVlpmtH5mZG382H/w2ZY=;
 b=y8vrGBZqNLHI4jsEguaMdBPSvrieH6AmkTazo+Mf2eG1wxcU53D6eQ3avSDgTNgcgN
 SFwavVRcxGjsGNBFhxG93t1MAj/KGor6ZYx0In5z3o4xGQBWgIsdrKyknhjcl2ppgHJM
 krVDMMp/HRQ0JQ9C5Hxo3G5zE8ZCFYKlKY9I/5YiYZi3ViPRA92d6j9jhk6UKLzs9MWh
 1yYMJnLofYGxtguzk34PEreAw2DopQDuarviEhtxWs4yeyHYIhCo/I75lMF+Obc2lmr9
 1KtWgCTUvQJKjjBw4SMEtBZl5mZwt25xgnN/XhiI+GBskLFirho2a4tQYmfSJbRzp34y
 iGHw==
X-Gm-Message-State: AOAM533O7H118XeJUym+oLe3DZdRnSt3592gvX6b7VcUDZktK/M11ud9
 tEGvMzd//a/M2t1lpqRhIqAyKw==
X-Google-Smtp-Source: ABdhPJw5W1wKM0HetAlRZE20Iirk7E9ESkXo1NfMqkMMpVUYBI+C5lhLlg8Q8oVgMF0fltvZH6lGuQ==
X-Received: by 2002:a05:620a:4407:: with SMTP id
 v7mr2673321qkp.45.1634688872505; 
 Tue, 19 Oct 2021 17:14:32 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id bi26sm54113qkb.102.2021.10.19.17.14.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 19 Oct 2021 17:14:32 -0700 (PDT)
Date: Tue, 19 Oct 2021 16:39:30 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Axtens <dja@axtens.net>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, leif@nuviainc.com,
 stefanb@linux.ibm.com, ps@pks.im, dkiper@net-space.pl
Subject: Re: [PATCH 11/19] efi: mm: Extract function to add memory regions
Message-ID: <20211019163930.4ca090d9@crass-HP-ZBook-15-G2>
In-Reply-To: <20211012073008.4059133-12-dja@axtens.net>
References: <20211012073008.4059133-1-dja@axtens.net>
 <20211012073008.4059133-12-dja@axtens.net>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::730;
 envelope-from=development@efficientek.com; helo=mail-qk1-x730.google.com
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
X-List-Received-Date: Wed, 20 Oct 2021 00:14:36 -0000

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

