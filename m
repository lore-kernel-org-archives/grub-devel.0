Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M5Ndi-0001WL-QO
	for mharc-grub-devel@gnu.org; Sat, 16 May 2009 13:25:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M5Ndg-0001WE-PE
	for grub-devel@gnu.org; Sat, 16 May 2009 13:25:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M5NdZ-0001Vl-91
	for grub-devel@gnu.org; Sat, 16 May 2009 13:25:35 -0400
Received: from [199.232.76.173] (port=42221 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M5NdY-0001Vi-6t
	for grub-devel@gnu.org; Sat, 16 May 2009 13:25:28 -0400
Received: from ey-out-1920.google.com ([74.125.78.144]:3813)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1M5NdX-0005B3-GB
	for grub-devel@gnu.org; Sat, 16 May 2009 13:25:27 -0400
Received: by ey-out-1920.google.com with SMTP id 13so587075eye.24
	for <grub-devel@gnu.org>; Sat, 16 May 2009 10:25:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to
	:references:content-type:date:message-id:mime-version:x-mailer;
	bh=jfggDuH+iDIf/XhaAkF9z1zUecVADJuS2nDIPga6vdw=;
	b=vjj7wgi1zgUG4Q1rz9eDjmeyKYy2+fmrFeqngPRRaJkcrDbvNNs7J1Gx/UvAVEUBR/
	H1/PRKUI+sEQxb5s0EW7HPiLnwvL4DweheI4g4QcXmydhWG/rAtw+MUOuaz0cfKrOrWP
	kIFH+0DFu3uHYSvzldRa4/hnZrY+T7UOFpsj4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer;
	b=dUm5Qs02/0MSNWyc+4lNvgzy5QLU0XRzEEcQylDPT3Z33SaA7geiXkBeu59SSPN1VD
	FraNy0TP5Llc2TAsYpRYRtSWL/CTQHJbAP5vbtHY/jSB9AHYFABDV8nO5U++35eM1U79
	hnLoDzrn39pFmNomLu4fjRuPhK65hljzyYfgY=
Received: by 10.210.112.1 with SMTP id k1mr2385557ebc.41.1242494726554;
	Sat, 16 May 2009 10:25:26 -0700 (PDT)
Received: from ?192.168.1.104? (213.37.226.100.dyn.user.ono.com
	[213.37.226.100])
	by mx.google.com with ESMTPS id 28sm3405577eye.36.2009.05.16.10.25.24
	(version=SSLv3 cipher=RC4-MD5); Sat, 16 May 2009 10:25:25 -0700 (PDT)
From: Javier =?ISO-8859-1?Q?Mart=EDn?= <lordhabbit@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1242494549.3701.8.camel@fz.local>
References: <1242490995.3701.3.camel@fz.local>
	<d7ead6de0905160934y78a897e6oe36fec51f942c371@mail.gmail.com>
	<1242492751.3701.7.camel@fz.local> <1242494549.3701.8.camel@fz.local>
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature";
	boundary="=-sRDPNlMDaVl9dMqTgdAO"
Date: Sat, 16 May 2009 19:25:24 +0200
Message-Id: <1242494724.4711.1.camel@accesodirecto.casa>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.1 
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: can't compile r220 because of setjmp.S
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
X-List-Received-Date: Sat, 16 May 2009 17:25:36 -0000


--=-sRDPNlMDaVl9dMqTgdAO
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

El s=C3=A1b, 16-05-2009 a las 19:22 +0200, Felix Zielcke escribi=C3=B3:
> Am Samstag, den 16.05.2009, 18:52 +0200 schrieb Felix Zielcke:
>=20
> > As said on IRC, it seems like the -m32 was missing there, even though i=
t
> > should be set through the COMMON_CSFLAGS in i386-pc.rmk.
> > But that did the trick in i386.rmk:
> >=20
> > -setjmp_mod_CFLAGS =3D $(COMMON_CFLAGS)
> > +setjmp_mod_ASFLAGS =3D $(COMMON_ASFLAGS)
>=20
> Commited this change as Acked-by Vladimir on IRC.
You only changed it in i386. Given that a .S file is always "compiled"
by the assembler, shouldn't the change be applied to all other platforms
too?

--=20
-- Lazy, Oblivious, Recurrent Disaster -- Habbit

--=-sRDPNlMDaVl9dMqTgdAO
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Esto es una parte de mensaje firmado digitalmente

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iQIcBAABAgAGBQJKDvcAAAoJEKSl+Fbdeo72ATsP/2NbLRznMYxHV7yVBA2C6Nqk
wt7j0XIJK+XddEdzXmp6pH/xw5AqupjBge/qHzqjzzQFqYq5d45Fg08dSKxkVJmG
Bi+dcXNYeRKnxrLE8bW9tflMu8ZOasI0T+42TzxEQ6GwS8x8Xl9Rlo0s9j0N9wW0
zgMWrUYHr/yyCwAJnc7HV0d9vKsvpnUvLBBWV1R62LNvGwRnihZiz+yOmNocWLGf
oe3mBPbe6DWyftqnoGcTryZJIaF6fwM5ts78jrgFH/kXynFiz7J7F2rWJmLlykER
TcLaANwh4Vb2cm5hMqKAY0ku0HthiFy/neHrES4oZVD19gVRabQV4JhQ8f7TWmOr
kJ4eWdeR5GbKgatVFrCm0DdvjShjeoAPIqCByBAuJu1knrBA2nvXhEP1U1Q1Dbsw
l9MxzVDBs/suKcDpNcbOBZrg2sOrvjGvmZ9SPBw+ph/F97G/Rd4LGtzfKvt11vHz
uac8G34A9jVAuPtw4d2QFBUnt+N40qjR7VXzbhfrCGwnZ209E1IPTNgEPeNfjcFw
YtWV9hhnfu7CnLjLvZAanu7h4hOWeJ4XwF2yWaRsbiewh+F1lmZVBRRqVB9W6/4e
0nZVWsxNmZ9lyCeyKk/YrppN1hxyfve6aGpksEDi0DS3Vn4+TtaXy4TQ5stxWp3k
aCfZy3Na4R6j717t3SH7
=2JA/
-----END PGP SIGNATURE-----

--=-sRDPNlMDaVl9dMqTgdAO--



