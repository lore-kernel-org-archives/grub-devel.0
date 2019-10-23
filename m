Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iNEBv-0000rm-1U
	for mharc-grub-devel@gnu.org; Wed, 23 Oct 2019 06:48:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45720)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iNEBq-0000mP-Qu
 for grub-devel@gnu.org; Wed, 23 Oct 2019 06:48:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iNEBp-0006cS-Hm
 for grub-devel@gnu.org; Wed, 23 Oct 2019 06:48:30 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:56326)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iNEBp-0006c8-6V
 for grub-devel@gnu.org; Wed, 23 Oct 2019 06:48:29 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:33710 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1929559AbfJWKs0 (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 23 Oct 2019 12:48:26 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 23 Oct 2019 12:48:23 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <MChang@suse.com>
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Re: [PATCH] lvm: add lvm cache logical volume handling
Message-ID: <20191023104823.uxaqf5uxkr6jr3lx@tomti.i.net-space.pl>
References: <20191016061516.32129-1-mchang@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20191016061516.32129-1-mchang@suse.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Wed, 23 Oct 2019 10:48:34 -0000

On Wed, Oct 16, 2019 at 06:15:30AM +0000, Michael Chang wrote:
> The lvm cache logical volume is the logical volume consisting of the
> original and the cache pool logical volume. The original is usually on a
> larger and slower storage device while the cache pool is on a smaller
> and faster one. The performance of the original volume can be improved
> by storing the frequently used data on the cache pool to utilize the
> greater performance of faster device.
>
> The default cache mode "writethrough" ensures that any data written will
> be stored both in the cache and on the origin LV, therefore grub can go
> straight to read the original lv as no data loss is guarenteed.
>
> The second cache mode is "writeback", which delays writing from the
> cache pool back to the origin LV to have increased performance. The
> drawback is potential data loss if losing the associated cache device.
>
> During the boot time grub reads the LVM offline i.e. LVM volumes are not
> activated and mounted, IMHO it should be fine to read directly from
> original lv since all cached data should have been flushed back in the
> process of taking it offline.

Is it possible to enforce all GRUB writes to the original device instead
of cache during installation process?

> Signed-off-by: Michael Chang <mchang@suse.com>
> ---
>  grub-core/disk/lvm.c | 125 +++++++++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 125 insertions(+)
>
> diff --git a/grub-core/disk/lvm.c b/grub-core/disk/lvm.c
> index 32b9e289f..a1eeaa737 100644
> --- a/grub-core/disk/lvm.c
> +++ b/grub-core/disk/lvm.c
> @@ -272,6 +272,13 @@ grub_lvm_detect (grub_disk_t disk,
>
>    if (! vg)
>      {
> +      struct cache_lv {
> +	struct grub_diskfilter_lv *lv;
> +	char *cache_pool;
> +	char *origin;
> +	struct cache_lv *next;
> +      } *cache_lvs = NULL;

I would move struct cache_lv definition to the beginning of the file.
Though you can leave variable declaration here.

> +
>        /* First time we see this volume group. We've to create the
>  	 whole volume group structure. */
>        vg = grub_malloc (sizeof (*vg));
> @@ -701,6 +708,72 @@ grub_lvm_detect (grub_disk_t disk,
>  			  seg->nodes[seg->node_count - 1].name = tmp;
>  			}
>  		    }
> +		  else if (grub_memcmp (p, "cache\"",
> +				   sizeof ("cache\"") - 1) == 0)
> +		    {
> +		      struct cache_lv *cache;
> +
> +		      char *p2, *p3;
> +		      grub_ssize_t sz;
> +
> +		      cache = grub_zalloc (sizeof (*cache));
> +		      cache->lv = grub_zalloc (sizeof (*cache->lv));

You blindly assume that grub_zalloc() does not fail. This is dangerous.
Please fix it.

> +		      grub_memcpy (cache->lv, lv, sizeof (*cache->lv));
> +
> +		      if (lv->fullname)
> +			cache->lv->fullname = grub_strdup (lv->fullname);
> +		      if (lv->idname)
> +			cache->lv->idname = grub_strdup (lv->idname);
> +		      if (lv->name)
> +			cache->lv->name = grub_strdup (lv->name);

Same for grub_strdup()...

> +
> +		      skip_lv = 1;
> +
> +		      if (!(p2 = grub_strstr (p, "cache_pool = \"")))
> +			goto cache_lv_fail;
> +
> +		      if (!(p2 = grub_strchr (p2, '"')))
> +			goto cache_lv_fail;
> +
> +		      p3 = ++p2;
> +		      if (!(p3 = grub_strchr (p3, '"')))
> +			goto cache_lv_fail;
> +
> +		      sz = p3 - p2;
> +
> +		      cache->cache_pool = grub_malloc (sz + 1);

Same for grub_malloc() and below. Please fix all of them.

Daniel

