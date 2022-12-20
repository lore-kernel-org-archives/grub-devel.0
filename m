Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p7gJn-0000tZ-T3
	for mharc-grub-devel@gnu.org; Tue, 20 Dec 2022 12:22:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p7gJm-0000tP-Au
 for grub-devel@gnu.org; Tue, 20 Dec 2022 12:22:18 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p7gJk-0004Ad-Er
 for grub-devel@gnu.org; Tue, 20 Dec 2022 12:22:17 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:40478 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2170507AbiLTRUP (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 20 Dec 2022 18:20:15 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 20 Dec 2022 18:20:13 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Zhang Boyang <zhangboyang.id@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2 2/2] mm: Preallocate some space when adding new regions
Message-ID: <20221220172013.qvd2dg2tz2n5piqu@tomti.i.net-space.pl>
References: <78b71224-5956-e806-2638-4f66dca99d08@gmail.com>
 <20221215111921.132967-3-zhangboyang.id@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20221215111921.132967-3-zhangboyang.id@gmail.com>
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
X-List-Received-Date: Tue, 20 Dec 2022 17:22:18 -0000

On Thu, Dec 15, 2022 at 07:19:25PM +0800, Zhang Boyang wrote:
> When grub_memalign() encounters out-of-memory, it will try
> grub_mm_add_region_fn() to request more memory from system firmware.
> However, it doesn't preallocate memory space for future allocation
> requests. In extreme cases, it requires one call to
> grub_mm_add_region_fn() for each memory allocation request. This can be
> very slow.
>
> This patch introduces GRUB_MM_HEAP_GROW_EXTRA, the minimal heap growth
> granularity. The new region size is now set to the bigger one of
> original value and GRUB_MM_HEAP_GROW_EXTRA. Thus, it will result in some
> memory space preallocated if current allocations request is small.
>
> The value of GRUB_MM_HEAP_GROW_EXTRA is set to 1MB. If this value is
> smaller, the cost of small memory allocations will be higher. If this
> value is larger, more memory will be wasted and it might cause
> out-of-memory on machines with small amount of RAM.
>
> Signed-off-by: Zhang Boyang <zhangboyang.id@gmail.com>
> ---
>  grub-core/kern/mm.c       | 3 ++-
>  include/grub/mm_private.h | 3 +++
>  2 files changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/kern/mm.c b/grub-core/kern/mm.c
> index 20bb54dde..f023247bb 100644
> --- a/grub-core/kern/mm.c
> +++ b/grub-core/kern/mm.c
> @@ -449,11 +449,12 @@ grub_memalign (grub_size_t align, grub_size_t size)
>      goto fail;
>
>    /*
> -   * Pre-calculate the size of heap growth (if applicable),
> +   * Pre-calculate the optimal size of heap growth (if applicable),
>     * with region management overhead taken into account.
>     */
>    if (grub_add (bound, GRUB_MM_MGMT_OVERHEAD, &grow))
>      goto fail;
> +  grow = grub_max (grow, GRUB_MM_HEAP_GROW_EXTRA);
>
>    align = (align >> GRUB_MM_ALIGN_LOG2);
>    if (align == 0)
> diff --git a/include/grub/mm_private.h b/include/grub/mm_private.h
> index 96c2d816b..6e4256555 100644
> --- a/include/grub/mm_private.h
> +++ b/include/grub/mm_private.h
> @@ -95,6 +95,9 @@ typedef struct grub_mm_region
>  }
>  *grub_mm_region_t;
>
> +/* Minimal heap growth granularity when existing heap space is exhausted. */
> +#define GRUB_MM_HEAP_GROW_EXTRA 0x100000

Please move this constant to the beginning of the grub-core/kern/mm.c file.

Otherwise LGTM...

Daniel

