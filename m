Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JCGyz-0007O0-6l
	for mharc-grub-devel@gnu.org; Tue, 08 Jan 2008 11:07:17 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JCGyw-0007M5-R8
	for grub-devel@gnu.org; Tue, 08 Jan 2008 11:07:14 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JCGyv-0007Jy-1n
	for grub-devel@gnu.org; Tue, 08 Jan 2008 11:07:14 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JCGyu-0007Ji-Jq
	for grub-devel@gnu.org; Tue, 08 Jan 2008 11:07:12 -0500
Received: from smtp20.orange.fr ([80.12.242.26])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <braurede@free.fr>) id 1JCGyu-0005Ol-5x
	for grub-devel@gnu.org; Tue, 08 Jan 2008 11:07:12 -0500
Received: from me-wanadoo.net (localhost [127.0.0.1])
	by mwinf2006.orange.fr (SMTP Server) with ESMTP id AE9EC1C00081
	for <grub-devel@gnu.org>; Tue,  8 Jan 2008 17:07:11 +0100 (CET)
Received: from [192.168.0.21] (ABordeaux-158-1-22-189.w90-55.abo.wanadoo.fr
	[90.55.77.189])
	by mwinf2006.orange.fr (SMTP Server) with ESMTP id 3DFD31C00056
	for <grub-devel@gnu.org>; Tue,  8 Jan 2008 17:07:11 +0100 (CET)
X-ME-UUID: 20080108160711254.3DFD31C00056@mwinf2006.orange.fr
From: Martin Braure de Calignon <braurede@free.fr>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080108150140.GA470@thorin>
References: <1199736618.7025.9.camel@localhost.localdomain>
	<20080107220751.GB23660@thorin>
	<1199745077.7025.38.camel@localhost.localdomain>
	<20080108092431.GB4044@thorin>
	<1199787703.7671.18.camel@localhost.localdomain>
	<20080108121314.GC4270@thorin>
	<1199797210.7601.3.camel@localhost.localdomain>
	<ca0f59980801080506q4ee27717vbd44ecc23dbe7227@mail.gmail.com>
	<ca0f59980801080511qa2de925x6844e84e7d1504d1@mail.gmail.com>
	<1199798453.7601.17.camel@localhost.localdomain>
	<20080108150140.GA470@thorin>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-YYXIbla3nM3eRXSw8dCR"
Date: Tue, 08 Jan 2008 17:07:10 +0100
Message-Id: <1199808430.7970.2.camel@localhost.localdomain>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.2 
X-detected-kernel: by monty-python.gnu.org: Linux 2.4-2.6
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
X-List-Received-Date: Tue, 08 Jan 2008 16:07:15 -0000


--=-YYXIbla3nM3eRXSw8dCR
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable


On mar, 2008-01-08 at 16:01 +0100, Robert Millan wrote:
> On Tue, Jan 08, 2008 at 02:20:53PM +0100, Martin Braure de Calignon wrote=
:
> >=20
> > On mar, 2008-01-08 at 21:11 +0800, Bean wrote:
> > > I think the most likely command to cause the error is
> > >=20
> > > font (mainvg-usr)/share/grub/unicode.pff
> > > or
> > > terminal gfxterm
> >=20
> > I think 'font' line can't work because font are on my /usr, and /usr is
> > LVM and lvm module is not loaded... But I though grub2 know how to deal=
s
> > with it.
>=20
> It's a bit funny.  I tried to fix your problem, and at some point I reali=
zed
> I was fixing something else.  Then got back at your problem, and turned o=
ut
> we just need to force load of "lvm" and "raid" before entering normal mod=
e.
>=20
> Please try attached patch and report (note: this is unrelated to the pars=
er
> error Bean fixed;  the parser error simply makes the real problem in your
> setup go away unnoticed).

my previous post was for this patch testing
--=20
Martin Braure de Calignon

--=-YYXIbla3nM3eRXSw8dCR
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Ceci est une partie de message
	=?ISO-8859-1?Q?num=E9riquement?= =?ISO-8859-1?Q?_sign=E9e?=

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQBHg5+ucHEx8cor214RAhaYAKDMeV7L5BwsqkXXKTOBzHe7xvxeEACfVjyg
Xy8gTNsKU418ATu0HGdjZCw=
=MYsC
-----END PGP SIGNATURE-----

--=-YYXIbla3nM3eRXSw8dCR--




