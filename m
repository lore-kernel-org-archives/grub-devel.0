Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NHdZr-0001Gh-P1
	for mharc-grub-devel@gnu.org; Mon, 07 Dec 2009 08:24:35 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NHdZp-0001D3-29
	for grub-devel@gnu.org; Mon, 07 Dec 2009 08:24:33 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NHdZk-00015l-41
	for grub-devel@gnu.org; Mon, 07 Dec 2009 08:24:32 -0500
Received: from [199.232.76.173] (port=58056 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NHdZj-00015b-Un
	for grub-devel@gnu.org; Mon, 07 Dec 2009 08:24:28 -0500
Received: from flatline.sindominio.net ([82.144.4.26]:34738)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <jordi@gnu.org>) id 1NHdZj-0004u4-Ji
	for grub-devel@gnu.org; Mon, 07 Dec 2009 08:24:28 -0500
Received: from localhost (localhost.localdomain [127.0.0.1])
	by flatline.sindominio.net (Postfix) with ESMTP id 3D4EA262823
	for <grub-devel@gnu.org>; Mon,  7 Dec 2009 14:24:22 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at sindominio.net
Received: from flatline.sindominio.net ([127.0.0.1])
	by localhost (flatline.sindominio.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id vpc28mol3jqw for <grub-devel@gnu.org>;
	Mon,  7 Dec 2009 14:24:15 +0100 (CET)
Received: from nubol.oskuro.net (119.108.221.87.dynamic.jazztel.es
	[87.221.108.119])
	by flatline.sindominio.net (Postfix) with ESMTPA id 82E042627AF
	for <grub-devel@gnu.org>; Mon,  7 Dec 2009 14:24:15 +0100 (CET)
Received: by nubol.oskuro.net (Postfix, from userid 1000)
	id 27C953AE813; Mon,  7 Dec 2009 14:24:13 +0100 (CET)
Date: Mon, 7 Dec 2009 14:24:13 +0100
From: Jordi Mallach <jordi@gnu.org>
To: grub-devel@gnu.org
Message-ID: <20091207132412.GA4991@nubol.oskuro.net>
References: <20091205193102.GA25867@pina.cat> <20091205202423.GB32638@thorin>
	<20091205204324.GA7066@pina.cat> <20091206002810.GA12045@pina.cat>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="6c2NcOVqGQ03X4Wi"
Content-Disposition: inline
In-Reply-To: <20091206002810.GA12045@pina.cat>
Organization: SinDominio
X-Operating-System: Debian GNU/Linux sid (Linux 2.6.31-1-686 i686)
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: gettext: normal/*
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 07 Dec 2009 13:24:33 -0000


--6c2NcOVqGQ03X4Wi
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 06, 2009 at 12:28:11AM +0000, Carles Pina i Estany wrote:
> Is it fine to have a translatable string ended with a space? I think
> that it's fine (same case than \n, even thought in this case msgfmt is
> not warning).

In my experience as a translator and as a i18n coordinator, I know that
due to the fact msgfmt does not warn about the lack of the trailing space,
it's very easy for translators to miss it and end up with a translated
string that lacks it.

IME, if it's not difficult to get rid of it, it better to do it for safety,
because it's a common translator mistake.

--=20
Jordi Mallach P=E9rez  --  Debian developer     http://www.debian.org/
jordi@sindominio.net     jordi@debian.org     http://www.sindominio.net/
GnuPG public key information available at http://oskuro.net/

--6c2NcOVqGQ03X4Wi
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)

iEYEARECAAYFAksdAfwACgkQJYSUupF6Il4SxACgxz7KzV5zndRdkPnGjWSJ+n0c
14sAoO4sRSs9V+zrwx3etLlzQRHuZizj
=T2f4
-----END PGP SIGNATURE-----

--6c2NcOVqGQ03X4Wi--


