Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NgLCn-0000tw-Rb
	for mharc-grub-devel@gnu.org; Sat, 13 Feb 2010 11:50:53 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NgLCl-0000tb-PX
	for grub-devel@gnu.org; Sat, 13 Feb 2010 11:50:51 -0500
Received: from [140.186.70.92] (port=51768 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NgLCk-0000tT-OH
	for grub-devel@gnu.org; Sat, 13 Feb 2010 11:50:51 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <sfrase6@comcast.net>) id 1NgLCf-0001A1-G3
	for grub-devel@gnu.org; Sat, 13 Feb 2010 11:50:49 -0500
Received: from qmta02.westchester.pa.mail.comcast.net ([76.96.62.24]:47799)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <sfrase6@comcast.net>) id 1NgLCf-00019v-Db
	for grub-devel@gnu.org; Sat, 13 Feb 2010 11:50:45 -0500
Received: from omta24.westchester.pa.mail.comcast.net ([76.96.62.76])
	by qmta02.westchester.pa.mail.comcast.net with comcast
	id hShk1d0031ei1Bg52UqlCY; Sat, 13 Feb 2010 16:50:45 +0000
Received: from [192.168.1.8] ([69.248.248.90])
	by omta24.westchester.pa.mail.comcast.net with comcast
	id hUnD1d0031xm2lR3kUnDHg; Sat, 13 Feb 2010 16:47:14 +0000
From: "Scott C. Frase" <sfrase6@comcast.net>
To: grub-devel@gnu.org
Content-Type: text/plain; charset="UTF-8"
Date: Sat, 13 Feb 2010 11:45:56 -0500
Message-ID: <1266079556.2506.16.camel@ogre>
Mime-Version: 1.0
X-Mailer: Evolution 2.28.2 (2.28.2-1.fc12) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
Subject: long wait to boot kernel with GPT and 4.5TB array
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
X-List-Received-Date: Sat, 13 Feb 2010 16:50:52 -0000

Hi,
I'm new to this list with a bit of a problem.  I recently installed
Fedora 12, x86-64 on my Dell SC1430. I am using a 3ware 9650SE RAID card
with 4-1.5TB drives attached. The RAID array is partitioned using GPT:
GNU Parted 1.9.0
Using /dev/sda
Welcome to GNU Parted! Type 'help' to view a list of commands.
(parted) p 
Model: AMCC 9650SE-4LP DISK (scsi)
Disk /dev/sda: 4500GB
Sector size (logical/physical): 512B/512B
Partition Table: gpt

Number Start End Size File system Name Flags
1 17.9kB 210MB 210MB ext4 boot
2 210MB 4500GB 4500GB lvm

F12 64-bit installs fine. However, when the box boots, the initial grub
screen loads, goes black and then the system hangs for almost three
minutes until the kernel starts loading. 

Here is my fairly basic grub.conf (comments removed):
default=0
timeout=2
#splashimage=(hd0,0)/grub/splash.xpm.gz
#hiddenmenu
title Fedora (2.6.31.12-174.2.3.fc12.x86_64)
	root (hd0,0)
	kernel /vmlinuz-2.6.31.12-174.2.3.fc12.x86_64 ro root=/dev/mapper/vg_ogre-lv_root  init=/sbin/bootchartd
	initrd /initramfs-2.6.31.12-174.2.3.fc12.x86_64.img

Once the kernel loads, the system only takes about 30 seconds to load, as shown in this bootchart graph:
http://4.bp.blogspot.com/_bcLw_LVf5nA/S3C8jNnxDmI/AAAAAAAAA6w/tKoyu1ML9i0/bootchart.jpg

My version of grub installed is .97:
[sodo@ogre ~]$ grub --version
grub (GNU GRUB 0.97)

The interesting thing is that the stage 2 loader says I'm running grub
version .94 in the device file for the array:
[sodo@ogre ~]$ file -s /dev/sda
sudo file -s /dev/sda
/dev/sda: x86 boot sector; GRand Unified Bootloader, stage1 version 0x3, boot drive 0x80, 1st sector stage2 0x5f25, GRUB version 0.94; partition 1: ID=0xee, starthead 0, startsector 1, 4294967295 sectors, code offset 0x48

I'm a bit of a newbie with the grub bootloader.  Does anyone have any idea why my boot times might be so long or how I might reduce the time to boot the kernel?

thanks,
scott



