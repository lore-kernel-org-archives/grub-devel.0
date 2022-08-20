Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oPQpX-0000Dy-PY
	for mharc-grub-devel@gnu.org; Sat, 20 Aug 2022 11:56:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42530)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1oPQpV-0000DT-Vy
 for grub-devel@gnu.org; Sat, 20 Aug 2022 11:56:10 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122]:54904)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1oPQpT-00082h-Jm
 for grub-devel@gnu.org; Sat, 20 Aug 2022 11:56:09 -0400
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 619643F11F
 for <grub-devel@gnu.org>; Sat, 20 Aug 2022 15:56:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1661010963;
 bh=PINVLl+NNRDSJLqyrnvGEbVIkbLbIHegFXXohyj5Hic=;
 h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
 In-Reply-To:Content-Type;
 b=b6VCG0YPdATCoQFW7mXAQZEG+t+UeACHTSKMXXRtAeq7CjvzCHMiPOH141Ychivss
 VkaC+H+qCuFWi+7tWiAxWW8u+IZ0t2u2xLml2bk/dJeff6MPP3BuhoOElJLc9YkqyA
 qjQ78OsrdP0BsYrdD+yyK6uBz49bj5FHjch9E948gKeffdKS25ykd8668f0zmOG2K8
 kbbZr9aW9bM++tJ7eMgvED1B1jbNA8Kgl0953hQTmYJFDmPBW4n0mOBI5cHgOXjLx3
 7npvDxYD4aEX6bW5X+8tdNctloi5F0mOurN/QDeRYsBwiQ6T8otRZQTNemFCRhUIaw
 0W2BANTWdPlBA==
Received: by mail-wr1-f70.google.com with SMTP id
 t12-20020adfba4c000000b0021e7440666bso1159991wrg.22
 for <grub-devel@gnu.org>; Sat, 20 Aug 2022 08:56:03 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:in-reply-to:from:references:cc:to
 :content-language:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc;
 bh=PINVLl+NNRDSJLqyrnvGEbVIkbLbIHegFXXohyj5Hic=;
 b=TWZaeqkHTqUF/Zv5qt4nhXFGSqNIMlN4ogGNwrg4up7DyiaQghWvLP2usaBOuz+VwX
 DraBzZ1Zo9oyGXq6JjDvPTNMbpyHxJHBkxLZ041nJaahwj1//GmLPbxN/LKxC8gIlE3l
 VWb8znH4Hgi3nPwtcpkNRUc4hpTKI6Vxf8kOyx85uMxZp0ocrD3+3HHNcDzonn5F54o2
 TANTgX22lauG0EzNAbkN+Vp67ptIfvh6mM2OBfrzucxu1DTbPzIgQ5eQ27Rqe37W/1WZ
 KjzDLO/UBXV6bJmjJvWR683pl33If9FsYgjOsX1rIcSmCrvH9Fmr5TwUgjnOAhKxDBpK
 A+MQ==
X-Gm-Message-State: ACgBeo0h8mbHTR3tN4qgwpwM0dEa9YrC8tAGIBkKXAdHXlxlUGLefpY6
 c8Nb+vePMXc2pGtURg50AIbDBnuZ4ZeoFecGqziLfF5qqQ0cwmCBHt2rUrXvkndWVooqZRh51R9
 KTBSIhWYH/Zs0V8B8m4insr5IKkl0
X-Received: by 2002:a7b:cd0f:0:b0:3a5:ec59:daf0 with SMTP id
 f15-20020a7bcd0f000000b003a5ec59daf0mr10647924wmj.13.1661010962899; 
 Sat, 20 Aug 2022 08:56:02 -0700 (PDT)
X-Google-Smtp-Source: AA6agR6Fsb39H+Y9LjcZtpS1vHSd3OY+ztw96IlSdHI6zzNtVL221GWzGQryosGtjJU2vjZ0xQdfHg==
X-Received: by 2002:a7b:cd0f:0:b0:3a5:ec59:daf0 with SMTP id
 f15-20020a7bcd0f000000b003a5ec59daf0mr10647913wmj.13.1661010962527; 
 Sat, 20 Aug 2022 08:56:02 -0700 (PDT)
Received: from [192.168.123.94] (ip-084-118-157-002.um23.pools.vodafone-ip.de.
 [84.118.157.2]) by smtp.gmail.com with ESMTPSA id
 m5-20020a05600c4f4500b003a5fa79007fsm9451244wmq.7.2022.08.20.08.56.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 20 Aug 2022 08:56:02 -0700 (PDT)
Message-ID: <06a85bfa-deed-78a0-3ddb-faba17fcca32@canonical.com>
Date: Sat, 20 Aug 2022 17:56:00 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.1.0
Subject: Re: [PATCH] kern/efi/mm: Double the default heap size
Content-Language: en-US
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Hector Martin <marcan@marcan.st>
References: <20220820152412.158952-1-marcan@marcan.st>
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
In-Reply-To: <20220820152412.158952-1-marcan@marcan.st>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=heinrich.schuchardt@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.082,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 NICE_REPLY_A=-0.001, RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Sat, 20 Aug 2022 15:56:10 -0000

On 8/20/22 17:24, Hector Martin via Grub-devel wrote:
> GRUB is already running out of memory on Apple M1 systems, causing
> graphics init to fail, as of the latest Git changes. Since dynamic
> growing of the heap isn't done yet, double the default heap size for
> now.
> 
> Signed-off-by: Hector Martin <marcan@marcan.st>
> ---
>   grub-core/kern/efi/mm.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
> index d290c9a76270..377d8d3a1c1b 100644
> --- a/grub-core/kern/efi/mm.c
> +++ b/grub-core/kern/efi/mm.c
> @@ -39,7 +39,7 @@
>   #define MEMORY_MAP_SIZE	0x3000
>   
>   /* The default heap size for GRUB itself in bytes.  */
> -#define DEFAULT_HEAP_SIZE	0x100000
> +#define DEFAULT_HEAP_SIZE	0x200000

GRUB's memory is allocated as LoaderCode and therefore released at 
ExitBootServices(). There should be no problem to allocate even much 
higher amounts of memory.

Reviewed-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>

Beyond the scope of this patch:

Using LoaderCode here seems wrong. Heap should be LoaderData.

The problematic part of heap allocation is function add_memory_regions() 
that does not let AllocatePages() do its job to find a fitting region 
but just forces a random free memory region. It would be preferable to 
call AllocatePages() not with GRUB_EFI_ALLOCATE_ADDRESS but with 
GRUB_EFI_ALLOCATE_MAX_ADDRESS to avoid problems on architectures that 
want to move the kernel into low memory.

Best regards

Heinrich

>   
>   static void *finish_mmap_buf = 0;
>   static grub_efi_uintn_t finish_mmap_size = 0;


