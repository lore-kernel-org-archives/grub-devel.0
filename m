Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1maNHy-0000MK-6Y
	for mharc-grub-devel@gnu.org; Tue, 12 Oct 2021 15:18:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50392)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1maNHx-0000Lv-0k
 for grub-devel@gnu.org; Tue, 12 Oct 2021 15:18:13 -0400
Received: from mail-qk1-x72a.google.com ([2607:f8b0:4864:20::72a]:34784)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1maNHu-0002rZ-PI
 for grub-devel@gnu.org; Tue, 12 Oct 2021 15:18:12 -0400
Received: by mail-qk1-x72a.google.com with SMTP id t63so98954qkf.1
 for <grub-devel@gnu.org>; Tue, 12 Oct 2021 12:18:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=6qSuKztbcKze85vsnPZAGNz4iANOZ+9ytaO84+DkEYo=;
 b=pVl2f+BaKs58MFsS45Nj2IwyLS85qPDXBLx4OUfQh2mnGtN6EoPDXSyFWxlAK2INjl
 CcsTlW5HxbwBldoWJJWVKRCFzqT4NuZ06lAn52K248tCT9eNCYCMDDBlT+R0zP4Jls+N
 dU184BdwLHbwHNxDAdmsJtaBr3znWOEhEnwkMDzs/iIw+i+WG5Ws3/QRww70DLtn/syB
 kNZ9U0IM6/tHSduktB4mj6z+VSFEOJkv2jzpqGYJl5zfpauKx0Ks9baaG3IHOv5R/Tv7
 O1JhjkckGZWEZ0HJIhzKW/GgMNBJb6RL22yy09gqJCbiz8m1/EIiz8Quw4ubXzpPpAXL
 KEPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=6qSuKztbcKze85vsnPZAGNz4iANOZ+9ytaO84+DkEYo=;
 b=v0yE6vPfbbxRYE8uSdLo6In/VX9hIMgRWRdb7lcJ3TtHtSMkB5/I8o3ciXOaXwblMn
 6thMhGGEck+nzN5T7GVeaVR8bYT2WX1o4X4MCUZMg0RtOvCUpelFYRNS6nY6AzjF6YC4
 SL6RYQf9fAvT5eSwcTAho9blpTbDl6XobuNu7OJgyD/JtAJ+FgUSCsuCO/HcCqD2SmVQ
 HpLJXq31dT4fRhB07g0oBp3D5NIEVJycOpqPmsXOZ/cS9rrWdDjPydVj7aFY7Nb9WpDH
 8t7R1mB9dhNgT30a74AlXgxss+pDnpvAiU+QbZbaSgoPBHOUyi9xRLBrIuMSxoxjZKcQ
 WICQ==
X-Gm-Message-State: AOAM530HrCc9HzA0GCWZ9KGPagyvCaVz05fIk/mjbpuK6RcriIN3yuOo
 cfXEHnVbE7bKnnD+P8eQ6s6G5g==
X-Google-Smtp-Source: ABdhPJyh8TN6jY/JlNh0T5sxak3qvyW2+vfKLufF281aBcx3CvRTHfU3PeJH/ElteHWjgfnEwJU5bA==
X-Received: by 2002:a37:8a05:: with SMTP id m5mr21175620qkd.29.1634066289381; 
 Tue, 12 Oct 2021 12:18:09 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id q6sm2669039qtn.65.2021.10.12.12.18.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 12 Oct 2021 12:18:09 -0700 (PDT)
Date: Tue, 12 Oct 2021 14:18:02 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Axtens <dja@axtens.net>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, leif@nuviainc.com,
 stefanb@linux.ibm.com, ps@pks.im, dkiper@net-space.pl
Subject: Re: [PATCH 03/19] mm: document grub internal memory management
 structures
Message-ID: <20211012141802.62e22520@crass-HP-ZBook-15-G2>
In-Reply-To: <20211012073008.4059133-4-dja@axtens.net>
References: <20211012073008.4059133-1-dja@axtens.net>
 <20211012073008.4059133-4-dja@axtens.net>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::72a;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72a.google.com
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
X-List-Received-Date: Tue, 12 Oct 2021 19:18:13 -0000

On Tue, 12 Oct 2021 18:29:52 +1100
Daniel Axtens <dja@axtens.net> wrote:

> I spent more than a trivial quantity of time figuring out pre_size and
> whether a memory region's size contains the header cell or not.
> 
> Document the meanings of all the properties. Hopefully now no-one else
> has to figure it out!
> 
> Signed-off-by: Daniel Axtens <dja@axtens.net>
> ---
>  include/grub/mm_private.h | 21 +++++++++++++++++++++
>  1 file changed, 21 insertions(+)
> 
> diff --git a/include/grub/mm_private.h b/include/grub/mm_private.h
> index c2c4cb1511c6..e80a059dd4e4 100644
> --- a/include/grub/mm_private.h
> +++ b/include/grub/mm_private.h
> @@ -25,11 +25,18 @@
>  #define GRUB_MM_FREE_MAGIC	0x2d3c2808
>  #define GRUB_MM_ALLOC_MAGIC	0x6db08fa4
>  
> +/* A header describing a block of memory - either allocated or free */
>  typedef struct grub_mm_header
>  {
> +  /* The 'next' free block in this region. A circular list.
> +     Only meaningful if the block is free.
> +   */
>    struct grub_mm_header *next;

This and the subsequent comments do not follow the multiline comment
style[1].

One nit, "region. A circular" -> "region's circular".

This comment leads me to wonder if the block is not free, what is the
value of next? Seems like it should be NULL, if its not meaningful.

https://www.gnu.org/software/grub/manual/grub-dev/grub-dev.html#Multi_002dLine-Comments

> +  /* The region size in cells (not bytes). Includes the header cell. */

What exactly does "cell" mean in this context? I'm gathering cell is
not defined as in this link[2], which is equivalent to "bit". Perhaps
"size" should be renamed to "ncells" or something more descriptive.

[2] https://en.wikipedia.org/wiki/Memory_cell_(computing)

>    grub_size_t size;
> +  /* either free or alloc magic, depending on the block type. */
>    grub_size_t magic;
> +  /* pad to cell size: see the top of mm.c. */
>  #if GRUB_CPU_SIZEOF_VOID_P == 4
>    char padding[4];
>  #elif GRUB_CPU_SIZEOF_VOID_P == 8
> @@ -48,11 +55,25 @@ typedef struct grub_mm_header
>  
>  #define GRUB_MM_ALIGN	(1 << GRUB_MM_ALIGN_LOG2)
>  
> +/* A region from which we can make allocations. */
>  typedef struct grub_mm_region
>  {
> +  /* The first free block in this region. */
>    struct grub_mm_header *first;
> +
> +  /* The next region in the linked list of regions. Regions are initially
> +     sorted in order of increasing size, but can grow, in which case the
> +     ordering may not be preserved.
> +   */
>    struct grub_mm_region *next;
> +
> +  /* A grub_mm_region will always be aligned to cell size. The pre-size is
> +     the number of bytes we were given but had to skip in order to get that
> +     alignment.
> +   */
>    grub_size_t pre_size;
> +
> +  /* How many bytes are in this region? (free and allocated) */
>    grub_size_t size;
>  }
>  *grub_mm_region_t;

Glenn


