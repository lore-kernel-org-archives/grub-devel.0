Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p55tl-0000XG-GF
	for mharc-grub-devel@gnu.org; Tue, 13 Dec 2022 09:04:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p55te-0000Uh-MU
 for grub-devel@gnu.org; Tue, 13 Dec 2022 09:04:39 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p55tc-0004ZB-A6
 for grub-devel@gnu.org; Tue, 13 Dec 2022 09:04:37 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46596 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2164320AbiLMOEb (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 13 Dec 2022 15:04:31 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 13 Dec 2022 15:04:28 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Zhang Boyang <zhangboyang.id@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 2/2] mm: Preallocate some space when adding new regions
Message-ID: <20221213140428.u3jntx3mh3wzrwxv@tomti.i.net-space.pl>
References: <20221129141734.123708-1-zhangboyang.id@gmail.com>
 <20221129141734.123708-3-zhangboyang.id@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20221129141734.123708-3-zhangboyang.id@gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 13 Dec 2022 14:04:39 -0000

On Tue, Nov 29, 2022 at 10:17:34PM +0800, Zhang Boyang wrote:
> When grub_memalign() encounters out-of-memory, it will try
> grub_mm_add_region_fn() to request more memory from system firmware.
> However, it doesn't preallocate memory space for future allocation
> requests. In extreme cases, it requires one call to
> grub_mm_add_region_fn() for each memory allocation request, which may be
> too slow if those requests are small (e.g. about 4KB).

s/, which may ... are small (e.g. about 4KB)./. This can be very slow./

> This patch introduces GRUB_MM_HEAP_GROW, the minimal heap growth

s/GRUB_MM_HEAP_GROW/GRUB_MM_HEAP_GROW_EXTRA/

> granularity. The new region size is now set to the bigger one of
> original value and GRUB_MM_HEAP_GROW. Thus, it will result in some
> memory space preallocated if current allocations request is small.
>
> The value of GRUB_MM_HEAP_GROW is set to 1MB. If this value is smaller,
> the cost of small memory allocations will be higher. If this value is
> larger, more memory will be wasted and it might cause out-of-memory on
> machines with small amount of RAM.
>
> Signed-off-by: Zhang Boyang <zhangboyang.id@gmail.com>
> ---
>  grub-core/kern/mm.c       | 3 +++
>  include/grub/mm_private.h | 3 +++
>  2 files changed, 6 insertions(+)
>
> diff --git a/grub-core/kern/mm.c b/grub-core/kern/mm.c
> index 973cb6b15..83c618c5b 100644
> --- a/grub-core/kern/mm.c
> +++ b/grub-core/kern/mm.c
> @@ -452,6 +452,9 @@ grub_memalign (grub_size_t align, grub_size_t size)
>        if (grub_add (bound, GRUB_MM_MAX_COST, &grow))
>  	goto fail;
>
> +      /* Calculate optimal size of heap growth. */
> +      grow = grub_max (grow, GRUB_MM_HEAP_GROW);

This should be "if (grub_add (grow, GRUB_MM_HEAP_GROW, &grow))..."

And it should happen before first grub_mm_add_region_fn() call.

>        /* Request additional pages, contiguous */
>        count++;
>
> diff --git a/include/grub/mm_private.h b/include/grub/mm_private.h
> index f212110e4..268fbf094 100644
> --- a/include/grub/mm_private.h
> +++ b/include/grub/mm_private.h
> @@ -104,6 +104,9 @@ typedef struct grub_mm_region
>   */
>  #define GRUB_MM_MAX_COST 0x1000
>
> +/* Minimal heap growth granularity when existing heap space is exhausted. */
> +#define GRUB_MM_HEAP_GROW 0x100000

Is 1 MiB enough? I think yes but prefer to double check...

Daniel

