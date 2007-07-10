Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I8LM5-0005T4-6I
	for mharc-grub-devel@gnu.org; Tue, 10 Jul 2007 15:26:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I8LM3-0005RM-QK
	for grub-devel@gnu.org; Tue, 10 Jul 2007 15:26:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I8LM2-0005RA-G4
	for grub-devel@gnu.org; Tue, 10 Jul 2007 15:26:35 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I8LM2-0005R7-9G
	for grub-devel@gnu.org; Tue, 10 Jul 2007 15:26:34 -0400
Received: from flatline.sindominio.net ([82.144.4.26])
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <jordi@gnu.org>) id 1I8LM1-000098-LN
	for grub-devel@gnu.org; Tue, 10 Jul 2007 15:26:34 -0400
Received: from localhost (localhost.localdomain [127.0.0.1])
	by flatline.sindominio.net (Postfix) with ESMTP id 3AF38A0A3931
	for <grub-devel@gnu.org>; Tue, 10 Jul 2007 21:26:32 +0200 (CEST)
X-Virus-Scanned: Debian amavisd-new at sindominio.net
Received: from flatline.sindominio.net ([127.0.0.1])
	by localhost (flatline.sindominio.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id fNGgFM+Wncol for <grub-devel@gnu.org>;
	Tue, 10 Jul 2007 21:26:28 +0200 (CEST)
Received: from nubol.oskuro.net (17.pool85-52-167.static.orange.es
	[85.52.167.17])
	by flatline.sindominio.net (Postfix) with ESMTP id D0C82A0A2C97
	for <grub-devel@gnu.org>; Tue, 10 Jul 2007 21:26:28 +0200 (CEST)
Received: by nubol.oskuro.net (Postfix, from userid 1000)
	id D44D270A747; Tue, 10 Jul 2007 21:26:27 +0200 (CEST)
Date: Tue, 10 Jul 2007 21:26:27 +0200
From: Jordi Mallach <jordi@gnu.org>
To: grub-devel@gnu.org
Message-ID: <20070710192627.GA21168@nubol.oskuro.net>
References: <1183565937.7721.41.camel@diesel>
	<20070710100444.GA5222@sahara.iti.upv.es>
	<20070710141052.GB8909@aragorn>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="6c2NcOVqGQ03X4Wi"
Content-Disposition: inline
In-Reply-To: <20070710141052.GB8909@aragorn>
Organization: SinDominio
X-Operating-System: Debian GNU/Linux sid (Linux 2.6.21-1-k7 i686)
User-Agent: Mutt/1.5.16 (2007-06-11)
X-detected-kernel: Linux 2.6 (newer, 3)
Subject: Re: OF disk naming scheme (Re: another regression on Efika)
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
X-List-Received-Date: Tue, 10 Jul 2007 19:26:36 -0000


--6c2NcOVqGQ03X4Wi
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Jul 10, 2007 at 04:10:52PM +0200, Robert Millan wrote:
> What naming/numbering scheme does this follow when you add more disks?

hd, hd1, hd2. Luckily Mozillion has Firewire disks.

--=20
Jordi Mallach P=E9rez  --  Debian developer     http://www.debian.org/
jordi@sindominio.net     jordi@debian.org     http://www.sindominio.net/
GnuPG public key information available at http://oskuro.net/

--6c2NcOVqGQ03X4Wi
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQFGk91jJYSUupF6Il4RApwmAJ4wepfj7r3rPcE3SAaGDzS2lE1/4gCgljmF
hCxRWG3cZPsNJNwOyvw5Bag=
=suUN
-----END PGP SIGNATURE-----

--6c2NcOVqGQ03X4Wi--


