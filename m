Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1olV10-0007hL-Ls
	for mharc-grub-devel@gnu.org; Thu, 20 Oct 2022 08:51:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58084)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1olV0M-0007Ed-Sg
 for grub-devel@gnu.org; Thu, 20 Oct 2022 08:50:40 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:52053)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1olV0K-0004eB-Sj
 for grub-devel@gnu.org; Thu, 20 Oct 2022 08:50:34 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:44038 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2155878AbiJTMuN (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 20 Oct 2022 14:50:13 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 20 Oct 2022 14:50:10 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Zhang Boyang <zhangboyang.id@gmail.com>
Cc: grub-devel@gnu.org, ps@pks.im, jim945@mail.ru, glin@suse.com,
 dja@axtens.net, droidbittin@gmail.com,
 heinrich.schuchardt@canonical.com, langner.marcel@myiq.de, marcan@marcan.st
Subject: Re: [PATCH v4 2/2] mm: Better handling of adding new regions
Message-ID: <20221020125010.7vyjn5qynl7tgol3@tomti.i.net-space.pl>
References: <20221015141512.72193-1-zhangboyang.id@gmail.com>
 <20221015141512.72193-3-zhangboyang.id@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20221015141512.72193-3-zhangboyang.id@gmail.com>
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
X-List-Received-Date: Thu, 20 Oct 2022 12:50:54 -0000

On Sat, Oct 15, 2022 at 10:15:12PM +0800, Zhang Boyang wrote:
> Previously, there are two problems of the handling of adding new

Please drop "Previously". It is not needed...

> regions. First, it doesn't take region management cost into account.
> Adding a memory area of `x` bytes will result in a heap region of less
> than `x` bytes avaliable. Thus, the new region might not adequate for
> current allocation request. Second, it doesn't pre-allocate a big region
> for small allocations, so it might be slow for many small allocations.
>
> This patch introduces GRUB_MM_MAX_COST to address the cost of region
> management. The value of this constant should make
> `grub_mm_init_region (addr, size + GRUB_MM_MAX_COST)` initialize a
> region of at least `size` free bytes available. The size of heap growth
> is now adjusted according this value before calling
> grub_mm_add_region_fn ().

This should be separate patch...

> This patch also introduces GRUB_MM_HEAP_GROW to address the minimal heap
> growth granularity. When a small allocation encounters heap space
> exhaustion, the size of heap growth is now expended to this value, and a
> new region of bigger size will be added. Thus subsequent allocations can
> use the remaining space of that new region.

... and this should be the second one, to be precise third patch in the series...

> Signed-off-by: Zhang Boyang <zhangboyang.id@gmail.com>
> ---
>  grub-core/kern/mm.c       | 18 +++++++++++++++---
>  include/grub/mm_private.h | 12 ++++++++++++
>  2 files changed, 27 insertions(+), 3 deletions(-)
>
> diff --git a/grub-core/kern/mm.c b/grub-core/kern/mm.c
> index ae2279133..fe630f061 100644
> --- a/grub-core/kern/mm.c
> +++ b/grub-core/kern/mm.c
> @@ -410,7 +410,9 @@ grub_memalign (grub_size_t align, grub_size_t size)
>  {
>    grub_mm_region_t r;
>    grub_size_t n = ((size + GRUB_MM_ALIGN - 1) >> GRUB_MM_ALIGN_LOG2) + 1;
> +  grub_size_t guarantee;
>    int count = 0;
> +  grub_size_t grow;
>
>    if (!grub_mm_base)
>      goto fail;
> @@ -418,10 +420,13 @@ grub_memalign (grub_size_t align, grub_size_t size)
>    if (size > ~(grub_size_t) align)
>      goto fail;
>
> +  /* Allocation can always success if max continuous free chunk >= guarantee */
> +  guarantee = size + align;
> +
>    /* We currently assume at least a 32-bit grub_size_t,
>       so limiting allocations to <adress space size> - 1MiB
>       in name of sanity is beneficial. */
> -  if ((size + align) > ~(grub_size_t) 0x100000)
> +  if (guarantee > ~(grub_size_t) 0x100000)
>      goto fail;
>
>    align = (align >> GRUB_MM_ALIGN_LOG2);
> @@ -443,11 +448,18 @@ grub_memalign (grub_size_t align, grub_size_t size)
>    switch (count)
>      {
>      case 0:
> +      /* Calculate optimal size of heap growth. */
> +      grow = grub_max(guarantee, GRUB_MM_HEAP_GROW);

Missing space before "(".

> +
> +      /* Adjust heap growth to address the cost of region management. */
> +      if (grub_add(grow, GRUB_MM_MAX_COST, &grow))

Ditto...

> +	goto fail;
> +
>        /* Request additional pages, contiguous */
>        count++;
>
>        if (grub_mm_add_region_fn != NULL &&
> -          grub_mm_add_region_fn (size, GRUB_MM_ADD_REGION_CONSECUTIVE) == GRUB_ERR_NONE)
> +          grub_mm_add_region_fn (grow, GRUB_MM_ADD_REGION_CONSECUTIVE) == GRUB_ERR_NONE)
>  	goto again;
>
>        /* fallthrough  */
> @@ -462,7 +474,7 @@ grub_memalign (grub_size_t align, grub_size_t size)
>             * Try again even if this fails, in case it was able to partially
>             * satisfy the request
>             */
> -          grub_mm_add_region_fn (size, GRUB_MM_ADD_REGION_NONE);
> +          grub_mm_add_region_fn (grow, GRUB_MM_ADD_REGION_NONE);
>            goto again;
>          }
>
> diff --git a/include/grub/mm_private.h b/include/grub/mm_private.h
> index 96c2d816b..a01ba2507 100644
> --- a/include/grub/mm_private.h
> +++ b/include/grub/mm_private.h
> @@ -95,6 +95,18 @@ typedef struct grub_mm_region
>  }
>  *grub_mm_region_t;
>
> +/*
> + * Set an upper bound of management cost of each region,
> + * with sizeof(struct grub_mm_region), sizeof(struct grub_mm_header) and
> + * any possible alignment or padding taken into account.

OK...

> + * The value should make `grub_mm_init_region (addr, size + GRUB_MM_MAX_COST)`
> + * initialize a region of at least `size` free bytes available.
> + */
> +#define GRUB_MM_MAX_COST 0x1000

... but why do not you use sizeof() here then?

> +
> +/* Minimal heap growth granularity, when existing heap space is exhausted. */
> +#define GRUB_MM_HEAP_GROW 0x100000

It would be nice if you shortly explain in the comment before why you
come up with this value.

Daniel

