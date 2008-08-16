Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KULHE-0001VK-QB
	for mharc-grub-devel@gnu.org; Sat, 16 Aug 2008 08:53:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KULHD-0001VF-H6
	for grub-devel@gnu.org; Sat, 16 Aug 2008 08:53:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KULHC-0001V3-0R
	for grub-devel@gnu.org; Sat, 16 Aug 2008 08:53:03 -0400
Received: from [199.232.76.173] (port=47507 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KULHB-0001V0-UI
	for grub-devel@gnu.org; Sat, 16 Aug 2008 08:53:01 -0400
Received: from aybabtu.com ([69.60.117.155]:47818)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KULHB-0003CN-Cy
	for grub-devel@gnu.org; Sat, 16 Aug 2008 08:53:01 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KUL8m-0008Tj-1t
	for grub-devel@gnu.org; Sat, 16 Aug 2008 14:44:20 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KULFz-0001zw-9O
	for grub-devel@gnu.org; Sat, 16 Aug 2008 14:51:47 +0200
Date: Sat, 16 Aug 2008 14:51:47 +0200
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20080816125147.GH6334@thorin>
References: <20080814191352.GA20823@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20080814191352.GA20823@thorin>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] handle/report errors set by grub_device_iterate()
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 16 Aug 2008 12:53:03 -0000


Committed.  Same for disk/lvm.c as well.

On Thu, Aug 14, 2008 at 09:13:52PM +0200, Robert Millan wrote:
> 
> Hi,
> 
> After Felix's grub_print_error() fix, it is now possible to handle and
> report errors properly in raid.  This patch enables that.
> 
> -- 
> Robert Millan
> 
>   The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
>   how) you may access your data; but nobody's threatening your freedom: we
>   still allow you to remove your data and not access it at all."

> 2008-08-14  Robert Millan  <rmh@aybabtu.com>
> 
> 	* disk/raid.c (grub_raid_init): Handle/report errors set by
> 	grub_device_iterate().
> 
> Index: disk/raid.c
> ===================================================================
> --- disk/raid.c	(revision 1806)
> +++ disk/raid.c	(working copy)
> @@ -580,6 +580,12 @@ static struct grub_disk_dev grub_raid_de
>  GRUB_MOD_INIT(raid)
>  {
>    grub_device_iterate (&grub_raid_scan_device);
> +  if (grub_errno)
> +    {
> +      grub_print_error ();
> +      grub_errno = GRUB_ERR_NONE;
> +    }
> +
>    grub_disk_dev_register (&grub_raid_dev);
>  }
>  

> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


