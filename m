Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LETBK-0000gR-1l
	for mharc-grub-devel@gnu.org; Sun, 21 Dec 2008 13:37:38 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LETBH-0000g8-MP
	for grub-devel@gnu.org; Sun, 21 Dec 2008 13:37:35 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LETBE-0000fo-47
	for grub-devel@gnu.org; Sun, 21 Dec 2008 13:37:34 -0500
Received: from [199.232.76.173] (port=34092 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LETBE-0000fe-0N
	for grub-devel@gnu.org; Sun, 21 Dec 2008 13:37:32 -0500
Received: from flatline.sindominio.net ([82.144.4.26]:60214)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <jordi@gnu.org>) id 1LETBD-0002Iy-CS
	for grub-devel@gnu.org; Sun, 21 Dec 2008 13:37:31 -0500
Received: from localhost (localhost.localdomain [127.0.0.1])
	by flatline.sindominio.net (Postfix) with ESMTP id DABDDA18B4F5
	for <grub-devel@gnu.org>; Sun, 21 Dec 2008 19:37:28 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at sindominio.net
Received: from flatline.sindominio.net ([127.0.0.1])
	by localhost (flatline.sindominio.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id ahsN2mLneDCA for <grub-devel@gnu.org>;
	Sun, 21 Dec 2008 19:37:28 +0100 (CET)
Received: from nubol.oskuro.net (unknown [85.52.167.17])
	by flatline.sindominio.net (Postfix) with ESMTP id 7F093A17871F
	for <grub-devel@gnu.org>; Sun, 21 Dec 2008 19:37:28 +0100 (CET)
Received: by nubol.oskuro.net (Postfix, from userid 1000)
	id 194533AFAC3; Sun, 21 Dec 2008 19:37:26 +0100 (CET)
Date: Sun, 21 Dec 2008 19:37:26 +0100
From: Jordi Mallach <jordi@gnu.org>
To: grub-devel@gnu.org
Message-ID: <20081221183726.GA18839@nubol.oskuro.net>
References: <20081219000019.GA12448@nubol.oskuro.net>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="6c2NcOVqGQ03X4Wi"
Content-Disposition: inline
In-Reply-To: <20081219000019.GA12448@nubol.oskuro.net>
Organization: SinDominio
X-Operating-System: Debian GNU/Linux sid (Linux 2.6.26-1-686 i686)
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: State of GRUB on PowerPC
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
X-List-Received-Date: Sun, 21 Dec 2008 18:37:36 -0000


--6c2NcOVqGQ03X4Wi
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hello,

Just a little correction, I was really tired when I wrote this down the
other day:

On Fri, Dec 19, 2008 at 01:00:19AM +0100, Jordi Mallach wrote:
> On the command-line, I copied the "search --fs-uuid --set" line from my
> grub.cfg, and
> 1) it printed "no such device" and errored out ($?=3D12,
> GRUB_ERR_UNKNOWN_DEVICE)
> 2) set my root variable to (second-boot).
>=20
> Our guess is that this second-boot device has the same uuid as hd or hd,3
> and that makes search fail or whatever.
>=20
> if I do "ls", I get hd + its partitions, ide0, ide1, first-boot and
> second-boot. `ls (first-boot)` gives:
> Device first-boot: partition table
> and `ls (first-boot)/` gives the "unknown filesystem" error.

So, what the search command sets my root variable to is "first-boot",
not second boot.

The search command does print a "no such device" message, but our guess is
that it's caused by search trying to look into second-boot.

Thanks,
Jordi
--=20
Jordi Mallach P=E9rez  --  Debian developer     http://www.debian.org/
jordi@sindominio.net     jordi@debian.org     http://www.sindominio.net/
GnuPG public key information available at http://oskuro.net/

--6c2NcOVqGQ03X4Wi
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iEYEARECAAYFAklOjOYACgkQJYSUupF6Il5gsQCgvlpa6xfVwqUsAAF9Yman/vkb
ockAoIuSISUDUmsgNQi+avl6Z9jzw1Po
=wYgi
-----END PGP SIGNATURE-----

--6c2NcOVqGQ03X4Wi--


