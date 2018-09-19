Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1g2cXG-0006Ec-Jc
	for mharc-grub-devel@gnu.org; Wed, 19 Sep 2018 09:28:54 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40789)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1g2cXD-0006EO-5R
	for grub-devel@gnu.org; Wed, 19 Sep 2018 09:28:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1g2cWz-00074O-2D
	for grub-devel@gnu.org; Wed, 19 Sep 2018 09:28:51 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:43462)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1g2cWy-00073Y-LL
	for grub-devel@gnu.org; Wed, 19 Sep 2018 09:28:36 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@dibed.net-space.pl)) by router-fw-old.i.net-space.pl
	id S1870381AbeISN2e (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 19 Sep 2018 15:28:34 +0200
Date: Wed, 19 Sep 2018 15:28:34 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Martin Wilck <martin.wilck@suse.com>
Subject: Re: [PATCH V1] hostdisk: Fix linux disk cache workaround on multipath
	disks
Message-ID: <20180919132834.GB7003@router-fw-old.i.net-space.pl>
References: <20180913072034.g7fbfnzify7zvouw@mazu>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180913072034.g7fbfnzify7zvouw@mazu>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 19 Sep 2018 13:28:53 -0000

On Thu, Sep 13, 2018 at 03:20:34PM +0800, Michael Chang wrote:
> In grub-core/osdep/linux/hostdisk.c::grub_util_fd_open_device() there's comment
> about linux disk cache issue as below:
>
>   /* Linux has a bug that the disk cache for a whole disk is not consistent
>      with the one for a partition of the disk.  */
>   {
>     ....
>   }
>
> As the input argument of grub_util_fd_open_device() is using address in unit of
> sector size offset from the "disk", and in a bid to avoid Linux disk cache
> inconsistency problem described by comment above, grub translates the address
> again into the address offset from partition that has encompassed it, then use
> that partition device in place of disk device.
>
> The problem we encountered was that installing grub into multipath disk's
> partition didn't work reliably. It boiled down to the disk cache problem
> described above as strace result shown it was still using the whole disk
> device, not the partition device we would expect.
>
> This patch fixes the problem by adding the missing "/dev/dm-" name scheme
> handling in grub_hostdisk_linux_find_partition(). After applying the patch
> problem gets solved and we would like to have this fixing patch upstreamed as
> it looks good material to be.
>
> v1: Rework commit message.

Thanks! Right now it looks much better for me.

> Signed-off-by: Michael Chang <mchang@suse.com>
> ---
>  grub-core/osdep/linux/hostdisk.c | 6 ++++++
>  1 file changed, 6 insertions(+)
>
> diff --git a/grub-core/osdep/linux/hostdisk.c b/grub-core/osdep/linux/hostdisk.c
> index 06179fca7..ed530bdc4 100644
> --- a/grub-core/osdep/linux/hostdisk.c
> +++ b/grub-core/osdep/linux/hostdisk.c
> @@ -263,6 +263,12 @@ grub_hostdisk_linux_find_partition (char *dev, grub_disk_addr_t sector)
>        p = real_dev + len;
>        format = "-part%d";
>      }
> +  else if (strncmp (real_dev, "/dev/dm-",
> +		    sizeof ("/dev/dm-") - 1) == 0)
> +    {
> +      p = real_dev + len - 1;
> +      format = "%d";
> +    }

What will happen if the device path is /dev/dm-10?

>    else if (real_dev[len - 1] >= '0' && real_dev[len - 1] <= '9')
>      {
>        p = real_dev + len;

...and I am afraid that above line is buggy too...
What about the other cases?

Daniel

