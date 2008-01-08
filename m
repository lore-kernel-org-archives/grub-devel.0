Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JCGy1-0006oZ-Qe
	for mharc-grub-devel@gnu.org; Tue, 08 Jan 2008 11:06:17 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JCGxz-0006ns-Vt
	for grub-devel@gnu.org; Tue, 08 Jan 2008 11:06:16 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JCGxx-0006ma-K2
	for grub-devel@gnu.org; Tue, 08 Jan 2008 11:06:15 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JCGxx-0006mX-FT
	for grub-devel@gnu.org; Tue, 08 Jan 2008 11:06:13 -0500
Received: from smtp20.orange.fr ([80.12.242.26])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <braurede@free.fr>) id 1JCGxx-0005Di-0s
	for grub-devel@gnu.org; Tue, 08 Jan 2008 11:06:13 -0500
Received: from me-wanadoo.net (localhost [127.0.0.1])
	by mwinf2006.orange.fr (SMTP Server) with ESMTP id 0C8821C000AD
	for <grub-devel@gnu.org>; Tue,  8 Jan 2008 17:06:12 +0100 (CET)
Received: from [192.168.0.21] (ABordeaux-158-1-22-189.w90-55.abo.wanadoo.fr
	[90.55.77.189])
	by mwinf2006.orange.fr (SMTP Server) with ESMTP id 829B41C000A2;
	Tue,  8 Jan 2008 17:06:11 +0100 (CET)
X-ME-UUID: 20080108160611535.829B41C000A2@mwinf2006.orange.fr
From: Martin Braure de Calignon <braurede@free.fr>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080108152102.GA13078@thorin>
References: <20080107220751.GB23660@thorin>
	<1199745077.7025.38.camel@localhost.localdomain>
	<20080108092431.GB4044@thorin>
	<1199787703.7671.18.camel@localhost.localdomain>
	<20080108121314.GC4270@thorin>
	<1199797210.7601.3.camel@localhost.localdomain>
	<ca0f59980801080506q4ee27717vbd44ecc23dbe7227@mail.gmail.com>
	<ca0f59980801080511qa2de925x6844e84e7d1504d1@mail.gmail.com>
	<1199798453.7601.17.camel@localhost.localdomain>
	<20080108150140.GA470@thorin>  <20080108152102.GA13078@thorin>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-0r41fl8DBkMiK+PycHbJ"
Date: Tue, 08 Jan 2008 17:06:10 +0100
Message-Id: <1199808370.7970.0.camel@localhost.localdomain>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.2 
X-detected-kernel: by monty-python.gnu.org: Linux 2.4-2.6
Cc: Trent Buck <trentbuck@gmail.com>,
	"Centurion Computer Technology \(2005\) Ltd" <daniel@centurion.net.nz>,
	Sam Morris <sam@robots.org.uk>, Jan Nieuwenhuizen <janneke-list@xs4all.nl>
Subject: Re: [PATCH] force load of lvm and raid before entering normal mode
	(Re: LVM on debian)
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 08 Jan 2008 16:06:16 -0000


--=-0r41fl8DBkMiK+PycHbJ
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable


On mar, 2008-01-08 at 16:21 +0100, Robert Millan wrote:
> On Tue, Jan 08, 2008 at 04:01:40PM +0100, Robert Millan wrote:
> >=20
> > It's a bit funny.  I tried to fix your problem, and at some point I rea=
lized
> > I was fixing something else.
>=20
> Ok, so I fixed lvm/raid handling in core.img (by grub-install).  This wil=
l help
> those who (unlike you) have their /boot under LVM or software RAID.
>=20
> Please could someone test?  (I'm CCing a few people who I heard have this
> problem)

Ok it works perfectly here after a grub-install "(hd0)"

I didn't test graphical console before, it's really slow but everythings
works now :-)

Thanks
--=20
Martin Braure de Calignon

--=-0r41fl8DBkMiK+PycHbJ
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Ceci est une partie de message
	=?ISO-8859-1?Q?num=E9riquement?= =?ISO-8859-1?Q?_sign=E9e?=

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQBHg59ycHEx8cor214RAjiNAKCkVVB6fEebLfhM8j0H4KB/eAbC3ACg9iqv
Wh9P67vVGx09lQk4XCOuH5k=
=lXTj
-----END PGP SIGNATURE-----

--=-0r41fl8DBkMiK+PycHbJ--




