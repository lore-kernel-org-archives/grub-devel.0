Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hJXRr-0001yB-3r
	for mharc-grub-devel@gnu.org; Thu, 25 Apr 2019 02:01:31 -0400
Received: from eggs.gnu.org ([209.51.188.92]:53801)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pelzflorian@pelzflorian.de>) id 1hJXRo-0001wB-F5
	for grub-devel@gnu.org; Thu, 25 Apr 2019 02:01:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pelzflorian@pelzflorian.de>) id 1hJXRc-0001H8-Q0
	for grub-devel@gnu.org; Thu, 25 Apr 2019 02:01:21 -0400
Received: from pelzflorian.de ([5.45.111.108]:34678 helo=mail.pelzflorian.de)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <pelzflorian@pelzflorian.de>)
	id 1hJXRR-00010t-8F
	for grub-devel@gnu.org; Thu, 25 Apr 2019 02:01:09 -0400
Received: from pelzflorian.localdomain (unknown [5.45.111.108])
	by mail.pelzflorian.de (Postfix) with ESMTPSA id 8D648360038;
	Thu, 25 Apr 2019 08:00:58 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=pelzflorian.de;
	s=mail; t=1556172058;
	bh=+XUK5jD4SHwrQJU2rcnjHVKTj7kOCrcp0oDdWjGSlic=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fBYcsh3kxZimKCsOSwIP22xkHlmj45irtT3LPT6S8GPsZ4ZAlWmNppyRafbYe8e9L
	HF4bFXkCjPK68SZ+n7qkxbjNTROTQYblJvEbe+GFUrtHlQ0HODkObCPdbn2TGsOUNK
	BCsa3X0UNPbpkAUuLPScLiF6eUxSZY0X3s5y01eU=
Date: Thu, 25 Apr 2019 08:00:58 +0200
From: "pelzflorian (Florian Pelz)" <pelzflorian@pelzflorian.de>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Thomas Schmitt <scdbackup@gmx.net>, grub-devel@gnu.org
Subject: Re: grub-mkrescue: Problem with MBR partition table at start of EFI
	partition
Message-ID: <20190425060058.secylajuaxhudwya@pelzflorian.localdomain>
References: <279296727497321002080@scdbackup.webframe.org>
	<20190424203208.5kxbktos4daf2v6y@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20190424203208.5kxbktos4daf2v6y@tomti.i.net-space.pl>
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
X-List-Received-Date: Thu, 25 Apr 2019 06:01:29 -0000

On Wed, Apr 24, 2019 at 10:32:08PM +0200, Daniel Kiper wrote:
> On Sun, Apr 21, 2019 at 03:43:52PM +0200, Thomas Schmitt wrote:
> > Hi,
> >
> > this is about how exactly to solve a diagnosed and worked-around prob=
lem.
> >
> > Guix is one of the few distros which make their installation ISOs by
> > help of grub-mkrescue. The EFI boot manager of an old Macbook got stu=
ck
> > when such an ISO was presented on USB stick. I.e. it not only did not
> > boot the ISO but showed no other EFI partitions either.
> >
> > A Debian Live 9 ISO does not impose such a problem.
> > The same Guix ISO on DVD rather than USB stick works well, too.
>=20
> How do you create USB stick from ISO image? Have you tried latest Guix =
image?
>=20

This applies to all Guix images, including
guixsd-install-0.16.0.x86_64-linux.iso,
guixsd-install-0.15.0.i686-linux.iso, and current Guix git master.  It
is created by a grub-mkrescue invocation.  See:

https://git.savannah.gnu.org/cgit/guix.git/tree/gnu/build/vm.scm

Some patches are applied to grub-mkrescue.  See those prefixed with
=E2=80=9Cgrub=E2=80=9D at:

https://git.savannah.gnu.org/cgit/guix.git/tree/gnu/packages/patches

For completeness, the GRUB package is defined here to use these patches:

https://git.savannah.gnu.org/cgit/guix.git/tree/gnu/packages/bootloaders.=
scm



> > The owner of the machine is Florian Pelz (Cc'ed). He characterizes it=
 as:
> >   MacBook Pro (13-inch, Mid 2010)
> > MacOS Yosemite reports:
> >   Model Name:            MacBook Pro
> >   Model Identifier:      MacBookPro7,1
> >   Boot ROM Version:      MBP71.003F.B00
> >   SMC Version (system):  1.62f7
> >

Note that more recent Macbooks appear not to be affected (at least an
=E2=80=9Cearly 2014=E2=80=9D MacBookAir6,2 is not affected).


> > The mformat-made image has an MBR partition table entry which claims =
the
> > whole image as partition 1:
> >
> >   Device            Boot Start   End Sectors  Size Id Type
> >   /mnt/iso/efi.img1 *        0  2879    2880  1.4M  1 FAT12
> >
> > If this partition entry is zeroed, then the EFI boot manager works ev=
en
> > when the USB stick with this modified ISO is plugged in.
>=20
> Numbers here and in another email suggest that this is a floppy image.
> And floppy images do not have MBR. They have something called boot
> sector which is a bit different thing. I have a feeling that simply Mac=
s
> tested by you does not like floppy images. If you create regular HDD
> images then probably everything will work.
>=20
> Daniel


I am not very familiar with partitioning.  Is any image created by
grub-mkrescue a floppy image?  Creating a disk image without
grub-mkrescue works and boots fine on the USB drive, so do the above
ISO images when burned to a DVD, but the goal is that users can dd the
ISO to a USB drive and it just works.

Regards,
Florian

