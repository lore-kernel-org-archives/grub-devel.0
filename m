Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MJ3Ve-00071x-CT
	for mharc-grub-devel@gnu.org; Tue, 23 Jun 2009 06:45:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MJ3Va-00071A-Fq
	for grub-devel@gnu.org; Tue, 23 Jun 2009 06:45:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MJ3VV-0006zk-NK
	for grub-devel@gnu.org; Tue, 23 Jun 2009 06:45:45 -0400
Received: from [199.232.76.173] (port=45501 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MJ3VU-0006z7-IT
	for grub-devel@gnu.org; Tue, 23 Jun 2009 06:45:40 -0400
Received: from mail-ew0-f220.google.com ([209.85.219.220]:43669)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1MJ3VU-0005n2-0M
	for grub-devel@gnu.org; Tue, 23 Jun 2009 06:45:40 -0400
Received: by ewy20 with SMTP id 20so2259017ewy.42
	for <grub-devel@gnu.org>; Tue, 23 Jun 2009 03:45:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to
	:references:content-type:date:message-id:mime-version:x-mailer;
	bh=oY6SuKU5vPMbWyvGbaPQH0VBHHpx2WgQ5FRNoJ7kaK4=;
	b=v+pXHs9IYbThfrKmIZ8gGCxlSZZVDa6kDp28zk7NB2vio5lI8L4V4HK0JJWUZ2dY3c
	dP+bwYVWM7K+ScyWt9uvhDz14AFwVnWOn9A6j0ud5ZXTZ72mKzyqKPBiBRTzq1volbs2
	8+COnw2rShsOAMFbWTFfxrugctYOZDK04ovDY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer;
	b=kOG034q9RfkgA4ZR3ZYbj/cpP/lWLwo7Dd4M6L6suPVKc2jm0P2HgTaVPlnwj96D0G
	CVpwVKG352xuQQ5ZKEBaEthQa6PaEeu57nlwfpaaRp790z+bN2R8b/GWs6ar16V/i9sf
	yw74H3mYW3LvKSGCULxEamW0Gt34REbX8kM+Q=
Received: by 10.210.35.5 with SMTP id i5mr6402642ebi.53.1245753938703;
	Tue, 23 Jun 2009 03:45:38 -0700 (PDT)
Received: from ?192.168.1.100? (89.141.11.145.dyn.user.ono.com [89.141.11.145])
	by mx.google.com with ESMTPS id 10sm7691eyz.1.2009.06.23.03.45.36
	(version=SSLv3 cipher=RC4-MD5); Tue, 23 Jun 2009 03:45:38 -0700 (PDT)
From: Javier =?ISO-8859-1?Q?Mart=EDn?= <lordhabbit@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20090623100545.GB26846@nubol.oskuro.net>
References: <20090619103747.GC19777@thorin>
	<d7ead6de0906190342n67921dffx9f98b082f73145de@mail.gmail.com>
	<20090621110757.GB27710@thorin> <20090621172236.GA23270@pina.cat>
	<20090621184230.GA21495@thorin> <1245611699.4250.19.camel@mj>
	<20090621210914.GB30440@pina.cat> <20090621211808.GA26117@thorin>
	<20090622190318.GA24608@nubol.oskuro.net>
	<1245699737.5522.10.camel@accesodirecto.casa>
	<20090623100545.GB26846@nubol.oskuro.net>
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature";
	boundary="=-zdPWo1Bbh7ldoy39mNen"
Date: Tue, 23 Jun 2009 12:45:39 +0200
Message-Id: <1245753939.4663.13.camel@accesodirecto.casa>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.1 
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Fw: gettext support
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
X-List-Received-Date: Tue, 23 Jun 2009 10:45:47 -0000


--=-zdPWo1Bbh7ldoy39mNen
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

El mar, 23-06-2009 a las 12:05 +0200, Jordi Mallach escribi=C3=B3:
> On Mon, Jun 22, 2009 at 09:42:17PM +0200, Javier Mart=C3=ADn wrote:
> > > msgid "Use the %C and %C keys to select which entry is highlighted."
> > > msgid "Press enter to boot the selected OS, 'e' to edit the"
> > > msgid "commands before booting or 'c' for a command-line."
> > Actually, the first string could stand on its own just fine, but the
> > second and the third should be joined.
>=20
> I don't agree. This is part of a full paragraph, and the ideal string wou=
ld
> be just one. It's a mere coincidence that the first example msgid I wrote
> ends on a full stop. A translation would possibly span to two lines, and
> then you would have a problem, with the first "single" line taking one
> complete line and possibly just a few columns of the second, but you woul=
dn't
> be able to add more to the second line, as the msgid ended there.
Why not? A msgid does not necessarily mean a \n, you can printf("%s %s",
_("first"), _("second")) just OK without an intervening line break. In
this particular case the gettext "directives" [0] don't tell us either
to merge or split: the two sentences are related, yes, but are perfectly
translatable on their own as their particular meaning does not depend on
one another. I guess it's a design decision.

> Well, s/Utilize/Utilice/
> s/Enter/Intro/
>=20
>  ;)
Heh... This is cruel and unusual punishment, I'm in exams (rocket
science, literally) and too stressed to be able to use my own native
language properly. Nevertheless, if you want to be a purist, you might
want to s/Enter/Entrar/ or even s/Enter/Retorno de carro/. ;P

--=20
-- Lazy, Oblivious, Recurrent Disaster -- Habbit

[0] -
http://www.gnu.org/software/gettext/manual/gettext.html#Preparing-Strings

--=-zdPWo1Bbh7ldoy39mNen
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Esto es una parte de mensaje firmado digitalmente

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iQIcBAABAgAGBQJKQLJNAAoJEKSl+Fbdeo72W+0QAKfupu5poad9r1Jaubnex99b
DVeCNjs8oBmqw0Rbc1oV8cRPFZvdb4jzQ7bdYcTUL1ploVRQxTOP7iy/kbg03xVh
u2c2vNkvIYG5gPu9i4W06Z5wC2wQIsApmdshayfbX75iVuya4eJ/lj1s6qykWP4e
Y4GeH3C9nWKj27R02vdnV9C6lWmCh+dO6abqTezIrWbVv1bZobEXrAcqGgy2hJ8Y
LtGWnzUqBtY8qamt03y4nHuexybDcEkJOZ2QfshoQwYcWsOxyFWXm95HzmMSWb5h
ve9r0QedOYV8JogfvlCzDNo7oUhp/qvMlHHX1llWJEGXOy2rjfiBp2LopV+eYTvK
KgBgCVCcYk1k30d0NyQVB/Rk8kYCzAD9oiz9E+6RIVZoqvK4xbwUONPkW7+0Lcei
906e/menNMG5xhjE62D6JlTDyHLihKy0tR4K0tsTfuC98FdpI8uVww49qOyx0/Hr
vDL/jAVKYS5nFFadwz3p1RvH+mEGB0zq6NdyDqWAqpUdPogpQF3aR3Codgha00wE
GvovgSpuaFf4xd1XQlwaFVIiElC/DlXw140flGqakt1Gu+9eL2ctJ7YQF1Q/oSFm
6A+XVpwwL55p14ser5EWLxRrsnd2Eoh+yd+nOfKdRWpLW2RXf+Cl/BTG9x3HROWK
YeeEIHb6Ge1P4C2m978w
=Xq/s
-----END PGP SIGNATURE-----

--=-zdPWo1Bbh7ldoy39mNen--



