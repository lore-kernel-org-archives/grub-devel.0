Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KNPKc-0006tB-7b
	for mharc-grub-devel@gnu.org; Mon, 28 Jul 2008 05:47:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KNPKa-0006s2-DM
	for grub-devel@gnu.org; Mon, 28 Jul 2008 05:47:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KNPKY-0006pr-4C
	for grub-devel@gnu.org; Mon, 28 Jul 2008 05:47:51 -0400
Received: from [199.232.76.173] (port=45257 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KNPKX-0006pi-TB
	for grub-devel@gnu.org; Mon, 28 Jul 2008 05:47:49 -0400
Received: from mail.korax.net ([216.201.96.57]:56800)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <rmichael@edgeofthenet.org>) id 1KNP4f-0007GT-1m
	for grub-devel@gnu.org; Mon, 28 Jul 2008 05:31:25 -0400
Received: from nexus.edgeofthenet.org
	(CPE001346f5b825-CM0014045b220e.cpe.net.cable.rogers.com
	[99.233.10.29])
	(using SSLv3 with cipher ADH-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mail.korax.net (Postfix) with ESMTP id D38BC17029D
	for <grub-devel@gnu.org>; Mon, 28 Jul 2008 05:31:22 -0400 (EDT)
Received: from localhost (localhost [127.0.0.1]) (uid 500)
	by nexus.edgeofthenet.org with local; Mon, 28 Jul 2008 05:31:22 -0400
	id 000A5485.488D91EA.00007B16
Date: Mon, 28 Jul 2008 05:31:22 -0400
From: Richard Michael <rmichael-grub@edgeofthenet.org>
To: grub-devel@gnu.org
Message-ID: <20080728093122.GD30681@nexus.edgeofthenet.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
User-Agent: Mutt/1.5.17 (2007-11-01)
X-detected-kernel: by monty-python.gnu.org: FreeBSD 5.3-5.4
Subject: Boot from LVM2 on RAID1 on 2xRAID5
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
X-List-Received-Date: Mon, 28 Jul 2008 09:47:52 -0000

Hello list,

Apologies if this is a "support" question that doesn't belong on the
devel list.  (I've been looking into RAID/LVM improvements in grub2 and
thought this list might be appropriate, however.)

I have a linux system with 8 disks.  I would like to divide them into
groups of 4 and create 2 RAID5 arrays; then run a RAID1 array across the
two RAID5 arrays; and finally LVM2 on top of the RAID1 array.

Can grub2 boot such a nested configuration?  If so, what special steps
must I take to install the bootloader?  (I'll install the system with
grub-legacy using Fedora or another distro, then migrate to grub2.)

For maximum simplicity and elegance, can I avoid a special /boot
partition?  If not, I suppose I would create a RAID1 across a small
partition on all 8 disks for /boot.

Regards,
Richard


