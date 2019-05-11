Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hPPqo-0006n5-JD
	for mharc-grub-devel@gnu.org; Sat, 11 May 2019 07:07:34 -0400
Received: from eggs.gnu.org ([209.51.188.92]:37247)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pelzflorian@pelzflorian.de>) id 1hPPqm-0006hg-1K
	for grub-devel@gnu.org; Sat, 11 May 2019 07:07:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pelzflorian@pelzflorian.de>) id 1hPPc0-0008A5-RL
	for grub-devel@gnu.org; Sat, 11 May 2019 06:52:17 -0400
Received: from pelzflorian.de ([5.45.111.108]:36262 helo=mail.pelzflorian.de)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <pelzflorian@pelzflorian.de>)
	id 1hPPc0-0007xH-6D
	for grub-devel@gnu.org; Sat, 11 May 2019 06:52:16 -0400
Received: from pelzflorian.localdomain (unknown [5.45.111.108])
	by mail.pelzflorian.de (Postfix) with ESMTPSA id 5775D360038
	for <grub-devel@gnu.org>; Sat, 11 May 2019 12:51:49 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=pelzflorian.de;
	s=mail; t=1557571909;
	bh=WVK0ieKStSwn4Rl0uHJF/3gIZVI/r9mHn7gfoqZ9qP4=;
	h=Date:From:To:Subject:References:In-Reply-To;
	b=PzWntFEo89Vd+RMNIad/hTeoik4+8jG4kmcqlmUUe70c/xkpGJAsXQzoR5oqoASWM
	08lV0oBXkJ+Tot7Ui9U07DHcMERf3tqitB/ZeRql782Atzt9uCNt8UJJJ5K2sl+VxE
	1Qz+D9KeGv2yBCtT/UKV48YvbKhodP7Dil5DHVW0=
Date: Sat, 11 May 2019 12:51:49 +0200
From: "pelzflorian (Florian Pelz)" <pelzflorian@pelzflorian.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub-mkrescue: Problem with MBR partition table at start of EFI
	partition
Message-ID: <20190511105149.ju2q76l5dgpaajrj@pelzflorian.localdomain>
References: <20190510161208.njs55mwqmgaaguqm@pelzflorian.localdomain>
	<8500678464857229488@scdbackup.webframe.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <8500678464857229488@scdbackup.webframe.org>
User-Agent: NeoMutt/20180716
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 5.45.111.108
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 11 May 2019 11:07:33 -0000

On Fri, May 10, 2019 at 06:27:17PM +0200, Thomas Schmitt wrote:
> Hi,
> 
> Florian Pelz wrote:
> > This is not an install ISO but a USB install medium.  The USB drive
> > was written by the Windows Media Creation Tool.  Copying instead a
> > Windows ISO created by the Windows Media Creation Tool to a USB drive
> > does *not* yield a bootable USB drive; it does not even boot on other
> > computers.
> 
> This would bring the MS-World back in sync with my understanding of UEFI
> specs and other info sources.
> 
> But there are substantial rumors that the ISO boots from USB stick.
> Microsoft is said to advertise it for DVD+R DL and USB stick.
> (I could not get my hands on ISO or advertising yet ...)
> 
> 

The Windows 8.1 ISO image that I downloaded from Microsoft yesterday
also cannot be booted from a USB drive on neither this Macbook or
another computer.  I will continue testing the Windows 10 USB install
medium:

On Fri, May 10, 2019 at 03:46:56PM +0200, Thomas Schmitt wrote:
> Hi,
> 
> Florian Pelz wrote:
> > I would like to test but on this bootable German Windows 10
> > 32-bit+64-bit USB install medium, the content is different.  How would
> > I find the offset in the USB image (you call it offset 454) which I
> > should zero out to break Windows?
> 
> That would be offset 454 in the EFI boot image: Start LBA field of MBR
> partition 1.
> 
> You may learn the block address of the image from xorriso:
> 
>   xorriso -indev "$ISO" -report_el_torito plain 2>/dev/null \
>   | grep 'El Torito boot img : .* UEFI'
> 
> should say something like
> 
>   El Torito boot img :   2  UEFI  y   none  0x0000  0x00   1     515
> 
> The last number 515 is the 2048-byte block address of the EFI image.
> (That's from the japanese ISO mentioned at debian-user.)
> 
> If you write four zero bytes at byte 515 * 2048 + 454 = 1055174, then
> there is start LBA 0 in the slot of partition 1. This should trigger
> the stalled boot process of the Macbook.
> 

florian@florianmacbook ~$ sudo fdisk -l /dev/sdb
Disk /dev/sdb: 7.5 GiB, 8053063680 bytes, 15728640 sectors
Units: sectors of 1 * 512 = 512 bytes
Sector size (logical/physical): 512 bytes / 512 bytes
I/O size (minimum/optimal): 512 bytes / 512 bytes
Disklabel type: dos
Disk identifier: 0x3093e6cb

Device     Boot Start      End  Sectors  Size Id Type
/dev/sdb1  *     2048 15728639 15726592  7.5G  c W95 FAT32 (LBA)
florian@florianmacbook ~$ sudo dd if=/dev/sdb of=windoof
Password: 
15728640+0 records in
15728640+0 records out
8053063680 bytes (8.1 GB, 7.5 GiB) copied, 324.929 s, 24.8 MB/s

So I calculate 512*2048+454=1049030.

I do:

florian@florianmacbook ~$ sudo dd if=/dev/zero bs=1 count=16 seek=1049030 of=/dev/sdb

It still boots.  I believe what I calculated was wrong.  I do not continue.



> But maybe the other bytes from 446 to 461 hamper recognition as partition
> table entry. So more similar to the mformat image would be to zeroize
> bytes 446 to 509 to clear the partition table, and then to write to bytes
> 446 to 461 what we see as partition slot 1 in the grub-mkrescue EFI
> partition:
> 
>   80  00  01  00  01  01  12  4f  00  00  00  00  40  0b  00  00
> 

Regards,
Florian

