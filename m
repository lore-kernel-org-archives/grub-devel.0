Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p7gJl-0000t7-KU
	for mharc-grub-devel@gnu.org; Tue, 20 Dec 2022 12:22:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p7gJk-0000sy-2k
 for grub-devel@gnu.org; Tue, 20 Dec 2022 12:22:16 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p7gJh-0004Ad-4h
 for grub-devel@gnu.org; Tue, 20 Dec 2022 12:22:14 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:40470 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2161749AbiLTRQU (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 20 Dec 2022 18:16:20 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 20 Dec 2022 18:16:18 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Zhang Boyang <zhangboyang.id@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2 1/2] mm: Adjust new region size to take management
 overhead into account
Message-ID: <20221220171618.soqyybc66vpjbekg@tomti.i.net-space.pl>
References: <78b71224-5956-e806-2638-4f66dca99d08@gmail.com>
 <20221215111921.132967-2-zhangboyang.id@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20221215111921.132967-2-zhangboyang.id@gmail.com>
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
X-List-Received-Date: Tue, 20 Dec 2022 17:22:16 -0000

Please do not send your new sets of patches as a reply to previous
discussions. If you do that then it is more difficult to find them
in threaded views.

On Thu, Dec 15, 2022 at 07:19:23PM +0800, Zhang Boyang wrote:
> When grub_memalign() encounters out-of-memory, it will try
> grub_mm_add_region_fn() to request more memory from system firmware.
> However, the size passed to it doesn't take region management overhead
> into account. Adding a memory area of "size" bytes will result in a heap
> region of less than "size" bytes truely avaliable. Thus, the new region
> may not be adequate for current allocation request, confusing
> out-of-memory handling code.
>
> This patch introduces GRUB_MM_MGMT_OVERHEAD to address the region
> management overhead (e.g. metadata, padding). The value of this new
> constant should make grub_malloc(size) always success after a successful
> call to grub_mm_init_region(addr, size + GRUB_MM_MGMT_OVERHEAD).
>
> The new region size is now set to "size + GRUB_MM_MGMT_OVERHEAD", thus
> if grub_mm_add_region_fn() succeeded, current allocation request can
> always success.
>
> Signed-off-by: Zhang Boyang <zhangboyang.id@gmail.com>
> ---
>  grub-core/kern/mm.c | 37 ++++++++++++++++++++++++++++++++++---
>  1 file changed, 34 insertions(+), 3 deletions(-)
>
> diff --git a/grub-core/kern/mm.c b/grub-core/kern/mm.c
> index ae2279133..20bb54dde 100644
> --- a/grub-core/kern/mm.c
> +++ b/grub-core/kern/mm.c
> @@ -232,6 +232,7 @@ grub_mm_init_region (void *addr, grub_size_t size)
>  		addr, size);
>    /* Allocate a region from the head.  */
>    r = (grub_mm_region_t) ALIGN_UP ((grub_addr_t) addr, GRUB_MM_ALIGN);
> +#define GRUB_MM_MGMT_OVERHEAD_HEAD_PADDING	(GRUB_MM_ALIGN - 1)
>
>    /* If this region is too small, ignore it.  */
>    if (size < GRUB_MM_ALIGN + (char *) r - (char *) addr + sizeof (*r))
> @@ -239,15 +240,18 @@ grub_mm_init_region (void *addr, grub_size_t size)
>
>    size -= (char *) r - (char *) addr + sizeof (*r);
>
> +#define GRUB_MM_MGMT_OVERHEAD_MM_HEADER		sizeof (struct grub_mm_header)
>    h = (grub_mm_header_t) (r + 1);
>    h->next = h;
>    h->magic = GRUB_MM_FREE_MAGIC;
>    h->size = (size >> GRUB_MM_ALIGN_LOG2);
>
> +#define GRUB_MM_MGMT_OVERHEAD_REGION_HEADER	sizeof (struct grub_mm_region)
>    r->first = h;
>    r->pre_size = (grub_addr_t) r - (grub_addr_t) addr;
>    r->size = (h->size << GRUB_MM_ALIGN_LOG2);
>    r->post_size = size - r->size;
> +#define GRUB_MM_MGMT_OVERHEAD_TAIL_PADDING	(GRUB_MM_ALIGN - 1)

Please do not sprinkle constants definitions over the code. This does
not help in reading. Additionally, I think these extra constants
make code less readable.

>    /* Find where to insert this region. Put a smaller one before bigger ones,
>       to prevent fragmentation.  */
> @@ -259,6 +263,17 @@ grub_mm_init_region (void *addr, grub_size_t size)
>    r->next = q;
>  }
>
> +/*
> + * GRUB_MM_MGMT_OVERHEAD is an upper bound of management overhead of
> + * each region, with any possible padding taken into account.
> + * The value should make grub_malloc(size) always success after a successful
> + * call to grub_mm_init_region(addr, size + GRUB_MM_MGMT_OVERHEAD).
> + */
> +#define GRUB_MM_MGMT_OVERHEAD (GRUB_MM_MGMT_OVERHEAD_HEAD_PADDING + \
> +			       GRUB_MM_MGMT_OVERHEAD_REGION_HEADER + \
> +			       GRUB_MM_MGMT_OVERHEAD_MM_HEADER + \
> +			       GRUB_MM_MGMT_OVERHEAD_TAIL_PADDING)

I do not think this math is correct. Please use mine from previous
reply. When it is wrong please say where exactly it is wrong. OK, I can
agree using "sizeof (struct grub_mm_region)" is more readable than
"sizeof (*grub_mm_region_t)". Anything else?

And I would define GRUB_MM_MGMT_OVERHEAD constant at the beginning of
the grub-core/kern/mm.c file before grub_mm_base definition.

>  /* Allocate the number of units N with the alignment ALIGN from the ring
>   * buffer given in *FIRST.  ALIGN must be a power of two. Both N and
>   * ALIGN are in units of GRUB_MM_ALIGN.  Return a non-NULL if successful,
> @@ -410,6 +425,7 @@ grub_memalign (grub_size_t align, grub_size_t size)
>  {
>    grub_mm_region_t r;
>    grub_size_t n = ((size + GRUB_MM_ALIGN - 1) >> GRUB_MM_ALIGN_LOG2) + 1;
> +  grub_size_t bound, grow;

I think you do not need bound at all. Just use grow...

>    int count = 0;
>
>    if (!grub_mm_base)
> @@ -418,10 +434,25 @@ grub_memalign (grub_size_t align, grub_size_t size)
>    if (size > ~(grub_size_t) align)
>      goto fail;
>
> +  /*
> +   * If we have a free chunk whose real size is bigger than or equal to
> +   * "size + align", the alignment requirement can always be satisfied.
> +   * However, this is an overestimate. The allocation may still success even if
> +   * all free chunks are smaller than "size + align".
> +   */
> +  bound = size + align;
> +
>    /* We currently assume at least a 32-bit grub_size_t,
>       so limiting allocations to <adress space size> - 1MiB
>       in name of sanity is beneficial. */
> -  if ((size + align) > ~(grub_size_t) 0x100000)
> +  if (bound > ~(grub_size_t) 0x100000)
> +    goto fail;
> +
> +  /*
> +   * Pre-calculate the size of heap growth (if applicable),
> +   * with region management overhead taken into account.
> +   */
> +  if (grub_add (bound, GRUB_MM_MGMT_OVERHEAD, &grow))
>      goto fail;
>
>    align = (align >> GRUB_MM_ALIGN_LOG2);
> @@ -447,7 +478,7 @@ grub_memalign (grub_size_t align, grub_size_t size)
>        count++;
>
>        if (grub_mm_add_region_fn != NULL &&
> -          grub_mm_add_region_fn (size, GRUB_MM_ADD_REGION_CONSECUTIVE) == GRUB_ERR_NONE)
> +          grub_mm_add_region_fn (grow, GRUB_MM_ADD_REGION_CONSECUTIVE) == GRUB_ERR_NONE)
>  	goto again;
>
>        /* fallthrough  */
> @@ -462,7 +493,7 @@ grub_memalign (grub_size_t align, grub_size_t size)
>             * Try again even if this fails, in case it was able to partially
>             * satisfy the request
>             */
> -          grub_mm_add_region_fn (size, GRUB_MM_ADD_REGION_NONE);
> +          grub_mm_add_region_fn (grow, GRUB_MM_ADD_REGION_NONE);
>            goto again;
>          }

Daniel

