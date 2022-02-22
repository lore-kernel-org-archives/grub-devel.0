Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nMVRj-0001LB-TM
	for mharc-grub-devel@gnu.org; Tue, 22 Feb 2022 08:43:15 -0500
Received: from eggs.gnu.org ([209.51.188.92]:52414)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nMVRa-0001Iq-IA; Tue, 22 Feb 2022 08:43:07 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:34769)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nMVRX-0001Ta-R1; Tue, 22 Feb 2022 08:43:06 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58354 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2130790AbiBVNm7 (ORCPT <rfc822;bug-hurd@gnu.org> + 1 other);
 Tue, 22 Feb 2022 14:42:59 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 22 Feb 2022 14:42:57 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: samuel.thibault@ens-lyon.org
Cc: grub-devel@gnu.org, bug-hurd@gnu.org
Subject: Re: [PATCH] hurd: Add support for rumpdisk device names
Message-ID: <20220222134257.uf74lp22nvidf37s@tomti.i.net-space.pl>
References: <20220221234845.hj2gzwukdty4wqqi@begin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220221234845.hj2gzwukdty4wqqi@begin>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 22 Feb 2022 13:43:09 -0000

On Tue, Feb 22, 2022 at 12:48:45AM +0100, Samuel Thibault wrote:
> On GNU/Hurd grub2 currently only looks at /dev/hd* and /dev/sd*.  With
> rumpdisk we now also need to look at /dev/wd*
>
> Signed-off-by: Samuel Thibault <samuel.thibault@ens-lyon.org>
>
> Index: grub2-2.06/util/deviceiter.c
> ===================================================================
> --- grub2-2.06.orig/util/deviceiter.c
> +++ grub2-2.06/util/deviceiter.c

Hmmm... This file does not exist in the GRUB upstream. Am I missing something?

> @@ -392,6 +392,14 @@ get_fio_disk_name (char *name, int unit)
>  }
>  #endif
>
> +#ifdef __GNU__
> +static void
> +get_rump_disk_name (char *name, int unit)
> +{
> +  sprintf (name, "/dev/wd%d", unit);
> +}
> +#endif
> +
>  static struct seen_device
>  {
>    struct seen_device *next;
> @@ -1041,6 +1049,21 @@ dmraid_end:
>  # endif /* HAVE_DEVICE_MAPPER */
>  #endif /* __linux__ */
>
> +#ifdef __GNU__
> +  /* The rest is SCSI disks.  */

s/is/are/?

... and are those really SCSI disks if you mention /dev/sd* in the
commit message above?

> +  for (i = 0; i < 96; i++)
> +    {
> +      char name[16];
> +
> +      get_rump_disk_name (name, i);
> +      if (check_device_readable_unique (name))
> +	{
> +	  if (hook (name, 0, hook_data))
> +	    goto out;
> +	}
> +    }
> +#endif /* __GNU__ */

Daniel

