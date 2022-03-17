Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nUklR-0005Sv-BU
	for mharc-grub-devel@gnu.org; Thu, 17 Mar 2022 03:41:41 -0400
Received: from eggs.gnu.org ([209.51.188.92]:46376)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1nUklO-0005O5-B4
 for grub-devel@gnu.org; Thu, 17 Mar 2022 03:41:38 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11]:51063 helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1nUklM-0007fC-C3
 for grub-devel@gnu.org; Thu, 17 Mar 2022 03:41:38 -0400
Received: from [192.168.0.3] (ip5f5aef3c.dynamic.kabel-deutschland.de
 [95.90.239.60])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id AD4E061EA192E;
 Thu, 17 Mar 2022 08:41:32 +0100 (CET)
Message-ID: <7070992d-8e60-8f21-0f25-b30b57768cd8@molgen.mpg.de>
Date: Thu, 17 Mar 2022 08:41:32 +0100
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.7.0
Subject: Re: [PATCH 3/3] reed_solomon: Fix array subscript 0 is outside array
 bounds
Content-Language: en-US
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org
References: <20220317064342.25671-1-mchang@suse.com>
 <20220317064342.25671-4-mchang@suse.com>
From: Paul Menzel <pmenzel@molgen.mpg.de>
In-Reply-To: <20220317064342.25671-4-mchang@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=141.14.17.11; envelope-from=pmenzel@molgen.mpg.de;
 helo=mx1.molgen.mpg.de
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-0.001,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 17 Mar 2022 07:41:38 -0000

Dear Michael,


Thank you for working on that.


Am 17.03.22 um 07:43 schrieb Michael Chang via Grub-devel:
> The grub_absolute_pointer() is a compound expression that can only work
> within a function. We are out of luck here when the pointer variables
> require global definition due to ATTRIBUTE_TEXT that have to use fully
> initialized global definition because of the way linkers work.
> 
>   static gf_single_t * const gf_powx ATTRIBUTE_TEXT = (void *) 0x100000;
> 
> For the reason given above, use gcc diagnostic pragmas to suppress the
> array-bounds warning.

Can you please share the exact GCC warning messages?


Kind regards,

Paul


> Signed-off-by: Michael Chang <mchang@suse.com>
> ---
>   grub-core/lib/reed_solomon.c | 9 +++++++++
>   1 file changed, 9 insertions(+)
> 
> diff --git a/grub-core/lib/reed_solomon.c b/grub-core/lib/reed_solomon.c
> index 82779a296b..562bd2e3e3 100644
> --- a/grub-core/lib/reed_solomon.c
> +++ b/grub-core/lib/reed_solomon.c
> @@ -102,6 +102,11 @@ static gf_single_t errvals[256];
>   static gf_single_t eqstat[65536 + 256];
>   #endif
>   
> +#if __GNUC__ == 12
> +#pragma GCC diagnostic push
> +#pragma GCC diagnostic ignored "-Warray-bounds"
> +#endif
> +
>   static gf_single_t
>   gf_mul (gf_single_t a, gf_single_t b)
>   {
> @@ -319,6 +324,10 @@ decode_block (gf_single_t *ptr, grub_size_t s,
>       }
>   }
>   
> +#if __GNUC__ == 12
> +#pragma GCC diagnostic pop
> +#endif
> +
>   #if !defined (STANDALONE)
>   static void
>   encode_block (gf_single_t *ptr, grub_size_t s,

