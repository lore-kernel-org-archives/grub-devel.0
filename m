Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KNTxa-00065k-Gp
	for mharc-grub-devel@gnu.org; Mon, 28 Jul 2008 10:44:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KNTxX-00061o-Ut
	for grub-devel@gnu.org; Mon, 28 Jul 2008 10:44:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KNTxU-0005x3-Cg
	for grub-devel@gnu.org; Mon, 28 Jul 2008 10:44:23 -0400
Received: from [199.232.76.173] (port=37183 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KNTxT-0005wX-SI
	for grub-devel@gnu.org; Mon, 28 Jul 2008 10:44:19 -0400
Received: from mail.korax.net ([216.201.96.57]:60870)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <rmichael@edgeofthenet.org>) id 1KNTxT-0004wu-9s
	for grub-devel@gnu.org; Mon, 28 Jul 2008 10:44:19 -0400
Received: from nexus.edgeofthenet.org
	(CPE001346f5b825-CM0014045b220e.cpe.net.cable.rogers.com
	[99.233.10.29])
	(using SSLv3 with cipher ADH-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mail.korax.net (Postfix) with ESMTP id 9333E17013D
	for <grub-devel@gnu.org>; Mon, 28 Jul 2008 10:44:16 -0400 (EDT)
Received: from localhost (localhost [127.0.0.1]) (uid 500)
	by nexus.edgeofthenet.org with local; Mon, 28 Jul 2008 10:44:16 -0400
	id 000A548F.488DDB40.00007E6A
Date: Mon, 28 Jul 2008 10:44:16 -0400
From: Richard Michael <rmichael-grub@edgeofthenet.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080728144416.GH30681@nexus.edgeofthenet.org>
References: <20080728093122.GD30681@nexus.edgeofthenet.org>
	<C1A98A5B-00FD-4E15-B0F6-39B9CC1BBEE5@it-loops.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
In-Reply-To: <C1A98A5B-00FD-4E15-B0F6-39B9CC1BBEE5@it-loops.com>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-detected-kernel: by monty-python.gnu.org: FreeBSD 5.3-5.4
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
X-List-Received-Date: Mon, 28 Jul 2008 14:44:24 -0000

Mike,

> Why not use Raid-10 instead of this more complex setup?

I don't much about RAID10, and it's an mdadm special case.  I felt it
was cleaner to just have two separate arrays (well, three..).  Also, I
need to remove half the array on a regular basis, and rejoin it
afterware for resync.  I'm going to read about RAID10 and see if I can
do that.

>> Can grub2 boot such a nested configuration?  If so, what special
>> steps
>> must I take to install the bootloader?  (I'll install the system with
>> grub-legacy using Fedora or another distro, then migrate to grub2.)
>
> I played around with this myself a little bit. Currently Grub2 only
> understands the RAID superblock version 0.90.
> Since this only supports up to 2TB of RAIDs I actually have to
> partitions
> on every disk. The first one is part of a RAID-1
> with a 0.90 superblock. The other partition is part of a RAID-5 with a
> 1.0
> superblock.
> Nevertheless you really should think about setting up a RAID-10
> instead. (+
> a small /boot RAID-1 partition)

Yes, thanks for the tip.  I didn't know about 0.90 vs. 1.0 superblock
size limitation.  (It would be frustrating to discover when I want to go
past 2TB!)

It is planned for Grub2 to support booting from 1.0 superblocks?

Regards,
Richard



