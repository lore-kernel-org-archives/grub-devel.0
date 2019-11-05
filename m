Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iRxnO-0004er-ID
	for mharc-grub-devel@gnu.org; Tue, 05 Nov 2019 07:18:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:55242)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iRxnM-0004cG-5M
 for grub-devel@gnu.org; Tue, 05 Nov 2019 07:18:49 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iRxnK-0007U6-Ow
 for grub-devel@gnu.org; Tue, 05 Nov 2019 07:18:48 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:52644)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iRxnK-0007Ta-EE
 for grub-devel@gnu.org; Tue, 05 Nov 2019 07:18:46 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50748 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1835119AbfKEMSo (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 5 Nov 2019 13:18:44 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 5 Nov 2019 13:18:41 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: David Sterba <dave@jikos.cz>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 1/1] btrfs: add support for new raid1c34 profiles
Message-ID: <20191105121841.hikaxyfj3dh46rvm@tomti.i.net-space.pl>
References: <cover.1572879417.git.dsterba@suse.com>
 <b69361bef0534a348a498ea51d655b02fcf4a550.1572879417.git.dsterba@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <b69361bef0534a348a498ea51d655b02fcf4a550.1572879417.git.dsterba@suse.com>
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
X-List-Received-Date: Tue, 05 Nov 2019 12:18:49 -0000

On Mon, Nov 04, 2019 at 05:23:22PM +0100, David Sterba wrote:
> There are new 3- and 4-copy variants of RAID1, estimated to be merged to
> kernel 5.5. Add the two new profiles to the list of recognized ones. As
> this builds on the same code as RAID1, only the redundancy level needs
> to be adjusted, the rest is done by the existing code.
>
> Signed-off-by: David Sterba <dsterba@suse.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com> but I will apply it
if patches are in Linux kernel 5.5 (or later). So, please drop me a line
when it happens.

Daniel

> ---
>  grub-core/fs/btrfs.c | 12 ++++++++++--
>  1 file changed, 10 insertions(+), 2 deletions(-)
>
> diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
> index 48bd3d04a5e6..66e301b3f13c 100644
> --- a/grub-core/fs/btrfs.c
> +++ b/grub-core/fs/btrfs.c
> @@ -136,6 +136,8 @@ struct grub_btrfs_chunk_item
>  #define GRUB_BTRFS_CHUNK_TYPE_RAID10        0x40
>  #define GRUB_BTRFS_CHUNK_TYPE_RAID5         0x80
>  #define GRUB_BTRFS_CHUNK_TYPE_RAID6         0x100
> +#define GRUB_BTRFS_CHUNK_TYPE_RAID1C3       0x200
> +#define GRUB_BTRFS_CHUNK_TYPE_RAID1C4       0x400
>    grub_uint8_t dummy2[0xc];
>    grub_uint16_t nstripes;
>    grub_uint16_t nsubstripes;
> @@ -964,14 +966,20 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
>  	      csize = (stripen + 1) * stripe_length - off;
>  	      break;
>  	    }
> +	  case GRUB_BTRFS_CHUNK_TYPE_RAID1C4:
> +	    redundancy++;
> +	    /* fall through */
> +	  case GRUB_BTRFS_CHUNK_TYPE_RAID1C3:
> +	    redundancy++;
> +	    /* fall through */
>  	  case GRUB_BTRFS_CHUNK_TYPE_DUPLICATED:
>  	  case GRUB_BTRFS_CHUNK_TYPE_RAID1:
>  	    {
> -	      grub_dprintf ("btrfs", "RAID1\n");
> +	      redundancy++;
> +	      grub_dprintf ("btrfs", "RAID1 (copies: %d)\n", redundancy);
>  	      stripen = 0;
>  	      stripe_offset = off;
>  	      csize = grub_le_to_cpu64 (chunk->size) - off;
> -	      redundancy = 2;
>  	      break;
>  	    }
>  	  case GRUB_BTRFS_CHUNK_TYPE_RAID0:
> --
> 2.23.0

