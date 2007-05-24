Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Hr2BP-0001lm-Kf
	for mharc-grub-devel@gnu.org; Wed, 23 May 2007 21:32:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Hr2BO-0001lF-1R
	for grub-devel@gnu.org; Wed, 23 May 2007 21:32:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Hr2BK-0001jt-9D
	for grub-devel@gnu.org; Wed, 23 May 2007 21:32:01 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Hr2BK-0001jn-1g
	for grub-devel@gnu.org; Wed, 23 May 2007 21:31:58 -0400
Received: from smtp02.maxnet.net.nz ([202.89.32.10])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <daniel@centurion.net.nz>) id 1Hr2BJ-0001lv-GB
	for grub-devel@gnu.org; Wed, 23 May 2007 21:31:57 -0400
Received: from [192.168.0.50] (202-78-151-54.cable.telstraclear.net
	[202.78.151.54])
	by smtp02.maxnet.net.nz (Postfix) with ESMTP id DB69E68C827
	for <grub-devel@gnu.org>; Thu, 24 May 2007 13:31:49 +1200 (NZST)
From: "Centurion Computer Technology (2005) Ltd" <daniel@centurion.net.nz>
To: grub-devel@gnu.org
Content-Type: text/plain
Organization: Centurion Computer Technology (2005) Ltd
Date: Thu, 24 May 2007 13:31:49 +1200
Message-Id: <1179970309.11918.14.camel@localhost.localdomain>
Mime-Version: 1.0
X-Mailer: Evolution 2.10.1 
Content-Transfer-Encoding: 7bit
X-detected-kernel: Linux 2.4-2.6
Subject: Grub support for partitionable raid arrays.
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
X-List-Received-Date: Thu, 24 May 2007 01:32:02 -0000

Hi,

I am wanting to get support for grub recognising and easily setting up
grub on raid1 disks on linux.

These are the partitionable raid1 disks not raid1 partitions on multiple
disks.

Currently legacy grub requires me to build the initial install and
create the raid1 after grub installation is complete.

It appears that while grub2 supports detection and setup of raid
devices, it doesn't seem to support detection and setup of raided disks.

Also, will grub2 ever support raid5/6 partitions and whole disks??

Regards.
-- 
Daniel Reurich

Centurion Computer Technology (2005) Limited.




