Received: from list by monty-python.gnu.org with archive (Exim 4.30)
	id 1BH273-0006uf-L6
	for mharc-grub-devel@gnu.org; Fri, 23 Apr 2004 10:57:09 -0400
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.30)
	id 1BH26t-0006rA-7L
	for grub-devel@gnu.org; Fri, 23 Apr 2004 10:56:59 -0400
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.30)
	id 1BH26J-0006ga-L9
	for grub-devel@gnu.org; Fri, 23 Apr 2004 10:56:57 -0400
Received: from [62.21.238.74] (helo=pc-jeroen)
	by monty-python.gnu.org with esmtp (TLSv1:RC4-SHA:128) (Exim 4.30)
	id 1BH26G-0006dS-Sp
	for grub-devel@gnu.org; Fri, 23 Apr 2004 10:56:21 -0400
Received: from jeroen by pc-jeroen with local (Exim 4.31) id 1BH1UZ-0004V7-9N
	for grub-devel@gnu.org; Fri, 23 Apr 2004 16:17:23 +0200
Date: Fri, 23 Apr 2004 16:17:23 +0200
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20040423141723.GB17273@dekkers.cx>
References: <20040423034250.GA9407@cefala.org>
	<200404231342.10697.okuji@enbug.org>
	<20040423130130.GB18733@openbios.org>
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="LyciRD1jyfeSSjG0"
Content-Disposition: inline
In-Reply-To: <20040423130130.GB18733@openbios.org>
User-Agent: Mutt/1.5.5.1+cvs20040105i
From: Jeroen Dekkers <jeroen@dekkers.cx>
Subject: Re: creating a new driver
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://mail.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 23 Apr 2004 14:57:01 -0000


--LyciRD1jyfeSSjG0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Apr 23, 2004 at 03:01:30PM +0200, Stefan Reinauer wrote:
> * Yoshinori K. Okuji <okuji@enbug.org> [040423 13:42]:
> > On Friday 23 April 2004 05:42, nwerneck@cefala.org wrote:
> > > If I adapt a Linux driver for an ethernet card to Etherboot?s
> > > specifications, how easy is it to make it work with GRUB?  I have 8
> > > machines with ASUS a7n8x-e mainboards, and I?m willing to try the
> > > challange...
> >=20
> > GRUB 2 does not have network support yet, so I'm sure that it would be=
=20
> > hard work.
>=20
> Has there been any discussion with the development folks of other bootloa=
ders?
> It'd sure enough make sense to coordinate such things with etherboot
> and/or filo to prevent duplicate work being done.

I would sure like to cooperate.
=20
> I've been reusing the grub filesystem drivers in OpenBIOS and I was
> really happy that it was so easy to get a vfs together to include those
> without changes.
>=20
> I've started cleaning them up to be both 64bit and big-endian clean, but
> there's some places left that need further fixing. If grub2 aims at
> being more than an x86-only project, it would make sense to include
> these fixes in grub2 as well. Also the grub filesystem driver interface=
=20
> could use some cleanup to make it even simpler. Really rewriting things
> from scratch would be overkill though..

I just want to point out that grub2 is a total rewrite and should be
64-bit and big-endian clean.

--=20
Jeroen Dekkers

--LyciRD1jyfeSSjG0
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.4 (GNU/Linux)

iD8DBQFAiSVzi0rEgawecV4RAjr7AJ497+odjIYsemR1QHprx8kElZz+2gCeLFOs
OF59aofF11h9bE7lpSMbi+U=
=ZsJO
-----END PGP SIGNATURE-----

--LyciRD1jyfeSSjG0--


