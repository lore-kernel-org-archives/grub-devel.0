Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GHcBe-0004zN-7q
	for mharc-grub-devel@gnu.org; Mon, 28 Aug 2006 04:09:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GHcBd-0004z4-8s
	for grub-devel@gnu.org; Mon, 28 Aug 2006 04:09:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GHcBb-0004ys-QV
	for grub-devel@gnu.org; Mon, 28 Aug 2006 04:09:36 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GHcBb-0004yl-Li
	for grub-devel@gnu.org; Mon, 28 Aug 2006 04:09:35 -0400
Received: from [130.233.228.92] (helo=smtp-2.hut.fi)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1GHcKV-000800-Oz
	for grub-devel@gnu.org; Mon, 28 Aug 2006 04:18:48 -0400
Received: from localhost (putosiko.hut.fi [130.233.228.114])
	by smtp-2.hut.fi (8.13.6/8.12.10) with ESMTP id k7S882Oa027377
	for <grub-devel@gnu.org>; Mon, 28 Aug 2006 11:08:02 +0300
Received: from smtp-2.hut.fi ([130.233.228.92])
	by localhost (putosiko.hut.fi [130.233.228.114]) (amavisd-new,
	port 10024) with LMTP id 14340-15-2 for <grub-devel@gnu.org>;
	Mon, 28 Aug 2006 11:08:01 +0300 (EEST)
Received: from kurp.hut.fi (kurp.hut.fi [130.233.157.234])
	by smtp-2.hut.fi (8.13.6/8.12.10) with ESMTP id k7S853c6026972
	for <grub-devel@gnu.org>; Mon, 28 Aug 2006 11:05:03 +0300
Received: from kurp.hut.fi (jwagner@localhost [127.0.0.1])
	by kurp.hut.fi (8.13.4/8.13.4/Debian-3sarge2) with ESMTP id
	k7S853FX030015
	for <grub-devel@gnu.org>; Mon, 28 Aug 2006 11:05:03 +0300
Received: from localhost (jwagner@localhost)
	by kurp.hut.fi (8.13.4/8.13.4/Submit) with ESMTP id k7S853Q8030012
	for <grub-devel@gnu.org>; Mon, 28 Aug 2006 11:05:03 +0300
Date: Mon, 28 Aug 2006 11:05:03 +0300 (EEST)
From: Jan Wagner <jwagner@kurp.hut.fi>
To: grub-devel@gnu.org
Message-ID: <Pine.LNX.4.58.0608281011380.23536@kurp.hut.fi>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII
X-TKK-Virus-Scanned: by amavisd-new-2.1.2-hutcc at putosiko.hut.fi
Subject: NF4 and GRUB 0.97 not working - err 16, 18, 25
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
X-List-Received-Date: Mon, 28 Aug 2006 08:09:37 -0000

Hi,

got an odd problem, GRUB 0.95 and 0.97 mysteriously refuse to boot beyond
stage 1.5 on an nForce4 chipsetted mobo (Asus A8N-SLI Deluxe).

I've tried several parallel ATA disks (40GB, 120GB, 250GB), and also
using a /boot partition at the start of the disk instead of just a single
/ plus swap, but to no avail.

When I move the exactly same test disks created on the A8N-SLI PC to
different PCs (tried 2), they boot just perfect on those, with GRUB menu
and all.

Even when installing Fedora Core 5 or Debian 3.1 on the A8N-SLI PC, the
entire setup process completes fine, but upon reboot grub gives
alternatively errors 16, 18 or 25.

Wiping the beginning of the disk with dd if=/dev/zero for a few blocks,
then reinstalling e.g. FC5, the problem still persists.

So on the A8N-SLI Deluxe apparently no matter what, GRUB gets stuck on
stage 1.5, no menu.

Any ideas?

I already did update-grub, grub-install /dev/hda --recheck, after
booting with a recovery CD and chrooting to /dev/hda. Grub appears to
install itself just fine, but booting still gives those errors.

Any thoughts on what to try next?

Some grub info (though I'm not sure if this is GRUB config issue since the
same disk will boot to grub menu properly on a different PC...):

------
/boot/grub$ cat device.map
(fd0)   /dev/fd0
(hd0)   /dev/hda
(hd1)   /dev/sda
(hd2)   /dev/sdb
(hd3)   /dev/sdc
(hd4)   /dev/sdd
------
/boot/grub$ cat menu.lst
(snipped the comments)
default         0
timeout         15
color cyan/blue white/blue
# kopt=root=/dev/hda1 ro bigphysarea=16000 ide=nodma
# groot=(hd0,0)
# alternative=false
# lockalternative=false
# altoptions=
# howmany=all
# memtest86=true

title           Debian GNU/Linux, kernel 2.6.17.4gofrito1
root            (hd0,0)
kernel          /boot/vmlinuz-2.6.17.4gofrito1 root=/dev/hda1 ro
bigphysarea=16000 ide=nodma
initrd          /boot/initrd.img-2.6.17.4gofrito1
savedefault
boot

title           Debian GNU/Linux, kernel memtest86
root            (hd0,0)
kernel          /boot/memtest86.bin
boot
-----
/boot/grub$ sudo fdisk -l /dev/hda

Disk /dev/hda: 40.9 GB, 40982151168 bytes
255 heads, 63 sectors/track, 4982 cylinders
Units = cylinders of 16065 * 512 = 8225280 bytes

   Device Boot      Start         End      Blocks   Id  System
/dev/hda1   *           1        1824    14651248+  83  Linux
/dev/hda2            1825        2189     2931862+  82  Linux swap /
Solaris
/dev/hda3            2190        4982    22434772+  83  Linux
-----

thanks,
 - Jan


