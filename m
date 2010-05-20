Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OF9fD-0002xP-0c
	for mharc-grub-devel@gnu.org; Thu, 20 May 2010 13:36:07 -0400
Received: from [140.186.70.92] (port=35916 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OF9f8-0002vA-7I
	for grub-devel@gnu.org; Thu, 20 May 2010 13:36:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OF9f5-00080U-UF
	for grub-devel@gnu.org; Thu, 20 May 2010 13:36:01 -0400
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:54784)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OF9f5-0007zs-7Y
	for grub-devel@gnu.org; Thu, 20 May 2010 13:35:59 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1OF9f1-0007C2-It; Thu, 20 May 2010 17:35:55 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) id 1OF9f1-0002t5-00; Thu, 20 May 2010 18:35:55 +0100
Date: Thu, 20 May 2010 18:35:54 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20100520173554.GA21862@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: Colin D Bennett <colin@gibibit.com>
Subject: Converting Ubuntu CDs to GRUB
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
X-List-Received-Date: Thu, 20 May 2010 17:36:05 -0000

I would like to convert Ubuntu CDs to boot using GRUB for Ubuntu 10.10.

This is a bit ambitious.  We're currently using ISOLINUX with SuSE's
gfxboot extensions, and extensive theming to offer various custom menus.
A number of the facilities we depend on there aren't yet present in
gfxmenu, and while I can probably get away without all of them I don't
think I'll be able to strip it all the way down to the point of a single
boot menu.

Nevertheless, I think this is worth pursuing for various reasons: we're
probably going to need to use GRUB to support EFI-based machines anyway;
maintaining gfxboot-theme-ubuntu is really no fun at all; and I'd like
to see GRUB get to the point where it can handle these requirements
easily.  Judging from the images on the front page of
http://grub.gibibit.com/, I gather that this was at least considered as
a goal for gfxmenu!

I've written up a brief description of our needs here:

  https://wiki.ubuntu.com/FoundationsTeam/Specs/MaverickCDBoot

I think that the extensions we'd need in gfxmenu amount to:

  * Supplementary menu support, with menus bound to keys
   * Either scrolling menus or grid menus, preferably grid
  * The ability to bind functions to menus to process selections
  * Checkbox widgets

Needless to say I'm willing to take on the bulk of the work here, but
I'm very new to gfxmenu and I would greatly appreciate review from those
who've spent more time thinking about it and hacking on it.  In
particular, I'd appreciate thoughts on how this kind of thing might best
be represented in extensions to the theme format.

Thanks,

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

