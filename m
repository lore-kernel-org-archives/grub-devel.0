Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kkTEu-0000Jy-9P
	for mharc-grub-devel@gnu.org; Wed, 02 Dec 2020 09:36:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:36284)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kkTEs-0000Gg-ME
 for grub-devel@gnu.org; Wed, 02 Dec 2020 09:36:14 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:34658)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kkTEq-0004zb-TW
 for grub-devel@gnu.org; Wed, 02 Dec 2020 09:36:14 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39254 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S151513AbgLBOgI (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 2 Dec 2020 15:36:08 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 2 Dec 2020 15:36:06 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] loopback: Do not automaticaly replace existing loopback
 dev, error instead
Message-ID: <20201202143606.iqbzfxk3ug6bvf23@tomti.i.net-space.pl>
References: <20201127083624.3482953-1-development@efficientek.com>
 <20201127083624.3482953-2-development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20201127083624.3482953-2-development@efficientek.com>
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
X-List-Received-Date: Wed, 02 Dec 2020 14:36:15 -0000

On Fri, Nov 27, 2020 at 02:36:24AM -0600, Glenn Washburn wrote:
> If there is a loopback device with the same name as the one to be created,
> instead of closing the old one and replacing it with the new one, return an
> error instead. If the loopback device was created, its probably being used
> by something and just replacing it may cause grub to loop forever. This
> fixes obvious problems like `loopback d (d)/somefile'. Its not too onerous
> to force the user to delete the loopback first with the `-d' switch.
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>
> ---
>  grub-core/disk/loopback.c | 15 +++++----------
>  1 file changed, 5 insertions(+), 10 deletions(-)
>
> diff --git a/grub-core/disk/loopback.c b/grub-core/disk/loopback.c
> index 0f58d8622..d77584855 100644
> --- a/grub-core/disk/loopback.c
> +++ b/grub-core/disk/loopback.c
> @@ -98,18 +98,13 @@ grub_cmd_loopback (grub_extcmd_context_t ctxt, int argc, char **args)
>    if (! file)
>      return grub_errno;
>
> -  /* First try to replace the old device.  */
> +  /* Check that a device with requested name does not already exist.  */
>    for (newdev = loopback_list; newdev; newdev = newdev->next)
>      if (grub_strcmp (newdev->devname, args[0]) == 0)

Could you move this check before grub_file_open() call? Then you do not
need to open and close file for nothing.

> -      break;
> -
> -  if (newdev)
> -    {
> -      grub_file_close (newdev->file);
> -      newdev->file = file;
> -
> -      return 0;
> -    }
> +      {
> +	ret = grub_error(GRUB_ERR_BAD_ARGUMENT, "device name already exists");
> +	goto fail;
> +      }
>
>    /* Unable to replace it, make a new entry.  */
>    newdev = grub_malloc (sizeof (struct grub_loopback));

Daniel

