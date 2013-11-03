Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vcwhb-0005eD-6M
	for mharc-grub-devel@gnu.org; Sun, 03 Nov 2013 07:22:47 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47558)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1VcwhT-0005cj-FM
	for grub-devel@gnu.org; Sun, 03 Nov 2013 07:22:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1VcwhN-000863-K8
	for grub-devel@gnu.org; Sun, 03 Nov 2013 07:22:39 -0500
Received: from mout.gmx.net ([212.227.17.21]:57510)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1VcwhN-00085s-7s
	for grub-devel@gnu.org; Sun, 03 Nov 2013 07:22:33 -0500
Received: from scdbackup.webframe.org ([87.167.182.96]) by mail.gmx.com
	(mrgmx002) with ESMTP (Nemesis) id 0LsTDk-1Vo3dY0pXU-011w8A for
	<grub-devel@gnu.org>; Sun, 03 Nov 2013 13:22:32 +0100
Date: Sun, 03 Nov 2013 13:21:36 +0100
From: "Thomas Schmitt" <scdbackup@gmx.net>
To: grub-devel@gnu.org
Subject: Re: How important is the MBR partition offset of grub-mkrescue ?
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
References: <52758DFE.3030604@gmail.com>
In-Reply-To: <52758DFE.3030604@gmail.com>
Message-Id: <2627651367660158335@scdbackup.webframe.org>
X-Provags-ID: V03:K0:tOmQbCvTM7MOvMNwt/pLnKbarn5maBz0IZfbwDnb+LG38tb1RVf
	nc+v6TB0bf1yVRKCAPx4p1+Hzgdml9unPoaeGteNCAcFbYblbu7aNe74jkv9Ys978GmFSCq
	PcLAlWu81bks+mh4Ibfv6zm80QgLmKx9Ew/Ul/aok/Wf15Cf8AF2y5RcKEMH9F6a3OYx0Uj
	K9cwctS0HYA6mhnLd46Eg==
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 212.227.17.21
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
X-List-Received-Date: Sun, 03 Nov 2013 12:22:45 -0000

Hi,

> Noce to hear from you.

I am always watching here for any problems with ISOs.


> LBA 0 is not an option.

Thanks for confirming this (once again).


It turned out that /dev/sdb1 is link target in ./by-label
with any partition start LBA. Lack of brains.

So the last hope is the double superblock option of xorriso,
which to my knowledge was only tested with ISOLINUX up to now.
It seems to work with pure GRUB2 equipment too.

I repacked the ISO in question according to what i can
see in my olde copy of grub-mkrescue.
"$old_iso" is mounted at /mnt, modification-date was learned
from that image, /dvdbuffer is my local playground.
Option -partition_offset 16 is the new thing to be tested:

  xorriso -as mkisofs \
    -V "$version" \
    -o /dvdbuffer/"$version".iso \
    -graft-points \
    --modification-date=2013030413525500 \
    -b boot/grub/i386-pc/eltorito.img -no-emul-boot -boot-info-table \
    --embedded-boot "$old_iso" \
    --protective-msdos-label -r --sort-weight 0 / --sort-weight 1 /boot \
    -partition_offset 16 \
    /mnt

This yields an MBR (copied from $old_iso) with partition start
LBA 64 (16 blocks of 2048), two Primary Volume descriptors,
and two directory trees with the same file names but data block
addresses differing by 16.

The resulting image was put onto USB stick and DVD. Both boot fine
on my test machine.
Unlike with partition start at LBA 1, the USB stick can be mounted
as /dev/sdb and as /dev/sdb1.
(Simultaneously only by help of -o loop. Brain suffices to recognize
that /dev/sdb and /dev/sdb1 do overlap.)

My test machine boots via BIOS. The ISO image is only equipped
for BIOS, anyway. I have no means to test UEFI with partition
offset 16.

Does contemporary grub-mkrescue cause xorriso to produce GPT
for UEFI ? (That would be a new adventure with -partition_offset.)


If anybody has opportunity and curiosity:

It should be possible to append option -partition_offset 16
to the options of grub-mkrescue, so that it reaches xorriso
as one of the ${source} arguments.

There was a bug with -partition_offset with older versions
of xorriso, which caused Debian to stop using this option
in its amd64 UEFI capable images. So better get newest stable
xorriso for such a test. Currently this is:
  http://www.gnu.org/software/xorriso/xorriso-1.3.2.tar.gz


Theoretical problems:

El Torito booting from CD/DVD should not be influenced by
this unusual layout.  The ISO 9660 image beginning at LBA 0
is quite the same as without that option.

Nevertheless, there was a report that Apple "Snow Leopard"
refused to mount an ISO image with partition offset 16.
  http://lists.debian.org/debian-cd/2011/04/msg00032.html
  http://lists.debian.org/debian-cd/2011/04/msg00040.html
  http://lists.debian.org/debian-cd/2011/04/msg00042.html
Note well that this was not about booting.

Further, one never knows what the booting operating system
expects as layout of USB sticks. I consider the current layout
with LBA 1 to be more confusing. But that's only me ...


Have a nice day :)

Thomas


