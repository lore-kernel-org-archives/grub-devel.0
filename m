Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hP88T-0000yv-OH
	for mharc-grub-devel@gnu.org; Fri, 10 May 2019 12:12:37 -0400
Received: from eggs.gnu.org ([209.51.188.92]:39181)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pelzflorian@pelzflorian.de>) id 1hP88Q-0000yg-OT
	for grub-devel@gnu.org; Fri, 10 May 2019 12:12:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pelzflorian@pelzflorian.de>) id 1hP88P-0005Tv-Re
	for grub-devel@gnu.org; Fri, 10 May 2019 12:12:34 -0400
Received: from pelzflorian.de ([5.45.111.108]:35270 helo=mail.pelzflorian.de)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <pelzflorian@pelzflorian.de>)
	id 1hP88P-0005QD-4M
	for grub-devel@gnu.org; Fri, 10 May 2019 12:12:33 -0400
Received: from pelzflorian.localdomain (unknown [5.45.111.108])
	by mail.pelzflorian.de (Postfix) with ESMTPSA id 6E57A360038
	for <grub-devel@gnu.org>; Fri, 10 May 2019 18:12:08 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=pelzflorian.de;
	s=mail; t=1557504728;
	bh=5nimFmwzuodt2b7VfoP5ON1bBCeOrULZNwWIn5CKNIA=;
	h=Date:From:To:Subject:References:In-Reply-To;
	b=OhNwglAeXMxIvdf5rlEzs2Q5tBdbmkfHL8JnnnBBN+7UKnikz1qlizWPuajVNjUtw
	fSHVJfFjlHOkfuiA0njH5ylz9MW4tAkJswXyTBQuiQeL/eLUdgTCZNgSzc4fVwnMp0
	vU+KDCI3jYi+1/dZOwty1KHjD4Lu27dRkMEj5Wp4=
Date: Fri, 10 May 2019 18:12:08 +0200
From: "pelzflorian (Florian Pelz)" <pelzflorian@pelzflorian.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub-mkrescue: Problem with MBR partition table at start of EFI
	partition
Message-ID: <20190510161208.njs55mwqmgaaguqm@pelzflorian.localdomain>
References: <20190510121242.zr46jx7fzd7i6goj@pelzflorian.localdomain>
	<13693678472684223855@scdbackup.webframe.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <13693678472684223855@scdbackup.webframe.org>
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
X-List-Received-Date: Fri, 10 May 2019 16:12:35 -0000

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

This is not an install ISO but a USB install medium.  The USB drive
was written by the Windows Media Creation Tool.  Copying instead a
Windows ISO created by the Windows Media Creation Tool to a USB drive
does *not* yield a bootable USB drive; it does not even boot on other
computers.

So mine is a USB drive already, not an ISO image.  I do:

$ sudo xorriso -indev "stdio:/dev/sdb" -report_el_torito plain
GNU xorriso 1.5.0 : RockRidge filesystem manipulator, libburnia project.

xorriso : NOTE : Loading ISO image tree from LBA 0
libisoburn: WARNING : No ISO 9660 image at LBA 0. Creating blank image.
Drive current: -indev 'stdio:/dev/sdb'
Media current: stdio file, overwriteable
Media status : is written , is closed
Media summary: 1 session, 3932160 data blocks, 7680m data,     0 free
Volume id    : 'ISOIMAGE'
xorriso : NOTE : No El Torito information was loaded

Apparently it is wrong to look at such Windows 10 USB media and I
should rather look at older Windows installation media.  I will try to
procure a Windows 7 install ISO.  I will report back tomorrow.

Regards,
Florian

