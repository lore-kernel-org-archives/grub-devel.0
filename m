Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1msSI8-00039o-D2
	for mharc-grub-devel@gnu.org; Wed, 01 Dec 2021 11:17:08 -0500
Received: from eggs.gnu.org ([209.51.188.92]:33334)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1msSI6-00034I-G5
 for grub-devel@gnu.org; Wed, 01 Dec 2021 11:17:06 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:54409)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1msSI4-0005KK-CD
 for grub-devel@gnu.org; Wed, 01 Dec 2021 11:17:06 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55288 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S170200AbhLAQQ6 (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 1 Dec 2021 17:16:58 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 1 Dec 2021 17:16:56 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] Use full btrfs bootloader area
Message-ID: <20211201161656.x2z4ejxybackg34m@tomti.i.net-space.pl>
References: <20211102081106.11484-1-mchang@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20211102081106.11484-1-mchang@suse.com>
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
X-List-Received-Date: Wed, 01 Dec 2021 16:17:06 -0000

On Tue, Nov 02, 2021 at 04:11:06PM +0800, Michael Chang via Grub-devel wrote:
> Up to now grub can only embed to the first 64 KiB before primary

s/grub/GRUB/

> superblock of btrfs, effectively limiting the size that could
> consequently pose restrictions to feature enablement like advancing zstd

s/advancing/advanced/?

> compression.
>
> This patch attempts to utilize full unused area reserved by btrfs for
> bootloader outlined in the document [1] where this paragraph quoted.
>
> "The first 1MiB on each device is unused with the exception of primary
> superblock that is on the offset 64KiB and spans 4KiB."
>
> Apart from that, adjacent sectors to superblock and first block group
> are not used for embedding in case of overflow and it's tracing.

What do you mean by "it's tracing" here?

> This patch has been tested to provide out of the box support to btrfs
> zstd compression with which grub has been installed to the partition.

s/grub/GRUB/

> [1] https://btrfs.wiki.kernel.org/index.php/Manpage/btrfs(5)#BOOTLOADER_SUPPORT
>
> Signed-off-by: Michael Chang <mchang@suse.com>
> ---
>  grub-core/fs/btrfs.c | 80 +++++++++++++++++++++++++++++++++++++-------
>  1 file changed, 67 insertions(+), 13 deletions(-)
>
> diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
> index 63203034d..dcd4635f1 100644
> --- a/grub-core/fs/btrfs.c
> +++ b/grub-core/fs/btrfs.c
> @@ -2159,6 +2159,35 @@ grub_btrfs_label (grub_device_t device, char **label)
>  }
>
>  #ifdef GRUB_UTIL
> +
> +struct embed_region {
> +  unsigned int offset;

s/offset/start/

> +  unsigned int len;

s/len/secs/

> +};
> +
> +#define KB_TO_SECTOR(x) ((x) << 1)

I think this macro belongs to the include/grub/disk.h. Additionally, it
should be named, e.g., KiB_TO_GRUB_DISK_SECS and use GRUB_DISK_SECTOR_BITS.

> +/*
> + * https://btrfs.wiki.kernel.org/index.php/Manpage/btrfs(5)#BOOTLOADER_SUPPORT
> + * The first 1MiB on each device is unused with the exception of primary
> + * superblock that is on the offset 64KiB and spans 4KiB.
> + */
> +
> +static const struct {
> +  struct embed_region available;
> +  struct embed_region used[6];
> +} area = {

s/area/btrfs_head/?

> +  .available = {0, KB_TO_SECTOR(1024)}, /* The first 1MiB */

Missing space between KB_TO_SECTOR and "(".

> +  .used = {
> +    {0, 1},                              /* boot.S */
> +    {KB_TO_SECTOR(64) - 1, 1},           /* overflow guard */

Ditto and below...

> +    {KB_TO_SECTOR(64), KB_TO_SECTOR(4)}, /* 4KiB superblock */
> +    {KB_TO_SECTOR(68), 1},               /* overflow guard */
> +    {KB_TO_SECTOR(1024) - 1, 1},         /* overflow guard */
> +    {0, 0}                               /* array terminator */
> +  }
> +};
> +
>  static grub_err_t
>  grub_btrfs_embed (grub_device_t device __attribute__ ((unused)),
>  		  unsigned int *nsectors,
> @@ -2166,25 +2195,50 @@ grub_btrfs_embed (grub_device_t device __attribute__ ((unused)),
>  		  grub_embed_type_t embed_type,
>  		  grub_disk_addr_t **sectors)
>  {
> -  unsigned i;
> +  unsigned int i, j;
> +  const struct embed_region *u;
> +  grub_disk_addr_t *map;
> +  unsigned int n = 0;
>
>    if (embed_type != GRUB_EMBED_PCBIOS)
>      return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
>  		       "BtrFS currently supports only PC-BIOS embedding");
>
> -  if (64 * 2 - 1 < *nsectors)
> -    return grub_error (GRUB_ERR_OUT_OF_RANGE,
> -		       N_("your core.img is unusually large.  "
> -			  "It won't fit in the embedding area"));
> -
> -  *nsectors = 64 * 2 - 1;
> -  if (*nsectors > max_nsectors)
> -    *nsectors = max_nsectors;
> -  *sectors = grub_calloc (*nsectors, sizeof (**sectors));
> -  if (!*sectors)
> +  map = grub_calloc (area.available.len, sizeof (*map));
> +  if (!map)

if (map == NULL)

>      return grub_errno;
> -  for (i = 0; i < *nsectors; i++)
> -    (*sectors)[i] = i + 1;
> +
> +  for (u = area.used; u->len; ++u)
> +    {
> +      unsigned int end = u->offset + u->len;
> +
> +      if (end > area.available.len)
> +        end = area.available.len;
> +      for (i = u->offset; i < end; ++i)
> +        map[i] = 1;
> +    }
> +
> +  for (i = 0; i < area.available.len; ++i)
> +    if (map[i] == 0)
> +      n++;
> +
> +  if (n < *nsectors)
> +    {
> +      grub_free (map);
> +      return grub_error (GRUB_ERR_OUT_OF_RANGE,
> +		         N_("your core.img is unusually large.  "
> +			    "It won't fit in the embedding area"));
> +    }
> +
> +  if (n > max_nsectors)
> +    n = max_nsectors;
> +
> +  for (i = 0, j = 0; i < area.available.len && j < n; ++i)
> +    if (map[i] == 0)
> +      map[j++] = area.available.offset + i;

I am not fully sure what is happening in this loop. In general I would
be happy if you add more comments before each step in the code above.

Daniel

