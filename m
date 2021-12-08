Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1muzNi-00047E-24
	for mharc-grub-devel@gnu.org; Wed, 08 Dec 2021 11:01:22 -0500
Received: from eggs.gnu.org ([209.51.188.92]:33654)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1muzNg-000474-QI
 for grub-devel@gnu.org; Wed, 08 Dec 2021 11:01:20 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:36593)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1muzNf-0002Bz-4P
 for grub-devel@gnu.org; Wed, 08 Dec 2021 11:01:20 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:38728 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2120200AbhLHQBK (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 8 Dec 2021 17:01:10 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 8 Dec 2021 17:01:07 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Daniel Axtens <dja@axtens.net>
Cc: grub-devel@gnu.org, development@efficientek.com
Subject: Re: [PATCH 5/6] mm: document grub_mm_init_region
Message-ID: <20211208160107.wfzgnb7xfmgsns4o@tomti.i.net-space.pl>
References: <20211124152250.1040794-1-dja@axtens.net>
 <20211124152250.1040794-6-dja@axtens.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20211124152250.1040794-6-dja@axtens.net>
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
X-List-Received-Date: Wed, 08 Dec 2021 16:01:21 -0000

On Thu, Nov 25, 2021 at 02:22:49AM +1100, Daniel Axtens wrote:
> grub_mm_init_region does some things that seem magical, especially
> around region merging. Make it a bit clearer.
>
> Signed-off-by: Daniel Axtens <dja@axtens.net>
> ---
>  grub-core/kern/mm.c | 30 +++++++++++++++++++++++++++++-
>  1 file changed, 29 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/kern/mm.c b/grub-core/kern/mm.c
> index bec960c18e2b..ef2025f929de 100644
> --- a/grub-core/kern/mm.c
> +++ b/grub-core/kern/mm.c
> @@ -128,23 +128,51 @@ grub_mm_init_region (void *addr, grub_size_t size)
>    if (((grub_addr_t) addr + 0x1000) > ~(grub_addr_t) size)
>      size = ((grub_addr_t) -0x1000) - (grub_addr_t) addr;
>
> +  /* Attempt to merge this region with every existing region */
>    for (p = &grub_mm_base, q = *p; q; p = &(q->next), q = *p)
> +    /*
> +     * Is the new region immediately below an existing region? That
> +     * is, is the address of the memory we're adding now (addr) + size
> +     * of the memory we're adding (size) + the bytes we couldn't use
> +     * at the start of the region we're considering (q->pre_size)
> +     * equal to the address of q? In other words, does the memory
> +     * looks like this?
> +     *
> +     * addr                          q
> +     *   |----size-----|-q->pre_size-|<q region>|
> +     */
>      if ((grub_uint8_t *) addr + size + q->pre_size == (grub_uint8_t *) q)
>        {
> +	/*
> +	 * Yes, we can merge. r is our new region, it's address is the
> +	 * first GRUB_MM_ALIGNed address above addr.

I think s/above/below/...

> +	 */
>  	r = (grub_mm_region_t) ALIGN_UP ((grub_addr_t) addr, GRUB_MM_ALIGN);
> +	/* Copy the region data across */
>  	*r = *q;
> +	/* Consider all the new size as pre-size */
>  	r->pre_size += size;
> -
> +
> +	/*
> +	 * If we have enough pre-size to create a block, create a
> +	 * block with it. Mark it as allocated and pass it to
> +	 * grub_free (), which will sort out getting it into the free
> +	 * list.
> +	 */
>  	if (r->pre_size >> GRUB_MM_ALIGN_LOG2)
>  	  {
>  	    h = (grub_mm_header_t) (r + 1);
> +	    /* block size is pre-size converted to cells */
>  	    h->size = (r->pre_size >> GRUB_MM_ALIGN_LOG2);
>  	    h->magic = GRUB_MM_ALLOC_MAGIC;
> +	    /* region size grows by block size converted back to bytes */
>  	    r->size += h->size << GRUB_MM_ALIGN_LOG2;
> +	    /* adjust pre_size to be accurate */
>  	    r->pre_size &= (GRUB_MM_ALIGN - 1);
>  	    *p = r;
>  	    grub_free (h + 1);
>  	  }
> +	/* Replace the old region with the new region */
>  	*p = r;
>  	return;
>        }

Otherwise LGTM...

If you are OK with the change above then I can make it for you before
applying the patch.

Daniel

