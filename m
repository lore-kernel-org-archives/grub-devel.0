Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NA6yA-0004fd-J7
	for mharc-grub-devel@gnu.org; Mon, 16 Nov 2009 14:10:34 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NA6y9-0004f5-5E
	for grub-devel@gnu.org; Mon, 16 Nov 2009 14:10:33 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NA6y4-0004ci-4W
	for grub-devel@gnu.org; Mon, 16 Nov 2009 14:10:32 -0500
Received: from [199.232.76.173] (port=54160 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NA6y4-0004ce-0D
	for grub-devel@gnu.org; Mon, 16 Nov 2009 14:10:28 -0500
Received: from flatline.sindominio.net ([82.144.4.26]:37687)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <jordi@gnu.org>) id 1NA6y0-0006az-Ug
	for grub-devel@gnu.org; Mon, 16 Nov 2009 14:10:27 -0500
Received: from localhost (localhost.localdomain [127.0.0.1])
	by flatline.sindominio.net (Postfix) with ESMTP id 9C36A26287B
	for <grub-devel@gnu.org>; Mon, 16 Nov 2009 20:10:17 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at sindominio.net
Received: from flatline.sindominio.net ([127.0.0.1])
	by localhost (flatline.sindominio.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id Yp7-Gpxge-9s for <grub-devel@gnu.org>;
	Mon, 16 Nov 2009 20:10:14 +0100 (CET)
Received: from nubol.oskuro.net (143.132.219.87.dynamic.jazztel.es
	[87.219.132.143])
	by flatline.sindominio.net (Postfix) with ESMTPA id CC4AC262879
	for <grub-devel@gnu.org>; Mon, 16 Nov 2009 20:10:14 +0100 (CET)
Received: by nubol.oskuro.net (Postfix, from userid 1000)
	id F09BF3AE668; Mon, 16 Nov 2009 20:09:56 +0100 (CET)
Date: Mon, 16 Nov 2009 20:09:56 +0100
From: Jordi Mallach <jordi@gnu.org>
To: grub-devel@gnu.org
Message-ID: <20091116190956.GB19781@nubol.oskuro.net>
References: <20091115231355.GA11962@thorin>
 <20091115235909.GA12905@thorin>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="jq0ap7NbKX2Kqbes"
Content-Disposition: inline
In-Reply-To: <20091115235909.GA12905@thorin>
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
X-List-Received-Date: Mon, 16 Nov 2009 19:10:33 -0000


--jq0ap7NbKX2Kqbes
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi Robert,

Please excuse the total lack of input on this issue, I've been really
busy the last few weekends.

On Mon, Nov 16, 2009 at 12:59:09AM +0100, Robert Millan wrote:
> On Mon, Nov 16, 2009 at 12:13:55AM +0100, Robert Millan wrote:
> > +po/messages.pot: po/POTFILES
> > +	xgettext --from-code=3Dutf-8 --keyword=3D_ -f $< -o $@
> > +
> > +po/*.po: po/messages.pot
> > +	msgmerge -U $@ po/messages.pot
> > +
> > +po/%.mo: po/%.po
> > +	$(MKDIR_P) $$(dirname $@)
> > +	msgfmt -c --statistics -o $@ $^
>=20
> Obvious missing thing is that these should be autoconffed.

Also, as something merely cosmetic, messages.pot could be $(PACKAGE).pot,
which is more common.

> > +#define _(str) gettext(str)
> And I'm not sure if this is the right place to define _.  Isn't there
> a system-wide definition?

This, and others, sometimes go in a common .h to avoid duplication. Many
grub utilities are going to add this kind of stuff.

> > +  textdomain ("grub");
> What's the usual way to handle this?  TEXTDOMAIN macro?

As Colin said, $PACKAGE is common.
I haven't tested this patch yet, but I'm not sure if a bindtextdomain()
call is needed here too.

The rest looks good, given there's no automake.

Jordi
--=20
Jordi Mallach P=E9rez  --  Debian developer     http://www.debian.org/
jordi@sindominio.net     jordi@debian.org     http://www.sindominio.net/
GnuPG public key information available at http://oskuro.net/

--jq0ap7NbKX2Kqbes
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)

iEYEARECAAYFAksBo4QACgkQJYSUupF6Il4zwQCfW4v2vt/IalRseWPG5o5ZsbZF
144AoMlaJx6IrjCby62655BEXXWTBm2+
=8XO3
-----END PGP SIGNATURE-----

--jq0ap7NbKX2Kqbes--


