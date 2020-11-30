Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kjkNv-0006Re-5Z
	for mharc-grub-devel@gnu.org; Mon, 30 Nov 2020 09:42:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:55606)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kjkNt-0006Px-32
 for grub-devel@gnu.org; Mon, 30 Nov 2020 09:42:33 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:59010)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kjkNq-0004v8-VN
 for grub-devel@gnu.org; Mon, 30 Nov 2020 09:42:32 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:33628 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2085723AbgK3OmS (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 30 Nov 2020 15:42:18 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 30 Nov 2020 15:42:14 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] disk: Move hardcoded max disk size literal to a
 GRUB_DISK_MAX_SECTORS in disk.h
Message-ID: <20201130144214.tamzdgvu5q5dzbhd@tomti.i.net-space.pl>
References: <20201127083624.3482953-1-development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20201127083624.3482953-1-development@efficientek.com>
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
X-List-Received-Date: Mon, 30 Nov 2020 14:42:33 -0000

On Fri, Nov 27, 2020 at 02:36:23AM -0600, Glenn Washburn wrote:
> There is a hardcoded maximum disk size that can be read or written from,
> currently set at 1EiB in grub_disk_adjust_range. Move the literal into a
> macro in disk.h, so our assumptions are more visible. This hard coded limit
> does not prevent using larger disks, just grub won't read/write past the
> limit. The comment accompanying this restriction didn't quite make sense to
> me, so its been modified.
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>
> ---
>  grub-core/kern/disk_common.c | 13 +++++++------
>  include/grub/disk.h          |  6 ++++++
>  2 files changed, 13 insertions(+), 6 deletions(-)
>
> diff --git a/grub-core/kern/disk_common.c b/grub-core/kern/disk_common.c
> index 5b92f670b..d20ed20d2 100644
> --- a/grub-core/kern/disk_common.c
> +++ b/grub-core/kern/disk_common.c
> @@ -32,13 +32,14 @@ grub_disk_adjust_range (grub_disk_t disk, grub_disk_addr_t *sector,
>    /* Transform total_sectors to number of 512B blocks.  */
>    total_sectors = grub_disk_from_native_sector (disk, disk->total_sectors);
>
> -  /* Some drivers have problems with disks above reasonable.
> -     Treat unknown as 1EiB disk. While on it, clamp the size to 1EiB.
> -     Just one condition is enough since GRUB_DISK_UNKNOWN_SIZE << ls is always
> -     above 9EiB.
> +  /*
> +     Some drivers have problems with disks above reasonable sizes.
> +     Clamp the size to GRUB_DISK_MAX_SECTORS. Just one condition is enough
> +     since GRUB_DISK_UNKNOWN_SIZE is always above GRUB_DISK_MAX_SECTORS,
> +     assuming a maximum 4KiB sector size.
>    */
> -  if (total_sectors > (1ULL << 51))
> -    total_sectors = (1ULL << 51);
> +  if (total_sectors > GRUB_DISK_MAX_SECTORS)
> +    total_sectors = GRUB_DISK_MAX_SECTORS;
>
>    if ((total_sectors <= *sector
>         || ((*offset + size + GRUB_DISK_SECTOR_SIZE - 1)
> diff --git a/include/grub/disk.h b/include/grub/disk.h
> index 1a9e8fcf4..0bf08091f 100644
> --- a/include/grub/disk.h
> +++ b/include/grub/disk.h
> @@ -157,6 +157,12 @@ struct grub_disk_memberlist
>  typedef struct grub_disk_memberlist *grub_disk_memberlist_t;
>  #endif
>
> +/*
> +   Some drivers have problems with disks above reasonable sizes.
> +   Set max disk size at 1EiB.

The comment is formatted incorrectly [1].

> +*/
> +#define GRUB_DISK_MAX_SECTORS	(1ULL << (60 - 9))
> +
>  /* The sector size.  */
>  #define GRUB_DISK_SECTOR_SIZE	0x200
>  #define GRUB_DISK_SECTOR_BITS	9

Please move the constant below these definitions and do this:
  #define GRUB_DISK_MAX_SECTORS		(1ULL << (60 - GRUB_DISK_SECTOR_BITS))

[1] https://www.gnu.org/software/grub/manual/grub-dev/grub-dev.html#Comments

