Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mcwnZ-00070o-3P
	for mharc-grub-devel@gnu.org; Tue, 19 Oct 2021 17:37:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52742)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mcwnW-0006yQ-Rc
 for grub-devel@gnu.org; Tue, 19 Oct 2021 17:37:26 -0400
Received: from mail-qk1-x730.google.com ([2607:f8b0:4864:20::730]:39575)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mcwnT-0002TF-ON
 for grub-devel@gnu.org; Tue, 19 Oct 2021 17:37:26 -0400
Received: by mail-qk1-x730.google.com with SMTP id 77so1342739qkh.6
 for <grub-devel@gnu.org>; Tue, 19 Oct 2021 14:37:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=5M5jo496pOBvrUZ9ibwZOaoZJO590VjipzRnLqCnrHQ=;
 b=P30ylAXzY+f/TqU+3+DdQ01NK0dQjVlsqMvIr9ABerkgRsrmy5PK6ZUTEQuim63QG0
 aVmSGANsrnDWT3n9rns3LiDzF1nkzjoWOYtZPYPCItWfIBWYwmyEpF1Qx9te619kX4m4
 f51yF+wc0veksPSbUcHdQPI6hUyCN1XVmn4OQuK/sFOwPejb3cVLHqubizrtfBDd15bN
 J2JOKjeQHUz4OmiE2GGVWK5QwmqAoGVK2tbShHOKjr7LhzZUw02vJ4/JcJ2bQtRcEYyd
 xCf1mxHaQp2rTGBaBFS5nPQj5MtQsC1Pcd3DmJQJlZ/Gy4nFvIQB8PHBUs5RHhgnG5IY
 Y82g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=5M5jo496pOBvrUZ9ibwZOaoZJO590VjipzRnLqCnrHQ=;
 b=zonOGbClfIWeyNHHf9oTL7ocmQ7OuIPDTnu+ZhU2DymrYiKfejeC+xu99moFDLdEpB
 2VhLYq+qYvyFVPWeSjaBZh34HuF8pFMdU1upZu0YfgW+HY7jM/tfBM++DSvJak3zuSzJ
 FWBSRGxP+2BFW+R270pTl63fevnmOuc7v+53wjRN4wlZhtu1HF6WrtvpS5jiAyb+y9Ri
 6GZlLSbJj41MYL2bsjPvKXyUDqhCSsC6VtxybJeP6IbkkvEwNaqGZ2WjLgNSoGSVsth9
 d6A+ARDuUMOhuQxkkeWT6ZifmYYnb1VwHYVTxclKsB0SnEkspf7QJYeQPLpsIQUoQdEG
 7p7A==
X-Gm-Message-State: AOAM532raj5JrN5eMDa5QlYiaWTaElxH88N8mJvuGsP/6a8i0wclgSI6
 UX+sdhOCZrMfWgDVopsqjd0d+g==
X-Google-Smtp-Source: ABdhPJx4t8HVJFyYwfY/vDa7BI7nMP7zca6UzVlrEKwqLEqZ56H1YmqRi2HmhS107oJNIfroC57/zA==
X-Received: by 2002:a37:a058:: with SMTP id j85mr2146432qke.345.1634679442186; 
 Tue, 19 Oct 2021 14:37:22 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id f29sm108666qtg.42.2021.10.19.14.37.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 19 Oct 2021 14:37:22 -0700 (PDT)
Date: Tue, 19 Oct 2021 16:37:03 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Axtens <dja@axtens.net>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, leif@nuviainc.com,
 stefanb@linux.ibm.com, ps@pks.im, dkiper@net-space.pl
Subject: Re: [PATCH 12/19] efi: mm: Pass up errors from `add_memory_regions ()`
Message-ID: <20211019163703.2d6e803c@crass-HP-ZBook-15-G2>
In-Reply-To: <20211012073008.4059133-13-dja@axtens.net>
References: <20211012073008.4059133-1-dja@axtens.net>
 <20211012073008.4059133-13-dja@axtens.net>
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
X-List-Received-Date: Tue, 19 Oct 2021 21:37:27 -0000

On Tue, 12 Oct 2021 18:30:01 +1100
Daniel Axtens <dja@axtens.net> wrote:

> From: Patrick Steinhardt <ps@pks.im>
> 
> The function `add_memory_regions ()` is currently only called on system
> initialization to allocate a fixed amount of pages. As such, it didn't
> need to return any errors: in case it failed, we cannot proceed anyway.
> This will change with the upcoming support for requesting more memory
> from the firmware at runtime, where it doesn't make sense anymore to
> fail hard.
> 
> Refactor the function to return an error to prepare for this. Note that
> this does not change the behaviour when initializing the memory system
> because `grub_efi_mm_init ()` knows to call `grub_fatal ()` in case
> `grub_efi_mm_add_regions ()` returns an error.
> 
> Signed-off-by: Patrick Steinhardt <ps@pks.im>
> ---
>  grub-core/kern/efi/mm.c | 20 +++++++++++++-------
>  1 file changed, 13 insertions(+), 7 deletions(-)
> 
> diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
> index cfc6a67fc0cc..ced3ee5e7537 100644
> --- a/grub-core/kern/efi/mm.c
> +++ b/grub-core/kern/efi/mm.c
> @@ -478,7 +478,7 @@ filter_memory_map (grub_efi_memory_descriptor_t *memory_map,
>  }
>  
>  /* Add memory regions.  */
> -static void
> +static grub_err_t
>  add_memory_regions (grub_efi_memory_descriptor_t *memory_map,
>  		    grub_efi_uintn_t desc_size,
>  		    grub_efi_memory_descriptor_t *memory_map_end,
> @@ -506,9 +506,9 @@ add_memory_regions (grub_efi_memory_descriptor_t *memory_map,
>  					   GRUB_EFI_ALLOCATE_ADDRESS,
>  					   GRUB_EFI_LOADER_CODE);
>        if (! addr)
> -	grub_fatal ("cannot allocate conventional memory %p with %u pages",
> -		    (void *) ((grub_addr_t) start),
> -		    (unsigned) pages);
> +	return grub_error (GRUB_ERR_OUT_OF_MEMORY,
> +			    "cannot allocate conventional memory %p with %u pages",
> +			    (void *) ((grub_addr_t) start), (unsigned) pages);

I wonder if we shouldn't print a debug message here and try the next
descriptor. Is it possible that grub_efi_allocate_pages_real fails for
the specified range, but a range further on will succeed? The fact that
it hasn't mattered so far seems to indicate that either this case is
very rarely encountered or we should not continue on a failure for some
reason.

>  
>        grub_mm_init_region (addr, PAGES_TO_BYTES (pages));
>  
> @@ -518,7 +518,9 @@ add_memory_regions (grub_efi_memory_descriptor_t *memory_map,
>      }
>  
>    if (required_pages > 0)
> -    grub_fatal ("too little memory");
> +    return grub_error (GRUB_ERR_OUT_OF_MEMORY, "too little memory");

A more descriptive error might be nice here too, perhaps "insufficient 
memory, require %d more bytes"

> +
> +  return GRUB_ERR_NONE;
>  }
>  
>  void
> @@ -565,6 +567,7 @@ grub_efi_mm_add_regions (grub_efi_uint64_t required_bytes)
>    grub_efi_memory_descriptor_t *filtered_memory_map_end;
>    grub_efi_uintn_t map_size;
>    grub_efi_uintn_t desc_size;
> +  grub_err_t err;
>    int mm_status;
>  
>    /* Prepare a memory region to store two memory maps.  */
> @@ -609,8 +612,11 @@ grub_efi_mm_add_regions (grub_efi_uint64_t required_bytes)
>    sort_memory_map (filtered_memory_map, desc_size, filtered_memory_map_end);
>  
>    /* Allocate memory regions for GRUB's memory management.  */
> -  add_memory_regions (filtered_memory_map, desc_size,
> -		      filtered_memory_map_end, BYTES_TO_PAGES (required_bytes));
> +  err = add_memory_regions (filtered_memory_map, desc_size,
> +			    filtered_memory_map_end,
> +			    BYTES_TO_PAGES (required_bytes));
> +  if (err != GRUB_ERR_NONE)
> +    return err;
>  
>  #if 0
>    /* For debug.  */

Glenn

