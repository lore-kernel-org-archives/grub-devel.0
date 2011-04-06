Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q7TTM-00039z-KB
	for mharc-grub-devel@gnu.org; Wed, 06 Apr 2011 10:12:40 -0400
Received: from [140.186.70.92] (port=33570 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q7TTK-00039b-Fo
	for grub-devel@gnu.org; Wed, 06 Apr 2011 10:12:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Bernhard.Treutwein@Verwaltung.Uni-Muenchen.DE>)
	id 1Q7TTJ-0005kd-8O
	for grub-devel@gnu.org; Wed, 06 Apr 2011 10:12:38 -0400
Received: from mailto1.verwaltung.uni-muenchen.de ([141.84.149.5]:43657)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Bernhard.Treutwein@Verwaltung.Uni-Muenchen.DE>)
	id 1Q7TTJ-0005j6-2V
	for grub-devel@gnu.org; Wed, 06 Apr 2011 10:12:37 -0400
X-IronPort-AV: E=McAfee;i="5400,1158,6307"; a="11030682"
X-IronPort-AV: E=Sophos;i="4.63,310,1299452400"; d="scan'208";a="11030682"
Received: from ex2.zuv.uni-muenchen.de ([172.23.2.108])
	by smtpout1.verwaltung.uni-muenchen.de with ESMTP;
	06 Apr 2011 16:12:33 +0200
Content-class: urn:content-classes:message
MIME-Version: 1.0
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-MimeOLE: Produced By Microsoft Exchange V6.5
Date: Wed, 6 Apr 2011 16:12:33 +0200
Message-ID: <239CEBDEE83EB949A48B6DB812AA19F602DBAA3A@ex2.zuv.uni-muenchen.de>
In-Reply-To: <alpine.DEB.2.02.1104011224400.1811@fynir.frysvc.bet>
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Thread-Topic: Full documentation for GRUB2
Thread-Index: Acv0ZKwxgazm9riQTSWfPUcEw4Y96Q==
From: "Treutwein Bernhard" <Bernhard.Treutwein@Verwaltung.Uni-Muenchen.DE>
To: "The development of GNU GRUB" <grub-devel@gnu.org>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 141.84.149.5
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
X-List-Received-Date: Wed, 06 Apr 2011 14:12:39 -0000

Hi Robert,

although I have different requirements, these are similar enough=20
to yours that I might give you tips ...

In your case I would try to use tincore (http://tinycorelinux.com/).
You should install the ntfs and grub2 extensions (see:
http://distro.ibiblio.org/tinycorelinux/3.x/tcz/index.html
and browse to grub2.tgz and ntfs3g.tgz=20

I tried it quickly booting my recovery USB stick with an
installed Grub Legacy, which chainloads into tinycore's=20
Grub2 (which is installed in the same directory as my
Grub Legacy) and it recognizes the ntfs filesystems
on the hard disk (the USB stick is recognized as (hd0)
and the SATA hard disk is (hd1) with three ntfs partitions
in which I can tab into the filesystem ...

You should be able to loopback into the CD images ...

BTW: The tinycore setup of Grub 2 does not support the
atomagic configuration of grub.cfg in favour of directly
editing grub.cfg (I really prefer this way).

regards
--
  Bernhard=20

> -----Original Message-----
> From: Robert Wolf [mailto:r.wolf.conf@gmail.com]=20
> Sent: Friday, April 01, 2011 12:43 PM
> To: grub-devel@gnu.org; help-grub@gnu.org
> Subject: Re: Full documentation for GRUB2
>=20
>=20
>=20
> Hallo,
>=20
> the reason for my request of the complete grub2 documentation=20
> did come when I=20
> wanted to boot ubuntu livecd and knoppix livedvd from NTFS=20
> partition of windows=20
> vista.
>=20

