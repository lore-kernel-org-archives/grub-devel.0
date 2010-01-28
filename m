Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NaSox-0004yV-Oe
	for mharc-grub-devel@gnu.org; Thu, 28 Jan 2010 06:45:59 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NaSov-0004xu-P6
	for grub-devel@gnu.org; Thu, 28 Jan 2010 06:45:57 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NaSop-0004uo-O2
	for grub-devel@gnu.org; Thu, 28 Jan 2010 06:45:57 -0500
Received: from [199.232.76.173] (port=36571 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NaSop-0004uh-HO
	for grub-devel@gnu.org; Thu, 28 Jan 2010 06:45:51 -0500
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:39289)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1NaSoo-0006ap-5i
	for grub-devel@gnu.org; Thu, 28 Jan 2010 06:45:50 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1NaSom-0007Us-4r
	for grub-devel@gnu.org; Thu, 28 Jan 2010 11:45:48 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1NaSol-0004Af-00; Thu, 28 Jan 2010 11:45:47 +0000
Date: Thu, 28 Jan 2010 11:45:47 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100128114547.GI4409@riva.ucam.org>
References: <loom.20100128T041511-405@post.gmane.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <loom.20100128T041511-405@post.gmane.org>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Is it possible to have grub2's boot.img as my MBR, but have it
	look in a separate partition for core.img?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 28 Jan 2010 11:45:58 -0000

On Thu, Jan 28, 2010 at 03:37:44AM +0000, Wesley Smith wrote:
> I am sorry to bother you, but reading the docs has not helped, and Googling has
> turned up only other people suffering from the same problem, but not the
> solution to it.
> 
> I have a multiboot system that I would like to use Grub to manage. The version
> of Grub shipping with my Linux distro is Grub2, and it installs its equivalent
> of core.img into the remaining sectors on the first track after the MBR but
> before the first partition. Unfortunately, those sectors are needed by another
> program.
> 
> I have a separate primary /boot partition, with the rest of my Linux distro
> stored in an LVM. If I could only keep boot.img as my MBR but have it look in
> the /boot partition for core.img rather than having it read an embedded one from
> the sectors immediately following the MBR, everything would work fine. Is this
> possible with Grub2?

Yes, you can do this by using 'grub-install /dev/sda1' (or whatever the
device name for your /boot partition is).

Note that this setup typically requires the use of blocklists, which are
inherently unreliable.  For example, you may find that you need to
re-run grub-install after certain filesystem operations; see the "And
blocklists?" section of http://grub.enbug.org/BIOS_Boot_Partition for a
description of the problem.  This problem was present in GRUB Legacy as
well, although it did not warn about it.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


