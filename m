Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hPSrf-0006oE-PV
	for mharc-grub-devel@gnu.org; Sat, 11 May 2019 10:20:39 -0400
Received: from eggs.gnu.org ([209.51.188.92]:37660)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pelzflorian@pelzflorian.de>) id 1hPSrd-0006lr-An
	for grub-devel@gnu.org; Sat, 11 May 2019 10:20:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pelzflorian@pelzflorian.de>) id 1hPSrc-000482-EI
	for grub-devel@gnu.org; Sat, 11 May 2019 10:20:37 -0400
Received: from pelzflorian.de ([5.45.111.108]:36478 helo=mail.pelzflorian.de)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <pelzflorian@pelzflorian.de>)
	id 1hPSrc-00047b-8R
	for grub-devel@gnu.org; Sat, 11 May 2019 10:20:36 -0400
Received: from pelzflorian.localdomain (unknown [5.45.111.108])
	by mail.pelzflorian.de (Postfix) with ESMTPSA id 27AF0360038
	for <grub-devel@gnu.org>; Sat, 11 May 2019 16:20:11 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=pelzflorian.de;
	s=mail; t=1557584411;
	bh=Db1BHi7d19xdkmYXDsBu6+VjZXA8D363ZTHdoFONqMk=;
	h=Date:From:To:Subject:References:In-Reply-To;
	b=SuAZxMHyH0bzvzQOSd5ROpRfG8qs37uS+KLmHv27slZIT3Jb+3WC86QfYycSUSvIc
	SNt3OYfs2dZYWYtiyt1Pq+I/2QF8MYc7+OcUd0dLUeoqk43RDzP5TAnjqi0b40Nm4O
	+EmGS7V65+zr9ZmYqzHItf6Q0c69WKvahNs7fz0g=
Date: Sat, 11 May 2019 16:20:11 +0200
From: "pelzflorian (Florian Pelz)" <pelzflorian@pelzflorian.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub-mkrescue: Problem with MBR partition table at start of EFI
	partition
Message-ID: <20190511142010.wwddbacurjzi542i@pelzflorian.localdomain>
References: <20190511105149.ju2q76l5dgpaajrj@pelzflorian.localdomain>
	<25430678662585939681@scdbackup.webframe.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <25430678662585939681@scdbackup.webframe.org>
User-Agent: NeoMutt/20180716
Content-Transfer-Encoding: quoted-printable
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
X-List-Received-Date: Sat, 11 May 2019 14:20:38 -0000

On Sat, May 11, 2019 at 02:05:25PM +0200, Thomas Schmitt wrote:
> > I will continue testing the Windows 10 USB install medium:
> > /dev/sdb1  *     2048 15728639 15726592  7.5G  c W95 FAT32 (LBA)
>=20
> That's not an EFI System Partition.
> So i assume the USB stick boots by BIOS and x86 machine code in the MBR=
.
> Unless we believe in EFI firmware that hops on arbitrary partitions ...
>=20
>=20

This is strange indeed.  The Macbook displays =E2=80=9CEFI Boot=E2=80=9D =
in the boot
selection menu.  efi/boot/bootia32.efi and efi/boot/bootx64.efi exist.
It could be a decoy though.  I do not know how to verify on Windows if
the boot used UEFI.  Shall I continue testing?

Regards,
Florian

