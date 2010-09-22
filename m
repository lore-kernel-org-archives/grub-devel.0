Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OyRy9-0001lx-QW
	for mharc-grub-devel@gnu.org; Wed, 22 Sep 2010 12:14:53 -0400
Received: from [140.186.70.92] (port=41155 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OyRy4-0001kM-Sb
	for grub-devel@gnu.org; Wed, 22 Sep 2010 12:14:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1OyRy3-0005fE-IZ
	for grub-devel@gnu.org; Wed, 22 Sep 2010 12:14:48 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:45806)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1OyRy3-0005em-GH
	for grub-devel@gnu.org; Wed, 22 Sep 2010 12:14:47 -0400
Received: from caffeine.csclub.uwaterloo.ca (localhost [127.0.0.1])
	by caffeine.csclub.uwaterloo.ca (Postfix) with ESMTP id 27356B253
	for <grub-devel@gnu.org>; Wed, 22 Sep 2010 12:14:46 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 1A340B259; Wed, 22 Sep 2010 12:14:46 -0400 (EDT)
Date: Wed, 22 Sep 2010 12:14:46 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100922161446.GU8579@caffeine.csclub.uwaterloo.ca>
References: <4C9A249E.2060100@miray.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4C9A249E.2060100@miray.de>
User-Agent: Mutt/1.5.18 (2008-05-17)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-Virus-Scanned: ClamAV using ClamSMTP
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Workaround for usb boot failure on some mainboards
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
X-List-Received-Date: Wed, 22 Sep 2010 16:14:51 -0000

On Wed, Sep 22, 2010 at 05:45:34PM +0200, Thomas Frauendorfer | Miray Software wrote:
> On some boards, like the AsRock K7S41GX, Grub fails to boot from  
> superfloppy fat32 formated usb sticks.
>
> The reason for the boot failure is that  the bios of the  mentioned  
> board  replaces byte 0x24 of the bpb with the value 0x00 when it's read  
> through the bios function.
> In fat16 this byte contains the Disc unit number, so this causes no real  
> harm there.
> In fat32 this byte is part of the sectors per FAT information, so by  
> modifying this value the bios makes Grub unable to read the fat system.
>
> The attached workaround reads the backup bpb information on fat32  
> filesystems and uses the sectors per fat information stored there.
>
> PS: I'm sorry if this mail is a duplicate, but I sent it before but I  
> wasn't subscribed so it might have been blocked/dropped before

Wouldn't that be a bug in the BIOS?  Don't go writing to a drive you
don't know what contains.  It could be something other tahn fat16 after
all (what if it was a linux kernel with a bootheader on it and not a
filesystem at all?)

Sounds like the BIOS needs fixing badly.  Nothing wrong with making
grub more robust against corrupt filesystems, but it doesn't actually
fix the bug in the BIOS.

-- 
Len Sorensen

