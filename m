Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oXkyB-0000WO-8U
	for mharc-grub-devel@gnu.org; Mon, 12 Sep 2022 11:03:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35678)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1oXky4-0000VK-HG
 for grub-devel@gnu.org; Mon, 12 Sep 2022 11:03:29 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123]:33796)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1oXky1-0007lo-8P
 for grub-devel@gnu.org; Mon, 12 Sep 2022 11:03:24 -0400
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 2948D3F831
 for <grub-devel@gnu.org>; Mon, 12 Sep 2022 15:03:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1662994987;
 bh=EEVnSVsWOgwsfO69CIObrTaOvqhUYBqHGv+mRbpcoa0=;
 h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
 In-Reply-To:Content-Type;
 b=ss15rZ8tY/t0BFKF3QrWB4plaTVVQKQ1GrdDwHm3aUxKHCHtKJFjnEp+pQAa5w5fT
 Rv9f9D8ItrsFau3p9lmnHNrBFXf0/E6IabmztzbVskwM09IAErPRBCAvLgnXQGnSTB
 92Pdh24PuWl1B/rCk8Rr/sHLK4v2HVLUv9J+F0A13pfrzvI7usSEO91V82e/P/pypL
 U0JrOdA65BF4baHZFCsJ2IV9JQM6fHplfXyJtRdFXDr+d9m2l0jxzGn03XoaG8De/I
 CjnF3hJEtyMS90zopcSuNY/Z9eHGHFaZV8uf/5nR/bhjo2j62htXr9PUOxiZ8A24+w
 1OG9gUKW5dE9A==
Received: by mail-wm1-f69.google.com with SMTP id
 p9-20020a05600c23c900b003b48dc0cef1so1129150wmb.1
 for <grub-devel@gnu.org>; Mon, 12 Sep 2022 08:03:07 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:in-reply-to:from:references:cc:to
 :content-language:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date;
 bh=EEVnSVsWOgwsfO69CIObrTaOvqhUYBqHGv+mRbpcoa0=;
 b=Z06jKt7mq8Uw1+OkXT636ZsAMugcUHKTHTrygjIteYL34SEw/vdkeRDa62RparN1Bm
 iPzKNt9ayKynS396fJi6XFWWpNNDhTznRAC6pygrunwMSy71doLXBXQsa51bGwEDaFUy
 dUhmpcy4F2oUoQ63Wv6Iv+kw+LojlvphmS6E1/gDv5TRECJr2KjV0FPo2zJKlTjfJJbu
 powr3o11yVx1bnpIRE58ykw7mhfVFh6GBXMV/5ZIPJsLsUkV3AsGsjijPrQnsemeCuBv
 F/bPeKf/G40zCiEljqhTLeuvIDO3/GzAnYMHLChC4SEPq0WirUx67f31RqtlSGkaJeSg
 Rsow==
X-Gm-Message-State: ACgBeo39tQWXjbFPltC9cq5+Iolb6DMTUZvISNMaHplVh32m03+vw96r
 QgnUmKbXeUP+v9Ln7JTqJLrSJaoNFw8Cxz58eoBrTcDaqjaKgIDURjUxHy5ZmQf68BK4bnfppRX
 H5YLv1nxK7a5m7ot7W9pyV4rZ4D3z
X-Received: by 2002:a05:600c:2747:b0:3b4:708a:f66a with SMTP id
 7-20020a05600c274700b003b4708af66amr7141519wmw.146.1662994986605; 
 Mon, 12 Sep 2022 08:03:06 -0700 (PDT)
X-Google-Smtp-Source: AA6agR5NqtcUC5p+/CCYMZgndjcESOqhw1MmJNF3xO4RnIycst8Y885HvcAwrdRaUZzeSix590N9WQ==
X-Received: by 2002:a05:600c:2747:b0:3b4:708a:f66a with SMTP id
 7-20020a05600c274700b003b4708af66amr7141483wmw.146.1662994986299; 
 Mon, 12 Sep 2022 08:03:06 -0700 (PDT)
Received: from [192.168.123.67] (ip-084-118-157-002.um23.pools.vodafone-ip.de.
 [84.118.157.2]) by smtp.gmail.com with ESMTPSA id
 x14-20020a5d60ce000000b0022862fd933asm7588955wrt.96.2022.09.12.08.03.05
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 12 Sep 2022 08:03:05 -0700 (PDT)
Message-ID: <dbf464c2-5251-162d-f7d4-70b3ff8f01aa@canonical.com>
Date: Mon, 12 Sep 2022 17:03:05 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.2.2
Subject: Re: [PATCH 1/1] mm: Better handling of adding new regions
Content-Language: en-US
To: Zhang Boyang <zhangboyang.id@gmail.com>
Cc: jim945@mail.ru, glin@suse.com, dkiper@net-space.pl, dja@axtens.net,
 ps@pks.im, droidbittin@gmail.com, langner.marcel@myiq.de, marcan@marcan.st,
 grub-devel@gnu.org
References: <20220912141935.63344-1-zhangboyang.id@gmail.com>
 <20220912141935.63344-2-zhangboyang.id@gmail.com>
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
In-Reply-To: <20220912141935.63344-2-zhangboyang.id@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=heinrich.schuchardt@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -65
X-Spam_score: -6.6
X-Spam_bar: ------
X-Spam_report: (-6.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 NICE_REPLY_A=-2.153, RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 12 Sep 2022 15:03:30 -0000

On 9/12/22 16:19, Zhang Boyang wrote:
> The code of dynamically adding new regions has two problems. First, it
> always invalidate disk caches, which decreases performance severely.
> Second, it request exactly "size" bytes for new region, ignoring region
> overheads.
> 
> This patch makes adding new regions more priority than disk cache
> invalidating. This patch also use "size + 1MB" as the size of new
> region. This value can address the region overheads, and it can also
> improve performance of small allocations when default heap is full.
> 
> Fixes: 887f98f0db43 (mm: Allow dynamically requesting additional memory regions)
> 
> Signed-off-by: Zhang Boyang <zhangboyang.id@gmail.com>
> ---
>   grub-core/kern/mm.c | 20 +++++++++++---------
>   1 file changed, 11 insertions(+), 9 deletions(-)
> 
> diff --git a/grub-core/kern/mm.c b/grub-core/kern/mm.c
> index 75f6eacbe..e998454f8 100644
> --- a/grub-core/kern/mm.c
> +++ b/grub-core/kern/mm.c
> @@ -410,6 +410,7 @@ grub_memalign (grub_size_t align, grub_size_t size)
>   {
>     grub_mm_region_t r;
>     grub_size_t n = ((size + GRUB_MM_ALIGN - 1) >> GRUB_MM_ALIGN_LOG2) + 1;
> +  grub_size_t rsize;
>     int count = 0;
>   
>     if (!grub_mm_base)
> @@ -423,6 +424,7 @@ grub_memalign (grub_size_t align, grub_size_t size)
>        in name of sanity is beneficial. */
>     if ((size + align) > ~(grub_size_t) 0x100000)
>       goto fail;
> +  rsize = size + 0x100000;

rsize should be multiple of the EFI page size (4 KiB) as we call 
AllocatPages().

For size << 1 MiB I see the point.
But does it make sense to allocate another 1 MiB if size >= 1 MiB?

Best regards

Heinrich

>   
>     align = (align >> GRUB_MM_ALIGN_LOG2);
>     if (align == 0)
> @@ -443,22 +445,16 @@ grub_memalign (grub_size_t align, grub_size_t size)
>     switch (count)
>       {
>       case 0:
> -      /* Invalidate disk caches.  */
> -      grub_disk_cache_invalidate_all ();
> -      count++;
> -      goto again;
> -
> -    case 1:
>         /* Request additional pages, contiguous */
>         count++;
>   
>         if (grub_mm_add_region_fn != NULL &&
> -          grub_mm_add_region_fn (size, GRUB_MM_ADD_REGION_CONSECUTIVE) == GRUB_ERR_NONE)
> +          grub_mm_add_region_fn (rsize, GRUB_MM_ADD_REGION_CONSECUTIVE) == GRUB_ERR_NONE)
>   	goto again;
>   
>         /* fallthrough  */
>   
> -    case 2:
> +    case 1:
>         /* Request additional pages, anything at all */
>         count++;
>   
> @@ -468,12 +464,18 @@ grub_memalign (grub_size_t align, grub_size_t size)
>              * Try again even if this fails, in case it was able to partially
>              * satisfy the request
>              */
> -          grub_mm_add_region_fn (size, GRUB_MM_ADD_REGION_NONE);
> +          grub_mm_add_region_fn (rsize, GRUB_MM_ADD_REGION_NONE);
>             goto again;
>           }
>   
>         /* fallthrough */
>   
> +    case 2:
> +      /* Invalidate disk caches.  */
> +      grub_disk_cache_invalidate_all ();
> +      count++;
> +      goto again;
> +
>       default:
>         break;
>       }


