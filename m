Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SgG79-0007rC-Ap
	for mharc-grub-devel@gnu.org; Sun, 17 Jun 2012 10:06:03 -0400
Received: from eggs.gnu.org ([208.118.235.92]:52386)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j-frankish@slb.com>) id 1SgG76-0007qk-7Q
	for grub-devel@gnu.org; Sun, 17 Jun 2012 10:06:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <j-frankish@slb.com>) id 1SgG74-0002xc-E1
	for grub-devel@gnu.org; Sun, 17 Jun 2012 10:05:59 -0400
Received: from sx003.ddc-nl0105.slb.com ([199.6.154.22]:40222
	helo=nl0105mta01.mail.slb.com) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j-frankish@slb.com>) id 1SgG74-0002uX-5E
	for grub-devel@gnu.org; Sun, 17 Jun 2012 10:05:58 -0400
Received: from nl0105mta01.mail.slb.com (localhost.localdomain [127.0.0.1])
	by localhost (Postfix) with SMTP id B11265907F6
	for <grub-devel@gnu.org>; Sun, 17 Jun 2012 14:05:33 +0000 (GMT)
Received: from NL0230MBX01N1.DIR.slb.com (nl0230mbx01n1.dir.slb.com
	[199.6.132.5]) (using TLSv1 with cipher AES128-SHA (128/128 bits))
	(No client certificate requested)
	by nl0105mta01.mail.slb.com (Postfix) with ESMTPS id 9F836590798
	for <grub-devel@gnu.org>; Sun, 17 Jun 2012 14:05:33 +0000 (GMT)
Received: from NL0230MBX04N1.DIR.slb.com (199.6.132.11) by
	NL0230MBX01N1.DIR.slb.com (199.6.132.5) with Microsoft SMTP Server
	(TLS) id 14.1.270.1; Sun, 17 Jun 2012 16:05:33 +0200
Received: from NL0230MBX08N1.DIR.slb.com ([169.254.1.98]) by
	NL0230MBX04N1.DIR.slb.com ([169.254.1.208]) with mapi id 14.01.0270.001;
	Sun, 17 Jun 2012 16:05:33 +0200
From: John Frankish <j-frankish@slb.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RE: Boot dell in uefi mode from usb stick
Thread-Topic: Boot dell in uefi mode from usb stick
Thread-Index: Ac1IOsWS255Yr0TuSX+vHWPaDK6nEQAeZaRwAECOL8AAts1YUA==
Date: Sun, 17 Jun 2012 14:05:30 +0000
Message-ID: <654DF80AD31A344E93DBCC6280BD6DEF4ADAAA3C@NL0230MBX08N1.DIR.slb.com>
References: <654DF80AD31A344E93DBCC6280BD6DEF4ADA8783@NL0230MBX08N1.DIR.slb.com>
	<959D45574D89AF41A9DADF6F446A2E9A2AE56AE5A8@AUSX7MCPS310.AMER.DELL.COM>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [199.6.155.15]
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6, seldom 2.4 (older,
	4)
X-Received-From: 199.6.154.22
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
X-List-Received-Date: Sun, 17 Jun 2012 14:06:01 -0000

> > > -----Original Message-----
> > > From: grub-devel-bounces+stuart_hayes=3Ddell.com@gnu.org
> [mailto:grub-
> > > devel-bounces+stuart_hayes=3Ddell.com@gnu.org] On Behalf Of John
> > > devel-bounces+Frankish
> > > Sent: Monday, June 11, 2012 8:38 PM
> > > To: grub-devel@gnu.org
> > > Subject: Boot dell in uefi mode from usb stick
> > >
> > > I'm not sure if this is possible, but I've been trying to boot a
> > > dell laptop (latitude e6220) in uefi mode from a usb stick without su=
ccess.
> > >
> > > Using:
> > >
> > > $ sudo grub-install --target=3Dx86_64-efi
> > > --boot-directory=3D/mnt/sdc1/efi --removable Installation finished. N=
o
> error reported.
> > >
> > > ..but on booting the dell in uefi mode, no bootable device is found.
> > > Needless to say, it will boot from a usb stick in legacy bios mode.
> > >
> > > Does anybody know if the above is possible?
> > >
> > >
> > On a USB stick, the grub executable might need to be at exactly
> > /EFI/BOOT/BOOTx64.EFI (and the partition must be FAT of course).  See
> > section 3.4.1.1 of the UEFI 2.1 spec.  You could probably just copy
> > the grub executable to that location from wherever it is.
> >
> >
> In fact the issue seems to have been that the usb stick was partitioned w=
ith
> fdisk.
>=20
> When I used gdisk to partition the usb stick, grub automatically created
> BOOTX64.EFI, rather than grub.efi, and the usb stick was recognized in ue=
fi
> boot.
>=20
> Thanks for the suggestion

Just to confirm, the following copies the required files:

$ sudo grub-install --target=3Dx86_64-efi --boot-directory=3D/mnt/sdb1/EFI/=
BOOT --efi-directory=3D/mnt/sdb1 --removable

$ cat /mnt/sdb1/EFI/BOOT/grub/grub.cfg

menuentry "core" {
  linux (hd1,gpt2)/boot/vmlinuz quiet noswap tce=3Dsdb2 tz=3DGMT-4 blacklis=
t=3Dbcma blacklist=3Dssb blacklist=3Db43 text
  initrd (hd1,gpt2)/boot/core.gz
}

In the F2 dell menu, you need to change from legacy (bios) boot to uefi, cr=
eate a boot entry and navigate to /EFI/BOOT/BOOTX64.EFI

Then things work :)   (with a 3.0.21 kernel)

