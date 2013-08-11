Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1V8W5h-00051E-8N
	for mharc-grub-devel@gnu.org; Sun, 11 Aug 2013 09:53:53 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37878)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@debian.org>) id 1V8W5a-00050m-Jj
	for grub-devel@gnu.org; Sun, 11 Aug 2013 09:53:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@debian.org>) id 1V8W5U-0007fY-OB
	for grub-devel@gnu.org; Sun, 11 Aug 2013 09:53:46 -0400
Received: from chiark.greenend.org.uk ([212.13.197.229]:50591)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@debian.org>) id 1V8W5U-0007cB-Ii
	for grub-devel@gnu.org; Sun, 11 Aug 2013 09:53:40 -0400
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.72 #1) with esmtps
	(return-path cjwatson@debian.org)
	id 1V8W4z-0002Es-5k; Sun, 11 Aug 2013 14:53:09 +0100
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtps
	(TLS1.2:DHE_RSA_AES_128_CBC_SHA1:128) (Exim 4.80)
	(envelope-from <cjwatson@debian.org>)
	id 1V8W4x-0006A0-MK; Sun, 11 Aug 2013 14:53:07 +0100
Date: Sun, 11 Aug 2013 14:53:06 +0100
From: Colin Watson <cjwatson@debian.org>
To: Jim Hague <jim.hague@acm.org>, 709097@bugs.debian.org
Subject: Re: Bug#709097: grub-pc: Boot failure after updating to 2.00-14 -
	cannot find normal.mod, grub-rescue reports /boot empty
Message-ID: <20130811135306.GL27110@riva.ucam.org>
References: <20130520185519.5798.65190.reportbug@wormtail.bear-cave.org.uk>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20130520185519.5798.65190.reportbug@wormtail.bear-cave.org.uk>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 212.13.197.229
Cc: grub-devel@gnu.org
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 11 Aug 2013 13:53:51 -0000

Control: retitle -1 misdetects FAT-overwritten-with-ext2 as FAT
Control: severity -1 important

On Mon, May 20, 2013 at 07:55:19PM +0100, Jim Hague wrote:
> Package: grub-pc
> Version: 2.00-14
> Severity: critical
> Justification: breaks the whole system
> 
> After update from 1.99-27 on my i386 laptop, it failed to boot, stopping at the
> grub-rescue prompt.
> 
> grub-rescue could see (hd0), (hd0,msdos1) and (hd0,msdos2). (hd0,msdos2) is a
> LVM partition containing the root filesystem. (hd0,msdos1) is the boot
> partition containing an ext2 filesystem. All prefixes were correct, but grub
> reported it could not find /grub/i386-pc/normal.mod. This was apparently
> because Grub could not find any files on the partition.
> 
> grub-rescue>ls (hd0,msdos1)
> 
> grub-rescue>
> 
> I used boot-repair to fsck the boot partition (clean), and to purge and re-
> install grub, configuring as before boot sda, boot partition sda1. On
> rebooting, no change.
> 
> I then tried saving the content of the boot partition, re-creating the boot
> partition filesystem (using mkfs.ext3), copying the files back and re-running
> update-grub and grub-install. The machine booted correctly, so I therefore
> infer something about my /boot ext2 filesystem was causing it to be misread by
> 2.00-14.
> 
> A copy of the offening boot partition (saved with 'dd if=/dev/sda1 of=<file>
> bs=1M') is at http://www.lunch.org.uk/grub2-empty-partition.bz2.

This is a pretty specialised (hence the severity downgrade), but
interesting, corner case.  It appears that the partition in question
used to be a FAT filesystem (specifically, a Dell Utility partition).
It has been overwritten sufficiently that the fstype magic has been
overwritten:

  00000000  eb 54 90 00 65 6c 6c 20  38 2e 30 00 02 08 01 00  |.T..ell 8.0.....|
  00000010  02 00 02 00 00 f8 86 00  3f 00 ff 00 3f 00 00 00  |........?...?...|
  00000020  92 2a 04 00 80 00 29 1c  0a d9 07 44 65 6c 6c 55  |.*....)....DellU|
  00000030  74 69 6c 69 74 79 00 41  54 31 36 20 20 20 10 00  |tility.AT16   ..|

This means that blkid no longer detects it as FAT, but unfortunately
GRUB does ever since this commit:

  revno: 1855.125.850
  committer: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
  branch nick: grub
  timestamp: Tue 2012-01-31 23:26:07 +0100
  message:
          * grub-core/fs/fat.c (grub_fat_mount) [!MODE_EXFAT]: Remove fstype
          check as some mkfs implementations omit it.

Vladimir, could you elaborate on this?  Which mkfs implementations were
involved here?

It seems questionable to me for GRUB to be quite this liberal.  Perhaps
we can restore its previous strictness somehow without breaking the
filesystems that Vladimir ran into?

Thanks,

-- 
Colin Watson                                       [cjwatson@debian.org]

