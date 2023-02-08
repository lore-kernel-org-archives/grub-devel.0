Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pPpVy-0008FW-1u
	for mharc-grub-devel@gnu.org; Wed, 08 Feb 2023 13:49:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pPpVw-0008FK-3i
 for grub-devel@gnu.org; Wed, 08 Feb 2023 13:49:52 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pPpVu-0006oa-Li
 for grub-devel@gnu.org; Wed, 08 Feb 2023 13:49:51 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:33934 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2175733AbjBHStn (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 8 Feb 2023 19:49:43 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 8 Feb 2023 19:49:39 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Mukesh Kumar Chaurasiya <mchauras@linux.vnet.ibm.com>
Cc: grub-devel@gnu.org, mamatha4@linux.vnet.ibm.com,
	avnish.chouhan@ibm.com
Subject: Re: [PATCH] grub-core: modify sector by sysfs as disk sector
Message-ID: <20230208184939.ztcpdwyuhr6v2jdq@tomti.i.net-space.pl>
References: <20230203044043.343097-1-mchauras@linux.vnet.ibm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230203044043.343097-1-mchauras@linux.vnet.ibm.com>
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
X-List-Received-Date: Wed, 08 Feb 2023 18:49:52 -0000

On Fri, Feb 03, 2023 at 10:10:43AM +0530, Mukesh Kumar Chaurasiya wrote:
> The disk sector size provided by sysfs file system considers the
> sector size of 512 irrespective of disk sector size, Thus
> causing the read by grub to an incorrect offset from what was
> originally intended.
>
> Considering the 512 sector size of sysfs data the actual sector
> needs to be modified corresponding to disk sector size.
>
> Signed-off-by: Mukesh Kumar Chaurasiya <mchauras@linux.vnet.ibm.com>
> ---
>  grub-core/osdep/linux/hostdisk.c | 15 ++++++++++++---
>  1 file changed, 12 insertions(+), 3 deletions(-)
>
> diff --git a/grub-core/osdep/linux/hostdisk.c b/grub-core/osdep/linux/hostdisk.c
> index 07058f63a..13e4e2feb 100644
> --- a/grub-core/osdep/linux/hostdisk.c
> +++ b/grub-core/osdep/linux/hostdisk.c
> @@ -197,8 +197,15 @@ have_devfs (void)
>
>  #pragma GCC diagnostic ignored "-Wformat-nonliteral"
>
> +static inline grub_disk_addr_t
> +transform_sector (grub_disk_t disk, grub_disk_addr_t sector)
> +{
> +  return sector >> (disk->log_sector_size - GRUB_DISK_SECTOR_BITS);
> +}

Please take a look at include/grub/disk.h:grub_disk_from_native_sector()
and define grub_disk_to_native_sector() next to it.

> +
>  static int
> -grub_hostdisk_linux_find_partition (char *dev, grub_disk_addr_t sector)
> +grub_hostdisk_linux_find_partition (const grub_disk_t disk, char *dev,
> +                                    grub_disk_addr_t sector)
>  {
>    size_t len = strlen (dev);
>    const char *format;
> @@ -263,7 +270,8 @@ grub_hostdisk_linux_find_partition (char *dev, grub_disk_addr_t sector)
>        if (fstat (fd, &st) < 0
>  	  || !grub_util_device_is_mapped_stat (&st)
>  	  || !grub_util_get_dm_node_linear_info (st.st_rdev, 0, 0, &start))
> -	start = grub_util_find_partition_start_os (real_dev);
> +	start = transform_sector (disk,
> +                                 grub_util_find_partition_start_os (real_dev));

You do not need to wrap lines which are a bit longer than 80 characters.

>        /* We don't care about errors here.  */
>        grub_errno = GRUB_ERR_NONE;
>
> @@ -344,7 +352,8 @@ grub_util_fd_open_device (const grub_disk_t disk, grub_disk_addr_t sector, int f
>  	&& strncmp (dev, "/dev/", 5) == 0)
>        {
>  	if (sector >= part_start)
> -	  is_partition = grub_hostdisk_linux_find_partition (dev, part_start);
> +	  is_partition = grub_hostdisk_linux_find_partition (disk, dev,
> +                                                            part_start);

Ditto.

Daniel

