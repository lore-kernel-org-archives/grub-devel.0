Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LWrOA-0006yr-Uo
	for mharc-grub-devel@gnu.org; Tue, 10 Feb 2009 07:06:55 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LWrOA-0006yN-8P
	for grub-devel@gnu.org; Tue, 10 Feb 2009 07:06:54 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LWrO8-0006xb-2a
	for grub-devel@gnu.org; Tue, 10 Feb 2009 07:06:53 -0500
Received: from [199.232.76.173] (port=55605 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LWrO7-0006xY-TI
	for grub-devel@gnu.org; Tue, 10 Feb 2009 07:06:51 -0500
Received: from flatline.sindominio.net ([82.144.4.26]:41562)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <jordi@gnu.org>) id 1LWrO5-0007P0-LC
	for grub-devel@gnu.org; Tue, 10 Feb 2009 07:06:51 -0500
Received: from localhost (localhost.localdomain [127.0.0.1])
	by flatline.sindominio.net (Postfix) with ESMTP id 7CE92A1786FB
	for <grub-devel@gnu.org>; Tue, 10 Feb 2009 13:06:44 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at sindominio.net
Received: from flatline.sindominio.net ([127.0.0.1])
	by localhost (flatline.sindominio.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id TrP4t4CXeKp1 for <grub-devel@gnu.org>;
	Tue, 10 Feb 2009 13:06:44 +0100 (CET)
Received: from nubol.oskuro.net (unknown [85.52.167.17])
	by flatline.sindominio.net (Postfix) with ESMTP id 924C1A1786F6
	for <grub-devel@gnu.org>; Tue, 10 Feb 2009 13:06:43 +0100 (CET)
Received: by nubol.oskuro.net (Postfix, from userid 1000)
	id CFA3D3AE763; Tue, 10 Feb 2009 13:06:35 +0100 (CET)
Date: Tue, 10 Feb 2009 13:06:35 +0100
From: Jordi Mallach <jordi@gnu.org>
To: grub-devel@gnu.org
Message-ID: <20090210120635.GA16718@nubol.oskuro.net>
References: <1233040781.5108.98.camel@thor.local> <20090207194859.GC988@thorin>
	<20090207233836.1yh2s7te1ccgo0wc-cebfxv@webmail.spamcop.net>
	<1234259695.5081.680.camel@thor.local>
	<20090210105018.GA16255@nubol.oskuro.net>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="WIyZ46R2i8wDzkSu"
Content-Disposition: inline
In-Reply-To: <20090210105018.GA16255@nubol.oskuro.net>
Organization: SinDominio
X-Operating-System: Debian GNU/Linux sid (Linux 2.6.26-1-686 i686)
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: hfs patch (Re: State of GRUB on PowerPC)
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
X-List-Received-Date: Tue, 10 Feb 2009 12:06:54 -0000


--WIyZ46R2i8wDzkSu
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Feb 10, 2009 at 11:50:18AM +0100, Jordi Mallach wrote:
> > BTW, let me point out again that this table including comment is a
> > verbatim copy from the Linux kernel fs/hfs/string.c . Sorry if I didn't
> > make this clear enough in my original post.
> Ugh, welcome our GPLv3 party. v2 members not invited. :/
> Thanks for working on this, Michel!

Aparently hfsutils is GPLv2+ and might have a similar blob that we
can use.

--=20
Jordi Mallach P=E9rez  --  Debian developer     http://www.debian.org/
jordi@sindominio.net     jordi@debian.org     http://www.sindominio.net/
GnuPG public key information available at http://oskuro.net/

--WIyZ46R2i8wDzkSu
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iEYEARECAAYFAkmRbcsACgkQJYSUupF6Il459wCgonk7wzliaH41krgmNNQrQI4z
3ycAnj0jndR1d9ckR4ew+gE37fG2j3lj
=RY9k
-----END PGP SIGNATURE-----

--WIyZ46R2i8wDzkSu--


