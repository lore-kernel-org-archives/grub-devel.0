Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IhMue-0007Lt-Ku
	for mharc-grub-devel@gnu.org; Mon, 15 Oct 2007 06:11:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IhMuc-0007Lb-PM
	for grub-devel@gnu.org; Mon, 15 Oct 2007 06:11:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IhMuZ-0007LH-Va
	for grub-devel@gnu.org; Mon, 15 Oct 2007 06:11:02 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IhMuZ-0007LA-ST
	for grub-devel@gnu.org; Mon, 15 Oct 2007 06:10:59 -0400
Received: from lmailproxy04.edpnet.net ([212.71.1.197])
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <jpeeters@lashout.net>) id 1IhMuZ-0002jX-94
	for grub-devel@gnu.org; Mon, 15 Oct 2007 06:10:59 -0400
Received: from [10.3.10.78] (213.219.170.92.adsl.static.edpnet.net
	[213.219.170.92])
	by lmailproxy04.edpnet.net (8.13.1/8.13.1) with ESMTP id l9FAAuSw001823
	for <grub-devel@gnu.org>; Mon, 15 Oct 2007 12:10:57 +0200
Resent-Message-Id: <7B6B4C51-37A8-4D25-A92C-48286298F265@lashout.net>
Mime-Version: 1.0 (Apple Message framework v752.3)
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
Resent-Date: Mon, 15 Oct 2007 12:10:55 +0200
Message-Id: <D912F8C2-49BA-4581-8986-108C50066557@lashout.net>
Content-Transfer-Encoding: 7bit
Resent-To: grub-devel@gnu.org
From: Johannes Peeters <jpeeters@lashout.net>
Resent-From: Johannes Peeters <jpeeters@lashout.net>
Date: Sun, 14 Oct 2007 23:22:13 +0200
To: grub-devel@gnu.org
X-Mailer: Apple Mail (2.752.3)
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-3.0
	(lmailproxy04.edpnet.net [212.71.1.197]);
	Mon, 15 Oct 2007 12:10:57 +0200 (CEST)
X-Virus-Scanned: ClamAV version 0.91.2,
	clamav-milter version 0.91.2 on lmailproxy04.edpnet.net
X-Virus-Status: Clean
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Resent-Date: Mon, 15 Oct 2007 06:11:02 -0400
Subject: Setup for LVM on RAID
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
X-List-Received-Date: Mon, 15 Oct 2007 10:11:02 -0000

Hi,

I am currently testing grub 1.95+20070604 (debian testing, but I also  
tried the latest CVS) with the following setup:
/dev/md0: raid1

lvm on this raid:
master: volume group
root: logical volume, mounted on "/"

This setup is working perfect with lilo 22.6, but, as I want to start  
using xen, I need the multiboot options from grub.

I tried the following steps to get my setup working, but when I  
rebooted my system, I got into the grub console and I have to change  
my root device myself to (master-root) as it is set to (md0). Once I  
set this root option, I can manually boot the system (see below).

master:~# grub-install --modules="configfile _linux linux pc ext2  
raid lvm boot ls help" /dev/md0
grub-probe: error: Cannot detect partition map for master-root
Installation finished. No error reported.
This is the contents of the device map /boot/grub/device.map.
Check if this is correct or not. If any of the lines is incorrect,
fix it and re-run the script `grub-install'.

(fd0)   /dev/fd0
(hd0)   /dev/sda
master:~# grub-setup --verbose \(md0\)
grub-setup: info: prefix = /boot/grub
grub-setup: info: changing current directory to /dev/mapper
grub-setup: info: /dev/sda starts from 0
grub-setup: info: getting the size of /boot/grub/boot.img
grub-setup: info: reading /boot/grub/boot.img
grub-setup: info: getting the size of /boot/grub/boot.img
grub-setup: info: getting the size of /boot/grub/core.img
grub-setup: info: reading /boot/grub/core.img
grub-setup: info: getting the size of /boot/grub/core.img
grub-setup: info: the size of hd0 is 83886080
grub-setup: info: setting the root device to `master-root'
grub-setup: info: opening the device `/dev/sda'
grub-setup: info: will embed the core image into after the MBR
grub-setup: info: dos partition is -2, bsd partition is -2, prefix is  
(md0)(master-root)/boot/grub
grub-setup: info: opening the device `/dev/sda'
grub-setup: info: opening the device `/dev/sda'
grub-setup: info: opening the device `/dev/sda'
grub-setup: info: opening the device `/dev/sda'
master:~#


After reboot:
grub> set
prefix=(md0)(master-root)/boot/grub
root=md0
grub>

Manually booting the system:
grub> set root=(master-root)
grub> linux /boot/vmlinuz-2.6.18-5-686 root=/dev/mapper/master-root
grub> initrd /boot/initrd.img-2.6.18-5-686
grub> boot

What can I do to get this working? grub-setup tells me that the root  
device will be master-root, which is correct. But once I reboot it is  
set to md0?

Kind regards,
Johannes Peeters



