Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GbLwR-0006DK-4l
	for mharc-grub-devel@gnu.org; Sat, 21 Oct 2006 14:51:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GbLwP-0006AN-Hn
	for grub-devel@gnu.org; Sat, 21 Oct 2006 14:51:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GbLwN-00064v-Iu
	for grub-devel@gnu.org; Sat, 21 Oct 2006 14:51:28 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GbLwN-00064H-BK
	for grub-devel@gnu.org; Sat, 21 Oct 2006 14:51:27 -0400
Received: from [87.230.0.242] (helo=lvps87-230-0-242.dedicated.hosteurope.de)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1GbLwL-0005Zt-Po
	for grub-devel@gnu.org; Sat, 21 Oct 2006 14:51:26 -0400
Received: (qmail 12896 invoked from network); 21 Oct 2006 20:51:23 +0200
Received: from m2826p015.adsl.highway.telekom.at (HELO ?192.168.0.96?)
	(88.117.1.47) by lvps87-230-0-242.dedicated.hosteurope.de with SMTP;
	21 Oct 2006 20:51:23 +0200
Mime-Version: 1.0 (Apple Message framework v752.2)
Content-Transfer-Encoding: 7bit
Message-Id: <31FDD234-0D1F-419A-A22B-1DAF743AA8DC@it-loops.com>
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
To: grub-devel@gnu.org
From: Michael Guntsche <mike@it-loops.com>
Date: Sat, 21 Oct 2006 20:51:22 +0200
X-Mailer: Apple Mail (2.752.2)
Subject: Grub2 does not detect PVs if they are not at the beginning of the
	disk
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
X-List-Received-Date: Sat, 21 Oct 2006 18:51:30 -0000

Hello,

Testing the new LVM support in grub2 I noticed that the new LVM code  
does not detect LVM PVs if they are not at the beginning of the disk.
The problem is in "grub_lvm_scan_device". It just checks the beginnig  
of the disk for the LVM signature. If you have several partitions and  
the PV is note the the first partition, it does not find it.
I spent this day trying to fix this (using grub_partition_iterate) do  
check every partition on a disk for the signature, but did not  
succeed at all. I just never got grub_partition_iterate to call my  
callback.
Maybe someone with more knowledge about grubs internals can take a  
look at it.

Kind regards,
Michael 


