Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Oy8jL-0003tZ-Lq
	for mharc-grub-devel@gnu.org; Tue, 21 Sep 2010 15:42:19 -0400
Received: from [140.186.70.92] (port=57955 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Oy8jI-0003qy-V1
	for grub-devel@gnu.org; Tue, 21 Sep 2010 15:42:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <svante.signell@telia.com>) id 1Oy8jH-0000y9-Nx
	for grub-devel@gnu.org; Tue, 21 Sep 2010 15:42:16 -0400
Received: from smtp-out12.han.skanova.net ([195.67.226.212]:43906)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <svante.signell@telia.com>) id 1Oy8jH-0000y1-D9
	for grub-devel@gnu.org; Tue, 21 Sep 2010 15:42:15 -0400
Received: from [192.168.0.6] (78.69.11.59) by smtp-out12.han.skanova.net
	(8.5.124.10) (authenticated as u84406617)
	id 4C7E0D490063A35B; Tue, 21 Sep 2010 21:42:11 +0200
From: Svante Signell <svante.signell@telia.com>
To: Lennart Sorensen <lsorense@csclub.uwaterloo.ca>, 
	=?ISO-8859-1?Q?Gr=E9goire?= Sutre <gregoire.sutre@gmail.com>
In-Reply-To: <20100921145445.GQ8579@caffeine.csclub.uwaterloo.ca>
References: <1285054276.10425.39.camel@hp.my.own.domain>
	<20100921145445.GQ8579@caffeine.csclub.uwaterloo.ca>
Content-Type: text/plain; charset="UTF-8"
Date: Tue, 21 Sep 2010 21:42:14 +0200
Message-ID: <1285098134.10425.88.camel@hp.my.own.domain>
Mime-Version: 1.0
X-Mailer: Evolution 2.30.3 
Content-Transfer-Encoding: Quoted-Printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Improperly nested partitions, help needed!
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
X-List-Received-Date: Tue, 21 Sep 2010 19:42:18 -0000

On Tue, 2010-09-21 at 10:54 -0400, Lennart Sorensen wrote:
> On Tue, Sep 21, 2010 at 09:31:16AM +0200, Svante Signell wrote:
[...]

> Is there any chance you used to have an extended partition as sda3 and
> then made a linux partition which is now sda3 and your new extended
> partition is sda4?

Yes, if I remember correctly, that's what I did some time ago, when
installing a new disk for /home.

> If so, then there is a chance that the first sector of sda3 contains
> the old extended partition table, and grub probe might be detecting tha=
t.
>=20
> One way to check would be to do:
>=20
> dd if=3D/dev/sda3 of=3D/tmp/sda3.mbr bs=3D512 count=3D1
>=20
> Then run 'file /tmp/sda3.mbr'.  If it says partition table, then I thin=
k
> you have found your problem.

Yes, you are right:
# file /tmp/sda3.mbr=20
/tmp/sda3.mbr: x86 boot sector; GRand Unified Bootloader, stage1 version
0x3, 1st sector stage2 0xdd29b38; partition 1: ID=3D0x83, starthead 239,
startsector 63, 35153937 sectors, extended partition table (last)\011,
code offset 0x48

# fdisk -lu /dev/sda

Disk /dev/sda: 160.0 GB, 160041885696 bytes
240 heads, 63 sectors/track, 20673 cylinders, total 312581808 sectors
Units =3D sectors of 1 * 512 =3D 512 bytes
Sector size (logical/physical): 512 bytes / 512 bytes
I/O size (minimum/optimal): 512 bytes / 512 bytes
Disk identifier: 0xd568d568

   Device Boot      Start         End      Blocks   Id  System
/dev/sda1              63     7575119     3787528+  1b  Hidden W95 FAT32
/dev/sda2   *     7575120   230640479   111532680    7  HPFS/NTFS
/dev/sda3       230640480   234541439     1950480   83  Linux
/dev/sda4       234541440   312575759    39017160    f  W95 Ext'd (LBA)
/dev/sda5       234541503   240861599     3160048+  83  Linux
/dev/sda6       240861663   261878399    10508368+  83  Linux
/dev/sda7       261878463   310413599    24267568+  83  Linux
/dev/sda8       310413663   312575759     1081048+ 82 Linux swap/Solaris

> If that is what is happening, then it is a question of whether grub-pro=
be
> made a mistake when it scanned for partitions in something not marked
> as a valid place to look for partitions.  Of course the quick workaroun=
d
> in that case is to clear that sector (assuming the filesystem doesn't
> use the first sector of the partition, which many filesystems avoid
> since it is a handy place for boot loaders and such).

You are the Grub developers, you can tell if Grub does the right thing.

> If the filesystem does avoid that part of the partition, that would be =
a
> good reason an old extended partition table would have survived creatin=
g
> a filesystem.

So the solution is to blank out the first sector of /dev/sda3,

dd if=3D/dev/null of=3D/tmp/sda3 bs=3D512 count=3D1

to get rid of the warnings? Please confirm the command above is correct.

Thanks Gr=C3=A9goire and Lennart for your help!


