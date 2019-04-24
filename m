Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hJOZ3-0005Ez-7D
	for mharc-grub-devel@gnu.org; Wed, 24 Apr 2019 16:32:21 -0400
Received: from eggs.gnu.org ([209.51.188.92]:40245)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hJOZ0-0005Ep-QT
	for grub-devel@gnu.org; Wed, 24 Apr 2019 16:32:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hJOYz-0001Az-TE
	for grub-devel@gnu.org; Wed, 24 Apr 2019 16:32:18 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:33848)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hJOYz-00018b-Ic
	for grub-devel@gnu.org; Wed, 24 Apr 2019 16:32:17 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54658 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1898890AbfDXUcL (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 24 Apr 2019 22:32:11 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Wed, 24 Apr 2019 22:32:08 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Thomas Schmitt <scdbackup@gmx.net>
Cc: grub-devel@gnu.org, pelzflorian@pelzflorian.de
Subject: Re: grub-mkrescue: Problem with MBR partition table at start of EFI
	partition
Message-ID: <20190424203208.5kxbktos4daf2v6y@tomti.i.net-space.pl>
References: <279296727497321002080@scdbackup.webframe.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <279296727497321002080@scdbackup.webframe.org>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Wed, 24 Apr 2019 20:32:19 -0000

On Sun, Apr 21, 2019 at 03:43:52PM +0200, Thomas Schmitt wrote:
> Hi,
>
> this is about how exactly to solve a diagnosed and worked-around problem.
>
> Guix is one of the few distros which make their installation ISOs by
> help of grub-mkrescue. The EFI boot manager of an old Macbook got stuck
> when such an ISO was presented on USB stick. I.e. it not only did not
> boot the ISO but showed no other EFI partitions either.
>
> A Debian Live 9 ISO does not impose such a problem.
> The same Guix ISO on DVD rather than USB stick works well, too.

How do you create USB stick from ISO image? Have you tried latest Guix image?

> The owner of the machine is Florian Pelz (Cc'ed). He characterizes it as:
>   MacBook Pro (13-inch, Mid 2010)
> MacOS Yosemite reports:
>   Model Name:            MacBook Pro
>   Model Identifier:      MacBookPro7,1
>   Boot ROM Version:      MBP71.003F.B00
>   SMC Version (system):  1.62f7
>
> During a longish bug hunt it turned out that the decisive difference
> is the first block of the FAT filesystem image which Debian creates by
> mkfs.fat whereas grub-mkrescue creates it by mformat.
>
> The mformat-made image has an MBR partition table entry which claims the
> whole image as partition 1:
>
>   Device            Boot Start   End Sectors  Size Id Type
>   /mnt/iso/efi.img1 *        0  2879    2880  1.4M  1 FAT12
>
> If this partition entry is zeroed, then the EFI boot manager works even
> when the USB stick with this modified ISO is plugged in.

Numbers here and in another email suggest that this is a floppy image.
And floppy images do not have MBR. They have something called boot
sector which is a bit different thing. I have a feeling that simply Macs
tested by you does not like floppy images. If you create regular HDD
images then probably everything will work.

Daniel

