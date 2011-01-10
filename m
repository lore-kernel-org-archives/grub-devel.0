Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PcOz8-0003jG-I4
	for mharc-grub-devel@gnu.org; Mon, 10 Jan 2011 16:09:02 -0500
Received: from [140.186.70.92] (port=52580 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PcOz3-0003gl-PT
	for grub-devel@gnu.org; Mon, 10 Jan 2011 16:08:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jeromepoulin@gmail.com>) id 1PcOz0-0006XE-4K
	for grub-devel@gnu.org; Mon, 10 Jan 2011 16:08:56 -0500
Received: from mail-fx0-f41.google.com ([209.85.161.41]:42485)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jeromepoulin@gmail.com>) id 1PcOyz-0006X0-PB
	for grub-devel@gnu.org; Mon, 10 Jan 2011 16:08:54 -0500
Received: by fxm12 with SMTP id 12so12742177fxm.0
	for <grub-devel@gnu.org>; Mon, 10 Jan 2011 13:08:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:from:date
	:message-id:subject:to:content-type:content-transfer-encoding;
	bh=RncnNIz6cak1y4TDJ3ldrs8haAzuzqsgDto2mRXMGzw=;
	b=SWvw3lDmIKMkDqFgMvswjrkBJwhzgYAW3amO/0SyvQBcetLLFODxpHP0ohmaQvRXtB
	P4H8XE4MAfwgyrXIKmhGoqdx2ppIlV4Md3fUnppcC/OywkNRyyILXq3zn/3+p9EEv65G
	vsEgGM/kJMVLGdfE/3vUndn5SnJ3VKlvTdmJg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type
	:content-transfer-encoding;
	b=IYM3tvSQ5ibJET8zS54INPAdVm7zRSsgeY+JzwbJDrnKB6ZjyvTiDPv+pxf96fORqa
	roabJCatlqIpJwKZrnZWYOHmJRjMjYE2af9dWPY+gOEts2hz2AeJJA87+p9U9zlze+px
	sBQv/L2A+5E8G6HrPcI1wGSzSGnWy4w340eCU=
Received: by 10.223.78.205 with SMTP id m13mr3035049fak.79.1294693731194; Mon,
	10 Jan 2011 13:08:51 -0800 (PST)
MIME-Version: 1.0
Received: by 10.223.96.11 with HTTP; Mon, 10 Jan 2011 13:08:35 -0800 (PST)
From: =?ISO-8859-1?Q?J=E9r=F4me_Poulin?= <jeromepoulin@gmail.com>
Date: Mon, 10 Jan 2011 16:08:35 -0500
Message-ID: <AANLkTimhr-06dvwhiOTZOS7zbCbnePRVXWZ9dXBmD3b9@mail.gmail.com>
To: grub-devel@gnu.org, linux-raid <linux-raid@vger.kernel.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: 
Subject: GRUB2 MD RAID detection order
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 10 Jan 2011 21:08:59 -0000

Hello,

After having problem with detecting RAID arrays on my computer and
discussions on IRC, I came across a problem in RAID detection in GRUB2
in certain condition. Details of my current setup at the bottom of
this message.
In my setup my 4 disks are partionned using GPT, 320GB each with a
protective 0xEE GPT partition.
Partition 1 on each disk is 0xEF02 for GRUB offsetted at sector 2048.
Partition 2 are 0xFD00 RAID1 with 4 members for /boot
Partition 3 are 0xFD00 RAID5 with 4 members formatted as LVM and takes
the rest of the disk, which means it includes the last available
non-GPT sector.
Both RAIDs have metadata format 0.9.

When GRUB detects RAID1, I get (md0) which is OK, but when it detects
the RAID5, it detects the RAID as starting from sector 0 of the disk
as it checks the disk instead of the GPT partition but still cuts the
length as in the superblock, so I get (md1,gpt[1,2,3]) and (md1,gpt3)
does not show correctly else LVM would detect it anyway (I guess).

So options presented to us to fix are:
1. Check for RAID in partitions first, then in whole disk.
2. Verify minor number in superblock to see if they are divisible per
16 which would mean it is whole disk, however I guess this is
SCSI/SATA-centric.
3. What I currently implemented because I didn't know GRUB2 better,
compare size in superblock vs size of the currently probed device plus
a margin to see if content fits with superblock.

I know I could have fixed this by reducing my last GPT partition a
bit, but I guess other people will fall in this problem sometime when
bigger disk start using GPT, anyway, maybe metadata 0.9 will start
disappearing afterward.

Notice how sda and sda3 are the same.

md0 : active raid1 sdc2[0] sdd2[3] sda2[2] sdb2[1]
=A0 =A0 =A0524224 blocks [4/4] [UUUU]
=A0 =A0 =A0bitmap: 0/64 pages [0KB], 4KB chunk

md1 : active raid5 sdd3[0] sda3[3] sdc3[2] sdb3[1]
=A0 =A0 =A0936115200 blocks level 5, 64k chunk, algorithm 2 [4/4] [UUUU]
=A0 =A0 =A0bitmap: 4/149 pages [16KB], 1024KB chunk



mdadm -E /dev/sda
/dev/sda:
=A0 =A0 =A0 =A0 =A0Magic : a92b4efc
=A0 =A0 =A0 =A0Version : 0.90.00
=A0 =A0 =A0 =A0 =A0 UUID : cdf20521:cfed4cc3:130ede86:cb56fef4
=A0Creation Time : Sun May 17 16:53:26 2009
=A0 =A0 Raid Level : raid5
=A0Used Dev Size : 312038400 (297.58 GiB 319.53 GB)
=A0 =A0 Array Size : 936115200 (892.75 GiB 958.58 GB)
=A0 Raid Devices : 4
=A0Total Devices : 4
Preferred Minor : 1

=A0 =A0Update Time : Mon Jan 10 15:37:30 2011
=A0 =A0 =A0 =A0 =A0State : clean
Internal Bitmap : present
Active Devices : 4
Working Devices : 4
Failed Devices : 0
=A0Spare Devices : 0
=A0 =A0 =A0 Checksum : cfb6f02f - correct
=A0 =A0 =A0 =A0 Events : 3676708

=A0 =A0 =A0 =A0 Layout : left-symmetric
=A0 =A0 Chunk Size : 64K

=A0 =A0 =A0Number =A0 Major =A0 Minor =A0 RaidDevice State
this =A0 =A0 3 =A0 =A0 =A0 8 =A0 =A0 =A0 =A03 =A0 =A0 =A0 =A03 =A0 =A0 =A0a=
ctive sync =A0 /dev/sda3

=A0 0 =A0 =A0 0 =A0 =A0 =A0 8 =A0 =A0 =A0 51 =A0 =A0 =A0 =A00 =A0 =A0 =A0ac=
tive sync =A0 /dev/sdd3
=A0 1 =A0 =A0 1 =A0 =A0 =A0 8 =A0 =A0 =A0 19 =A0 =A0 =A0 =A01 =A0 =A0 =A0ac=
tive sync =A0 /dev/sdb3
=A0 2 =A0 =A0 2 =A0 =A0 =A0 8 =A0 =A0 =A0 35 =A0 =A0 =A0 =A02 =A0 =A0 =A0ac=
tive sync =A0 /dev/sdc3
=A0 3 =A0 =A0 3 =A0 =A0 =A0 8 =A0 =A0 =A0 =A03 =A0 =A0 =A0 =A03 =A0 =A0 =A0=
active sync =A0 /dev/sda3
p4 ~ # mdadm -E /dev/sda3
/dev/sda3:
=A0 =A0 =A0 =A0 =A0Magic : a92b4efc
=A0 =A0 =A0 =A0Version : 0.90.00
=A0 =A0 =A0 =A0 =A0 UUID : cdf20521:cfed4cc3:130ede86:cb56fef4
=A0Creation Time : Sun May 17 16:53:26 2009
=A0 =A0 Raid Level : raid5
=A0Used Dev Size : 312038400 (297.58 GiB 319.53 GB)
=A0 =A0 Array Size : 936115200 (892.75 GiB 958.58 GB)
=A0 Raid Devices : 4
=A0Total Devices : 4
Preferred Minor : 1

=A0 =A0Update Time : Mon Jan 10 15:37:30 2011
=A0 =A0 =A0 =A0 =A0State : clean
Internal Bitmap : present
Active Devices : 4
Working Devices : 4
Failed Devices : 0
=A0Spare Devices : 0
=A0 =A0 =A0 Checksum : cfb6f02f - correct
=A0 =A0 =A0 =A0 Events : 3676708

=A0 =A0 =A0 =A0 Layout : left-symmetric
=A0 =A0 Chunk Size : 64K

=A0 =A0 =A0Number =A0 Major =A0 Minor =A0 RaidDevice State
this =A0 =A0 3 =A0 =A0 =A0 8 =A0 =A0 =A0 =A03 =A0 =A0 =A0 =A03 =A0 =A0 =A0a=
ctive sync =A0 /dev/sda3

=A0 0 =A0 =A0 0 =A0 =A0 =A0 8 =A0 =A0 =A0 51 =A0 =A0 =A0 =A00 =A0 =A0 =A0ac=
tive sync =A0 /dev/sdd3
=A0 1 =A0 =A0 1 =A0 =A0 =A0 8 =A0 =A0 =A0 19 =A0 =A0 =A0 =A01 =A0 =A0 =A0ac=
tive sync =A0 /dev/sdb3
=A0 2 =A0 =A0 2 =A0 =A0 =A0 8 =A0 =A0 =A0 35 =A0 =A0 =A0 =A02 =A0 =A0 =A0ac=
tive sync =A0 /dev/sdc3
=A0 3 =A0 =A0 3 =A0 =A0 =A0 8 =A0 =A0 =A0 =A03 =A0 =A0 =A0 =A03 =A0 =A0 =A0=
active sync =A0 /dev/sda3




p4 ~ # gdisk -l /dev/sda
GPT fdisk (gdisk) version 0.6.9

Partition table scan:
  MBR: protective
  BSD: not present
  APM: not present
  GPT: present

Found valid GPT with protective MBR; using GPT.
Disk /dev/sda: 625142448 sectors, 298.1 GiB
Logical sector size: 512 bytes
Disk identifier (GUID): 24746079-21E4-4960-B9B5-479955CC7462
Partition table holds up to 128 entries
First usable sector is 34, last usable sector is 625142414
Partitions will be aligned on 2048-sector boundaries
Total free space is 2014 sectors (1007.0 KiB)

Number  Start (sector)    End (sector)  Size       Code  Name
   1            2048            4095   1024.0 KiB  EF02  GRUB2
   2            4096         1052671   512.0 MiB   FD00  RAID1 Boot
   3         1052672       625142414   297.6 GiB   FD00  RAID5 LVM



p4 ~ # fdisk -luc /dev/sda
Disk /dev/sda: 320.1 GB, 320072933376 bytes
256 heads, 63 sectors/track, 38761 cylinders, total 625142448 sectors
Units =3D sectors of 1 * 512 =3D 512 bytes
Sector size (logical/physical): 512 bytes / 512 bytes
I/O size (minimum/optimal): 512 bytes / 512 bytes
Disk identifier: 0x00000000

   Device Boot      Start         End      Blocks   Id  System
/dev/sda1               1   625142447   312571223+  ee  GPT

