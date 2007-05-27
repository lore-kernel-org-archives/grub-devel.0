Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HsRvp-000341-AF
	for mharc-grub-devel@gnu.org; Sun, 27 May 2007 19:13:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HsRvo-00033k-14
	for grub-devel@gnu.org; Sun, 27 May 2007 19:13:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HsRvm-00033M-5l
	for Grub-devel@gnu.org; Sun, 27 May 2007 19:13:46 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HsRvm-00033F-2H
	for Grub-devel@gnu.org; Sun, 27 May 2007 19:13:46 -0400
Received: from smtp01.maxnet.net.nz ([202.89.32.6])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <daniel@centurion.net.nz>) id 1HsRvl-00060z-Jv
	for Grub-devel@gnu.org; Sun, 27 May 2007 19:13:45 -0400
Received: from [192.168.0.50] (202-78-151-54.cable.telstraclear.net
	[202.78.151.54])
	by smtp01.maxnet.net.nz (Postfix) with ESMTP id 77D08729285
	for <Grub-devel@gnu.org>; Mon, 28 May 2007 11:13:39 +1200 (NZST)
From: "Centurion Computer Technology (2005) Ltd" <daniel@centurion.net.nz>
To: Grub-devel@gnu.org
Content-Type: text/plain
Organization: Centurion Computer Technology (2005) Ltd
Date: Mon, 28 May 2007 10:53:55 +1200
Message-Id: <1180306435.19258.22.camel@localhost.localdomain>
Mime-Version: 1.0
X-Mailer: Evolution 2.10.1 
Content-Transfer-Encoding: 7bit
X-detected-kernel: Linux 2.4-2.6
Cc: 
Subject: Grub2 won't install on partitionable raid 1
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
X-List-Received-Date: Sun, 27 May 2007 23:13:48 -0000

Hi,

Using debian unstable grub2-1.95+20070520 (the current cvs version) on
AMD64

If I run 'grub-install /dev/md_d0'
I get 'grub-setup: error: Can't open /dev/md0: No such file or
directory'

If I run 'grub-install /dev/md/d0'
grub-setup: error: Unknown kind of RAID device `/dev/md/d0'

If I run grub-probe for /dev/md_d0 or /dev/md/d0 I get:
cannot find a device for /dev/md[_/]d0

It looks to me like the detection code doesn't recognize the
partitionable raid devices.

-- 
Daniel Reurich

Centurion Computer Technology (2005) Limited.
Ph: 021 797 722



