Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1H6thC-0005Vi-BZ
	for mharc-grub-devel@gnu.org; Tue, 16 Jan 2007 14:10:10 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1H6thB-0005Ur-42
	for grub-devel@gnu.org; Tue, 16 Jan 2007 14:10:09 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1H6thA-0005T6-2E
	for grub-devel@gnu.org; Tue, 16 Jan 2007 14:10:08 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1H6th9-0005T0-TG
	for grub-devel@gnu.org; Tue, 16 Jan 2007 14:10:07 -0500
Received: from [80.91.229.2] (helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.52) id 1H6th9-00054u-2I
	for grub-devel@gnu.org; Tue, 16 Jan 2007 14:10:07 -0500
Received: from root by ciao.gmane.org with local (Exim 4.43)
	id 1H6th4-0005x3-Ln
	for grub-devel@gnu.org; Tue, 16 Jan 2007 20:10:02 +0100
Received: from 212.41.228.52 ([212.41.228.52])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Tue, 16 Jan 2007 20:10:02 +0100
Received: from robe by 212.41.228.52 with local (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Tue, 16 Jan 2007 20:10:02 +0100
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: Michael Renner <robe@amd.co.at>
Date: Tue, 16 Jan 2007 18:23:55 +0000 (UTC)
Message-ID: <loom.20070116T191329-531@post.gmane.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@sea.gmane.org
X-Gmane-NNTP-Posting-Host: main.gmane.org
User-Agent: Loom/3.14 (http://gmane.org/)
X-Loom-IP: 212.41.228.52 (Mozilla/5.0 (Windows; U; Windows NT 5.1; en-US;
	rv:1.8.1.1) Gecko/20061204 Firefox/2.0.0.1)
Sender: news <news@sea.gmane.org>
Subject: Installing grub 1.95 on a GPT-partitioned system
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
X-List-Received-Date: Tue, 16 Jan 2007 19:10:09 -0000

Hi,

GRUB 2 (1.95) refused to get installed on a GPT-partitioned server.

The layout is as follows:

parted:

Disk /dev/sda: 3000GB
Sector size (logical/physical): 512B/512B
Partition Table: gpt

Number  Start   End     Size    File system  Name  Flags
 1      17.4kB  32.0GB  32.0GB  ext3         root
 2      32.0GB  33.0GB  1000MB  linux-swap   swap
 3      33.0GB  3000GB  2967GB               data

/proc/partitions:

major minor  #blocks  name

   8     0 2929686528 sda
   8     1   31249983 sda1
   8     2     976562 sda2
   8     3 2897459948 sda3
   8    16  488386584 sdb
   8    17   15623181 sdb1
   8    18     979965 sdb2


grub-setup fails with:

datadump:~# grub-setup --root-device='(hd0,0)' '(hd0)'
grub-setup: error: unknown device
datadump:~#

and grub-install has misleading errors:

datadump:/boot/grub# grub-install --root-directory=/ --modules=gpt.mod
--modules=ext2.mod '(hd0)'
cannot find a GRUB drive for /dev/sda1.
grub-setup: error: Cannot guess the root device. Specify the option
``--root-device''.
datadump:/boot/grub# grub-install --root-directory=/ --modules=gpt.mod
--modules=ext2.mod --root-device='(hd0,0)' '(hd0)'
Unrecognized option `--root-device=(hd0,0)'
[..]

The rootdevice was /dev/sda1 while I tried this, booting from a second block
device containing only the bootloader and kernel.

Are there any quick (bandaid?) fixes to resolve this problem or should I use a
different "hackaround" in the meanwhile?

best regards,
Michael Renner



