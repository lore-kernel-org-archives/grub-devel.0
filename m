Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1njjDL-00072y-93
	for mharc-grub-devel@gnu.org; Wed, 27 Apr 2022 11:04:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36888)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1njjDJ-000726-FZ; Wed, 27 Apr 2022 11:04:21 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:36044)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1njjDG-0004ox-Lc; Wed, 27 Apr 2022 11:04:21 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43618 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2141354AbiD0PEN (ORCPT <rfc822;bug-hurd@gnu.org> + 1 other);
 Wed, 27 Apr 2022 17:04:13 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 27 Apr 2022 17:04:11 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: samuel.thibault@ens-lyon.org
Cc: grub-devel@gnu.org, bug-hurd@gnu.org
Subject: Re: [PATCHv2] hurd: Support device entries with @/dev/disk: qualifier
Message-ID: <20220427150411.o2tabth2j7ze5y7b@tomti.i.net-space.pl>
References: <20220222232759.f5ed4lgkq5jt5ld6@begin>
 <20220223233413.wkk66pxp5p2q2wrf@begin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220223233413.wkk66pxp5p2q2wrf@begin>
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
X-List-Received-Date: Wed, 27 Apr 2022 15:04:22 -0000

Sorry for late reply but I am busy...

On Thu, Feb 24, 2022 at 12:34:13AM +0100, Samuel Thibault wrote:
> Those are used with non-bootstrap disk drivers, for which libstore has to
> open /dev/disk before calling device_open on it instead of on the device
> master port.  Normally in that case all /dev/ entries also have the @/dev/disk:
> qualifier, so we can just drop it.
>
> Signed-off-by: Samuel Thibault <samuel.thibault@ens-lyon.org>
>
> ---
> Difference with v1: better drop the @/dev/disk: qualifier right from
> grub_util_hurd_get_disk_info so it benefits alls the callees and not
> only grub_util_part_to_disk.
>
> Index: grub2-2.06/grub-core/osdep/hurd/getroot.c
> ===================================================================
> --- grub2-2.06.orig/grub-core/osdep/hurd/getroot.c
> +++ grub2-2.06/grub-core/osdep/hurd/getroot.c
> @@ -112,11 +112,23 @@ grub_util_find_hurd_root_device (const c
>    if (strncmp (name, "device:", sizeof ("device:") - 1) == 0)
>      {
>        char *dev_name = name + sizeof ("device:") - 1;
> -      size_t size = sizeof ("/dev/") - 1 + strlen (dev_name) + 1;
> -      char *next;
> -      ret = malloc (size);
> -      next = stpncpy (ret, "/dev/", size);
> -      stpncpy (next, dev_name, size - (next - ret));
> +
> +      if (dev_name[0] == '@')
> +        {
> +          /* non-bootstrap disk driver, the /dev/ entry is normally set up with
> +             the same @.  */

Please format comments according to this [1].

> +          char *next_name = strchr (dev_name, ':');

Could you put empty line here?

> +          if (next_name)
> +            dev_name = next_name + 1;
> +        }
> +
> +      {
> +        size_t size = sizeof ("/dev/") - 1 + strlen (dev_name) + 1;
> +        char *next;

I would prefer if you leave variable definitions above and put code
without {} here.

> +        ret = malloc (size);

I think this should be xmalloc() call instead of malloc() one. Or you
should check ret != NULL before use.

> +        next = stpncpy (ret, "/dev/", size);
> +        stpncpy (next, dev_name, size - (next - ret));
> +      }
>      }
>    else if (!strncmp (name, "file:", sizeof ("file:") - 1))
>      ret = strdup (name + sizeof ("file:") - 1);
> Index: grub2-2.06/grub-core/osdep/hurd/hostdisk.c
> ===================================================================
> --- grub2-2.06.orig/grub-core/osdep/hurd/hostdisk.c
> +++ grub2-2.06/grub-core/osdep/hurd/hostdisk.c
> @@ -87,6 +87,19 @@ grub_util_hurd_get_disk_info (const char
>  	  *parent = xmalloc (len+1);
>  	  memcpy (*parent, data, len);
>  	  (*parent)[len] = '\0';
> +
> +	  if ((*parent)[0] == '@')
> +	    {
> +	      /* non-bootstrap disk driver, the /dev/ entry is normally set up with
> +		 the same @.  */

Please fix this comment too.

> +	      char *next_path = strchr (*parent, ':');

Please add empty line here.

> +	      if (next_path)
> +		{
> +		  char *n = strdup (next_path + 1);

Ditto.

> +		  free (*parent);
> +		  *parent = n;
> +		}
> +	    }
>  	}
>      }
>    if (offset)

[1] https://www.gnu.org/software/grub/manual/grub-dev/grub-dev.html#Comments

Daniel

