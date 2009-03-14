Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lic7n-0004aE-Md
	for mharc-grub-devel@gnu.org; Sat, 14 Mar 2009 18:14:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lic7m-0004ZQ-9y
	for grub-devel@gnu.org; Sat, 14 Mar 2009 18:14:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lic7l-0004YW-NE
	for grub-devel@gnu.org; Sat, 14 Mar 2009 18:14:33 -0400
Received: from [199.232.76.173] (port=44277 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lic7l-0004YM-Ff
	for grub-devel@gnu.org; Sat, 14 Mar 2009 18:14:33 -0400
Received: from [74.93.104.97] (port=33942 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1Lic7l-0000k6-2z
	for grub-devel@gnu.org; Sat, 14 Mar 2009 18:14:33 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 29111C8D974
	for <grub-devel@gnu.org>; Sat, 14 Mar 2009 15:14:17 -0700 (PDT)
Date: Sat, 14 Mar 2009 15:14:17 -0700 (PDT)
Message-Id: <20090314.151417.194555320.davem@davemloft.net>
To: grub-devel@gnu.org
From: David Miller <davem@davemloft.net>
X-Mailer: Mew version 6.1 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: GRUB device names wrt. ieee1275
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
X-List-Received-Date: Sat, 14 Mar 2009 22:14:34 -0000


One issue I need to resolve before I can send finalized
patches out for sparc is about device naming.

Currently the PowerPC ieee1275 support allows using both device
aliases and full openfirmware device path names with the usual GRUB
partition specification concatenated at the end.  For the most part
this is fine.

This works for a large group of cases, but in general it will not
work.

The problem is two fold:

1) "," characters can appear anywhere in an openfirmware path
   name.  For example my workstations disk is:

	/pci@1e,600000/pci@0/pci@9/pci@0/scsi@1/disk@0

   There are no quick workarounds for this.  For example, even if we
   can change the partition fetching code in GRUB to use "strrchr()"
   instead of "strchr()" in kern/disk.c:grub_disk_open() it will
   still think the above path has partition ",600000" or something
   silly like that.

2) Disks can have multiple comma seperated components especially
   on SCSI in OF path names.  For example a disk on target 2,
   lun 3, would have final path component "disk@2,3"

   And currently that ",3" would look like a parition specification
   to GRUB.

Therefore, I would suggest that we adopt the openfirmware partition
specification of ":" on GRUB for ieee1275 platforms.

Then we just have a machine specific path seperator, defined in
some <grub/machine/foo.h> header file and the kernel/disk.c code
and elsewhere use the macro instead of ","

Any objections?


