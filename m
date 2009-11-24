Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ND0j0-0005s9-Mz
	for mharc-grub-devel@gnu.org; Tue, 24 Nov 2009 14:06:54 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ND0iy-0005qE-Q4
	for grub-devel@gnu.org; Tue, 24 Nov 2009 14:06:52 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ND0iy-0005pQ-87
	for grub-devel@gnu.org; Tue, 24 Nov 2009 14:06:52 -0500
Received: from [199.232.76.173] (port=55482 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ND0ix-0005pA-QL
	for grub-devel@gnu.org; Tue, 24 Nov 2009 14:06:51 -0500
Received: from gator297.hostgator.com ([74.53.228.114]:38984)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <colin@gibibit.com>) id 1ND0ix-0004AN-Bm
	for grub-devel@gnu.org; Tue, 24 Nov 2009 14:06:51 -0500
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=default; d=gibibit.com;
	h=Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:Mime-Version:Content-Type;
	b=SVcIDKkIcrlzZjRWOIul+FpdsZpa0tQ/4HRztNxxbrbZVOT4W2/8GvPFdzh2lXevuIWi/15ekUpx+wEps9ESokbwKlQfl4xsOlmIntFr55LE4BEMyZrOK4KTcXImqXxO;
Received: from spk.venturedesignservices.com ([65.61.115.34]:4268 helo=svelte)
	by gator297.hostgator.com with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.69) (envelope-from <colin@gibibit.com>)
	id 1ND0iv-0005Pr-Mp; Tue, 24 Nov 2009 13:06:49 -0600
Date: Tue, 24 Nov 2009 11:06:46 -0800
From: Colin D Bennett <colin@gibibit.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091124110646.42f051d6@svelte>
In-Reply-To: <20091124173555.GA32105@thorin>
References: <20091124121027.GA317@thorin>
	<a5d587fb0911240727v14777d94uc3cacb8b6528cc9@mail.gmail.com>
	<20091124173555.GA32105@thorin>
X-Mailer: Claws Mail 3.7.2 (GTK+ 2.18.3; x86_64-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/WUn8LZp_I4VlLZOxM6ySXYt";
	protocol="application/pgp-signature"
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - gator297.hostgator.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - gibibit.com
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: rmh@aybabtu.com
Subject: Re: fonts for gfxmenu, help needed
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
X-List-Received-Date: Tue, 24 Nov 2009 19:06:53 -0000

--Sig_/WUn8LZp_I4VlLZOxM6ySXYt
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

On Tue, 24 Nov 2009 18:35:55 +0100
Robert Millan <rmh@aybabtu.com> wrote:

> On Tue, Nov 24, 2009 at 04:27:13PM +0100, Michal Suchanek wrote:
> >=20
> > I suspect what you are asking is impossible.
> >=20
> > As far as I understand unifont is a single bitmap font in a single
> > pixel size and the tarball you sent contains multiple font faces in
> > multiple sizes.
>=20
> Any idea how were those fonts built, then?

I just took a bunch of fonts from my Gentoo Linux system and converted
them.  It is just a quick demonstration of how many types, sizes, and
styles of fonts can be used (e.g., small to huge; sans-serif,
monospaced, and serif; italic and normal; etc.).

> Why would I want to convert those fonts?  My goal is figuring out how
> to provide suitable font files out of the usual selection of free
> fonts that is provided by distributors.  So far I only know of
> unifont in this selection, but there's certainly more.  Can you help?

I think that true bitmap fonts will look much, much better than
converted outline fonts, but perhaps if we added an 8-bit alpha channel
to the font format and grub-mkfont could do anti-aliasing during the
conversion process; then I think we could make use of all the free
outline fonts (the Liberation font series?  I know there must be a
number of free fonts we can use.  Most won't support full Unicode
though, but by using font fallback we can search for glyphs missing
from the primary font in some language-specific fallback fonts).

Regards,
Colin

--Sig_/WUn8LZp_I4VlLZOxM6ySXYt
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iEYEARECAAYFAksMLsYACgkQokx8fzcGbYcw+wCeKtWJCy/RAkeLkdPya/g3q9nz
6sIAnAq2vqmIl0ScurUHMb7zwxaZfxf5
=enru
-----END PGP SIGNATURE-----

--Sig_/WUn8LZp_I4VlLZOxM6ySXYt--


