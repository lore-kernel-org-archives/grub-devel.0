Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KNSm4-0007nR-8W
	for mharc-grub-devel@gnu.org; Mon, 28 Jul 2008 09:28:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KNSm1-0007mE-PL
	for grub-devel@gnu.org; Mon, 28 Jul 2008 09:28:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KNSm0-0007lU-3k
	for grub-devel@gnu.org; Mon, 28 Jul 2008 09:28:25 -0400
Received: from [199.232.76.173] (port=38756 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KNSlz-0007lO-RG
	for grub-devel@gnu.org; Mon, 28 Jul 2008 09:28:23 -0400
Received: from lvps87-230-0-242.dedicated.hosteurope.de ([87.230.0.242]:35431)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <mike@it-loops.com>) id 1KNSlz-00022V-87
	for grub-devel@gnu.org; Mon, 28 Jul 2008 09:28:23 -0400
Received: (qmail 3634 invoked from network); 28 Jul 2008 15:28:19 +0200
Received: from 91-115-210-77.adsl.highway.telekom.at (HELO
	trillian.comsick.at) (91.115.210.77)
	by lvps87-230-0-242.dedicated.hosteurope.de with SMTP;
	28 Jul 2008 15:28:19 +0200
Message-Id: <C1A98A5B-00FD-4E15-B0F6-39B9CC1BBEE5@it-loops.com>
From: Guntsche Michael <mike@it-loops.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080728093122.GD30681@nexus.edgeofthenet.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed; delsp=yes
Content-Transfer-Encoding: 7bit
Mime-Version: 1.0 (Apple Message framework v928.1)
Date: Mon, 28 Jul 2008 15:28:18 +0200
References: <20080728093122.GD30681@nexus.edgeofthenet.org>
X-Mailer: Apple Mail (2.928.1)
X-detected-kernel: by monty-python.gnu.org: Linux 2.4-2.6
Subject: Re: Boot from LVM2 on RAID1 on 2xRAID5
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
X-List-Received-Date: Mon, 28 Jul 2008 13:28:26 -0000


On Jul 28, 2008, at 11:31, Richard Michael wrote:

> Hello list,
>
> Apologies if this is a "support" question that doesn't belong on the
> devel list.  (I've been looking into RAID/LVM improvements in grub2  
> and
> thought this list might be appropriate, however.)
>
> I have a linux system with 8 disks.  I would like to divide them into
> groups of 4 and create 2 RAID5 arrays; then run a RAID1 array across  
> the
> two RAID5 arrays; and finally LVM2 on top of the RAID1 array.
>
Why not use Raid-10 instead of this more complex setup?


> Can grub2 boot such a nested configuration?  If so, what special steps
> must I take to install the bootloader?  (I'll install the system with
> grub-legacy using Fedora or another distro, then migrate to grub2.)

I played around with this myself a little bit. Currently Grub2 only  
understands the RAID superblock version 0.90.
Since this only supports up to 2TB of RAIDs I actually have to  
partitions on every disk. The first one is part of a RAID-1
with a 0.90 superblock. The other partition is part of a RAID-5 with a  
1.0 superblock.
Nevertheless you really should think about setting up a RAID-10  
instead. (+ a small /boot RAID-1 partition)


Kind regards,
Mike




