Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OtxGO-00076R-He
	for mharc-grub-devel@gnu.org; Fri, 10 Sep 2010 02:39:08 -0400
Received: from [140.186.70.92] (port=36772 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OtxGL-00076G-NQ
	for grub-devel@gnu.org; Fri, 10 Sep 2010 02:39:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <Bernhard.Treutwein@Verwaltung.Uni-Muenchen.DE>)
	id 1OtxGK-0007pM-Ey
	for grub-devel@gnu.org; Fri, 10 Sep 2010 02:39:05 -0400
Received: from mailto2.verwaltung.uni-muenchen.de ([141.84.149.7]:49933)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <Bernhard.Treutwein@Verwaltung.Uni-Muenchen.DE>)
	id 1OtxGK-0007ow-90; Fri, 10 Sep 2010 02:39:04 -0400
X-IronPort-AV: E=McAfee;i="5400,1158,6101"; a="1584632"
X-IronPort-AV: E=Sophos;i="4.56,344,1280700000"; 
   d="scan'208";a="1584632"
Received: from ex2.zuv.uni-muenchen.de ([172.23.2.108])
	by smtpout2.verwaltung.uni-muenchen.de with ESMTP;
	10 Sep 2010 08:38:02 +0200
Content-class: urn:content-classes:message
MIME-Version: 1.0
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-MimeOLE: Produced By Microsoft Exchange V6.5
Date: Fri, 10 Sep 2010 08:38:01 +0200
Message-ID: <239CEBDEE83EB949A48B6DB812AA19F60162EB1C@ex2.zuv.uni-muenchen.de>
In-Reply-To: <AANLkTi=px_gZgY-o3NVBNwj7UEKuNEFtrMT5Jud9+tno@mail.gmail.com>
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Thread-Topic: future of grub commands setup and install ?
Thread-Index: ActQsrcSZn/45yyvSC+YaiyAVGXJtA==
From: "Treutwein Bernhard" <Bernhard.Treutwein@Verwaltung.Uni-Muenchen.DE>
To: "The development of GNU GRUB" <grub-devel@gnu.org>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
Subject: RE: future of grub commands setup and install ?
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
X-List-Received-Date: Fri, 10 Sep 2010 06:39:06 -0000

> > I do consider setup (which itself uses install) as=20
> "desirable" at least.
>=20
> GRUB lacks filesystem write support (intentionally). =20
> Therefore, installing GRUB from GRUB is not possible. =20
>=20

but installation in MBR or PBR does not need filesystem=20
support

> Given that setup command can only perform part of this,=20
> it is unrealistic to pretend setup command is useful.
>=20

have I misunderstood the functioning of setup in Grub legacy:

It checks the availability of the files in the filesystem and
copies the necessary stuff (including the block "pointers") to
MBR or PBR. In this case it needs only read access to the file
system.=20

Otherwise: please give me some tutorial, what it does.

regards
--
  Bernhard=20


