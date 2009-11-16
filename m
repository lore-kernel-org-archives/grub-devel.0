Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NAAA2-0000aq-KA
	for mharc-grub-devel@gnu.org; Mon, 16 Nov 2009 17:35:02 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NAAA0-0000Zb-SS
	for grub-devel@gnu.org; Mon, 16 Nov 2009 17:35:00 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NAA9w-0000X9-3n
	for grub-devel@gnu.org; Mon, 16 Nov 2009 17:35:00 -0500
Received: from [199.232.76.173] (port=48159 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NAA9v-0000Wz-RV
	for grub-devel@gnu.org; Mon, 16 Nov 2009 17:34:55 -0500
Received: from flatline.sindominio.net ([82.144.4.26]:40149)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <jordi@gnu.org>) id 1NAA9v-0003JJ-91
	for grub-devel@gnu.org; Mon, 16 Nov 2009 17:34:55 -0500
Received: from localhost (localhost.localdomain [127.0.0.1])
	by flatline.sindominio.net (Postfix) with ESMTP id B41F626275E
	for <grub-devel@gnu.org>; Mon, 16 Nov 2009 23:34:53 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at sindominio.net
Received: from flatline.sindominio.net ([127.0.0.1])
	by localhost (flatline.sindominio.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id uElUZRIAnN6W for <grub-devel@gnu.org>;
	Mon, 16 Nov 2009 23:34:51 +0100 (CET)
Received: from nubol.oskuro.net (58.132.219.87.dynamic.jazztel.es
	[87.219.132.58])
	by flatline.sindominio.net (Postfix) with ESMTPA id E496C26271C
	for <grub-devel@gnu.org>; Mon, 16 Nov 2009 23:34:50 +0100 (CET)
Received: by nubol.oskuro.net (Postfix, from userid 1000)
	id 07BD63AE668; Mon, 16 Nov 2009 23:34:50 +0100 (CET)
Date: Mon, 16 Nov 2009 23:34:49 +0100
From: Jordi Mallach <jordi@gnu.org>
To: grub-devel@gnu.org
Message-ID: <20091116223449.GB21513@nubol.oskuro.net>
References: <20091115231355.GA11962@thorin> <20091115235909.GA12905@thorin>
	<20091116190956.GB19781@nubol.oskuro.net>
	<20091116195606.GA31886@thorin> <20091116202408.GA6077@thorin>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="tjCHc7DPkfUGtrlw"
Content-Disposition: inline
In-Reply-To: <20091116202408.GA6077@thorin>
Organization: SinDominio
X-Operating-System: Debian GNU/Linux sid (Linux 2.6.30-2-686 i686)
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: gettext in build system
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
X-List-Received-Date: Mon, 16 Nov 2009 22:35:01 -0000


--tjCHc7DPkfUGtrlw
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 16, 2009 at 09:24:08PM +0100, Robert Millan wrote:
> xgettext recognizes languages either by checking the file suffix or via
> explicit command-line option.  However 10_linux.in doesn't end in .sh and
> --language=3DShell in the generic xgettext call would break detection of C
> files.
>=20
> Is there a solution that doesn't involve renaming 10_linux.in nor maintai=
ning
> a separate list of files for Shell language?

We need to look at what tricks intltool uses for this, as GNOME translates
desktop files and other "unusual" files using .in files. Can't do that
right now though, I need to go to bed RSN.

Jordi
--=20
Jordi Mallach P=E9rez  --  Debian developer     http://www.debian.org/
jordi@sindominio.net     jordi@debian.org     http://www.sindominio.net/
GnuPG public key information available at http://oskuro.net/

--tjCHc7DPkfUGtrlw
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)

iEYEARECAAYFAksB04kACgkQJYSUupF6Il5nBQCfUxNdW7C0O6WHD8XV/7j3erud
vD8AniuZtGwYiT5Pvu2gkkNGkkR8BWZk
=NAKE
-----END PGP SIGNATURE-----

--tjCHc7DPkfUGtrlw--


