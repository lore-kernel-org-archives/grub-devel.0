Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OwBpf-0000rW-CX
	for mharc-grub-devel@gnu.org; Thu, 16 Sep 2010 06:36:47 -0400
Received: from [140.186.70.92] (port=44280 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OwBpc-0000qG-CY
	for grub-devel@gnu.org; Thu, 16 Sep 2010 06:36:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OwBpa-0005Ga-GP
	for grub-devel@gnu.org; Thu, 16 Sep 2010 06:36:44 -0400
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:56428)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OwBpa-0005GA-7x
	for grub-devel@gnu.org; Thu, 16 Sep 2010 06:36:42 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1OwBpY-00009A-7w; Thu, 16 Sep 2010 10:36:40 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) id 1OwBpX-0000WN-00; Thu, 16 Sep 2010 11:36:39 +0100
Date: Thu, 16 Sep 2010 11:36:39 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100916103639.GS21862@riva.ucam.org>
References: <AANLkTimuEVXO54WIN0jcJdaMgteiUA6F-TqGB4IrZqor@mail.gmail.com>
	<4C45A606.8010201@gmail.com>
	<AANLkTilOKTx97NNN5zbFG-1nxQ_-ZqRkDKSQYbJAvBIa@mail.gmail.com>
	<AANLkTikGpT+cAT-=W2qRt6sWL3GzY-xErbN9WW2-JgKc@mail.gmail.com>
	<AANLkTikewoy4VxRzftjc_j8ytDd2GpRs5LjuBt6cJBmi@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <AANLkTikewoy4VxRzftjc_j8ytDd2GpRs5LjuBt6cJBmi@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: phcoder@gmail.com
Subject: Re: [PATCH] Software RAID (fakeraid) support for Linux device mapper
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 16 Sep 2010 10:36:45 -0000

On Thu, Aug 05, 2010 at 10:34:48AM +0200, Raphael Bossek wrote:
> here an update of my patch which apply clean with Colin's Debian
> 1.98+20100804 release.
> Coments are welcome in hope my modification will be applied upstream
> because I've to do this for my confing each time Colin release a new
> version of grub2 for Debian ;-)

I can't work out how this actually fixes anything for you, to be honest.

> diff -r 1de1becf5f1b kern/emu/getroot.c
> --- a/kern/emu/getroot.c	Thu Aug 05 10:27:19 2010 +0200
> +++ b/kern/emu/getroot.c	Thu Aug 05 10:29:04 2010 +0200
> @@ -147,9 +147,6 @@
>        free (ret);
>        ret = NULL;
> 
> -      if (major != 0)
> -	continue; /* not a virtual device */
> -
>        sep = strstr (buf + count, " - ");
>        if (!sep)
>  	continue;
> @@ -164,6 +161,9 @@
>        if (!S_ISBLK (st.st_mode))
>  	continue; /* not a block device */
> 
> +      if (major != 0 && ! device_is_mapped (device))
> +	continue; /* not a virtual device */
> +
>        ret = strdup (device);
>      }
> 

This is in the function find_root_device_from_mountinfo, which is only
supposed to be used for btrfs.  The restriction to virtual devices is
deliberate, because it's hard to find anything else for btrfs.  Allowing
mapped devices as well is a significant change in behaviour, and I would
rather not do this.  Mapped devices should be handled using
find_root_device, not find_root_device_from_mountinfo.  If
find_root_device isn't working, please fix that instead.

>  #ifdef HAVE_DEVICE_MAPPER
>        /* If this is a DM-RAID device.  */
> -      if ((strncmp ("mapper/", p, 7) == 0))
> +      if (device_is_mapped (path))
>  	{
>  	  static struct dm_tree *tree = NULL;
>  	  uint32_t maj, min;

I don't know if I'd call this wrong as such, but the rest of this
sequence of conditionals operates on filenames so it seems rather out of
style.  I'd prefer to stick to the previous version.

Please include ChangeLog entries with your patches in future so that we
have an explanation of what they're trying to fix.  I think this one
should be done differently, though.

(There are a couple of other DM-RAID-related patches floating around
too.)

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

