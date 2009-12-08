Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NI9LA-0001sZ-Up
	for mharc-grub-devel@gnu.org; Tue, 08 Dec 2009 18:19:32 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NI9L9-0001qO-Kp
	for grub-devel@gnu.org; Tue, 08 Dec 2009 18:19:31 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NI9L5-0001hW-3O
	for grub-devel@gnu.org; Tue, 08 Dec 2009 18:19:31 -0500
Received: from [199.232.76.173] (port=59368 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NI9L4-0001hL-Vl
	for grub-devel@gnu.org; Tue, 08 Dec 2009 18:19:27 -0500
Received: from flatline.sindominio.net ([82.144.4.26]:44208)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <jordi@gnu.org>) id 1NI9L4-0006Dc-E4
	for grub-devel@gnu.org; Tue, 08 Dec 2009 18:19:26 -0500
Received: from localhost (localhost.localdomain [127.0.0.1])
	by flatline.sindominio.net (Postfix) with ESMTP id 8E698348029
	for <grub-devel@gnu.org>; Wed,  9 Dec 2009 00:19:22 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at sindominio.net
Received: from flatline.sindominio.net ([127.0.0.1])
	by localhost (flatline.sindominio.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id gcM6T5AQ6NNw for <grub-devel@gnu.org>;
	Wed,  9 Dec 2009 00:19:13 +0100 (CET)
Received: from nubol.oskuro.net (119.108.221.87.dynamic.jazztel.es
	[87.221.108.119])
	by flatline.sindominio.net (Postfix) with ESMTPA id CF84334800A
	for <grub-devel@gnu.org>; Wed,  9 Dec 2009 00:19:12 +0100 (CET)
Received: by nubol.oskuro.net (Postfix, from userid 1000)
	id 64D433AE738; Wed,  9 Dec 2009 00:19:10 +0100 (CET)
Date: Wed, 9 Dec 2009 00:19:10 +0100
From: Jordi Mallach <jordi@gnu.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091208231909.GB3617@nubol.oskuro.net>
References: <20091206182533.GB15091@pina.cat>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="wq9mPyueHGvFACwf"
Content-Disposition: inline
In-Reply-To: <20091206182533.GB15091@pina.cat>
Organization: SinDominio
X-Operating-System: Debian GNU/Linux sid (Linux 2.6.31-1-686 i686)
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: gettext: commands/hdparm.c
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
X-List-Received-Date: Tue, 08 Dec 2009 23:19:31 -0000


--wq9mPyueHGvFACwf
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 06, 2009 at 06:25:33PM +0000, Carles Pina i Estany wrote:
>   grub_printf ("Model:    \"%.40s\"\n", le16_to_char (tmp, &idw[27], 40));
>   grub_printf ("Firmware: \"%.8s\"\n",  le16_to_char (tmp, &idw[23], 8));
>   grub_printf ("Serial:   \"%.20s\"\n", le16_to_char (tmp, &idw[10], 20));
>=20
> To have a proper alignment it needs to code something (dynamic "tab").
>=20
> I could change it to:
>   grub_printf (_("Model:\t\"%.40s\"\n"), le16_to_char (tmp, &idw[27], 40)=
);
>   grub_printf (_("Firmware:\t\"%.8s\"\n"),  le16_to_char (tmp, &idw[23], =
8));
>   grub_printf (_("Serial:\t\"%.20s\"\n"), le16_to_char (tmp, &idw[10], 20=
));

It's not unusual to see stuff like this, but again, a small percent of
translators will actually try to figure out if the string is correctly alig=
ned
or how many \t's they need to use (by manually calculating how the string w=
ill
look, by reading the source code, or using qemu).

If the alignment is just a cosmetic enhancement, dropping it could be a
reasonable option.

> Or just don't translate Model/Firmware/Serial (leave like it's now)

I think it should be translated.

--=20
Jordi Mallach P=E9rez  --  Debian developer     http://www.debian.org/
jordi@sindominio.net     jordi@debian.org     http://www.sindominio.net/
GnuPG public key information available at http://oskuro.net/

--wq9mPyueHGvFACwf
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)

iEYEARECAAYFAkse3u0ACgkQJYSUupF6Il7AMgCgkRai1rghFu5FSoSZvaLyBFoY
pH8AoOWb/g3zIIhYQCbBc3RuyoSLmzhB
=Pawx
-----END PGP SIGNATURE-----

--wq9mPyueHGvFACwf--


