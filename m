Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q87sr-0000s0-Ui
	for mharc-grub-devel@gnu.org; Fri, 08 Apr 2011 05:21:41 -0400
Received: from [140.186.70.92] (port=60082 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q87sp-0000pZ-NR
	for grub-devel@gnu.org; Fri, 08 Apr 2011 05:21:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Bernhard.Treutwein@Verwaltung.Uni-Muenchen.DE>)
	id 1Q87sk-0003So-Os
	for grub-devel@gnu.org; Fri, 08 Apr 2011 05:21:37 -0400
Received: from mailto1.verwaltung.uni-muenchen.de ([141.84.149.5]:42326)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Bernhard.Treutwein@Verwaltung.Uni-Muenchen.DE>)
	id 1Q87sg-0003QW-EI; Fri, 08 Apr 2011 05:21:30 -0400
X-IronPort-AV: E=McAfee;i="5400,1158,6309"; a="11044145"
X-IronPort-AV: E=Sophos;i="4.63,322,1299452400"; d="scan'208";a="11044145"
Received: from ex2.zuv.uni-muenchen.de ([172.23.2.108])
	by smtpout1.verwaltung.uni-muenchen.de with ESMTP;
	08 Apr 2011 11:21:27 +0200
Content-class: urn:content-classes:message
MIME-Version: 1.0
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-MimeOLE: Produced By Microsoft Exchange V6.5
Date: Fri, 8 Apr 2011 11:21:27 +0200
Message-ID: <239CEBDEE83EB949A48B6DB812AA19F602DF8A3B@ex2.zuv.uni-muenchen.de>
In-Reply-To: <239CEBDEE83EB949A48B6DB812AA19F60124B386@ex2.zuv.uni-muenchen.de>
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Thread-Topic: Full documentation for GRUB2
Thread-Index: Acv0ZKwxgazm9riQTSWfPUcEw4Y96QBYs43A
From: "Treutwein Bernhard" <Bernhard.Treutwein@Verwaltung.Uni-Muenchen.DE>
To: <help-grub@gnu.org>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 141.84.149.5
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RE: Full documentation for GRUB2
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
X-List-Received-Date: Fri, 08 Apr 2011 09:21:41 -0000

in the meantime I stumbled over FranklinPiat=B4s orphaned=20
wiki pages, which help a bit in understanding Grub's modules.
see: http://grub.enbug.org/FranklinPiat/GrubManual
especially the pages on grub.cfg & modules, i.e.:
http://grub.enbug.org/FranklinPiat/grub.cfg.manpage
http://grub.enbug.org/FranklinPiat/grub_modules.manpage

Moreover I experimented a little bit and found out that
Grub2 apparently loads the required filesystem drivers
on demand after detecting the type of the filesystem.

At least using lsmod right away after loading core.img
the ntfs module isn't loaded, but after tabbing into
the filesystem with (e.g.)=20
    insmod (<TAB>
    insmod (hd0,<TAB>
    insmod (hd0,1)/<TAB>
    insmod (hd0,1)/boot
Grub2 has loaded the ntfs module and some other (helper)
modules.

regards
--
  Bernhard
=20

> -----Original Message-----
> From: Treutwein Bernhard=20
> Sent: Wednesday, April 06, 2011 4:13 PM
> To: 'The development of GNU GRUB'
> Subject: RE: Full documentation for GRUB2
>=20
>=20
> Hi Robert,
>=20
> although I have different requirements, these are similar enough=20
> to yours that I might give you tips ...
>=20
> In your case I would try to use tincore (http://tinycorelinux.com/).
> You should install the ntfs and grub2 extensions (see:
> http://distro.ibiblio.org/tinycorelinux/3.x/tcz/index.html
> and browse to grub2.tgz and ntfs3g.tgz=20
>=20
> I tried it quickly booting my recovery USB stick with an
> installed Grub Legacy, which chainloads into tinycore's=20
> Grub2 (which is installed in the same directory as my
> Grub Legacy) and it recognizes the ntfs filesystems
> on the hard disk (the USB stick is recognized as (hd0)
> and the SATA hard disk is (hd1) with three ntfs partitions
> in which I can tab into the filesystem ...
>=20
> You should be able to loopback into the CD images ...
>=20
> BTW: The tinycore setup of Grub 2 does not support the
> atomagic configuration of grub.cfg in favour of directly
> editing grub.cfg (I really prefer this way).
>=20
> regards
> --
>   Bernhard=20
>=20
> > -----Original Message-----
> > From: Robert Wolf [mailto:r.wolf.conf@gmail.com]=20
> > Sent: Friday, April 01, 2011 12:43 PM
> > To: grub-devel@gnu.org; help-grub@gnu.org
> > Subject: Re: Full documentation for GRUB2
> >=20
> >=20
> >=20
> > Hallo,
> >=20
> > the reason for my request of the complete grub2 documentation=20
> > did come when I=20
> > wanted to boot ubuntu livecd and knoppix livedvd from NTFS=20
> > partition of windows=20
> > vista.
> >=20
>=20

