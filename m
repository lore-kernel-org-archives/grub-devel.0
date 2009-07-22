Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MTg9N-0001Do-M1
	for mharc-grub-devel@gnu.org; Wed, 22 Jul 2009 14:02:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MTg9L-0001Cv-Sw
	for grub-devel@gnu.org; Wed, 22 Jul 2009 14:02:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MTg9H-00019D-4U
	for grub-devel@gnu.org; Wed, 22 Jul 2009 14:02:43 -0400
Received: from [199.232.76.173] (port=49115 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MTg9H-000197-0z
	for grub-devel@gnu.org; Wed, 22 Jul 2009 14:02:39 -0400
Received: from mail-bw0-f223.google.com ([209.85.218.223]:58959)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1MTg9G-00014F-AP
	for grub-devel@gnu.org; Wed, 22 Jul 2009 14:02:38 -0400
Received: by bwz23 with SMTP id 23so301858bwz.42
	for <grub-devel@gnu.org>; Wed, 22 Jul 2009 11:02:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to
	:references:content-type:date:message-id:mime-version:x-mailer;
	bh=dyEXnLMJTWX0vtROwZBlG/sHDUdd1I9rhhZSEKo6u7E=;
	b=VP/nnc5g8pXdhfnNDt+R/N8QrlG9CzKgoNpJiQd1nKwionu9BrEdBjnRevlmeENNAD
	Rt4PIuVXdLzMMsTEWsxZwcvbUC1vcxnoWkungHRSRt6Jcgy3DSGBXNSwFekZoKEoq6y0
	7dEPDOR6TNy4c/+NNnCb8gQ6U9dYbQ1LwHqOM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer;
	b=vEhRtc2Hw1O/G0AhcYnMIXGYMkTF4o+qUErtVj0BjXFIV+K57marj/NHEpWrdegeAm
	5ZeUIakrkE2mHsX5jnIrr/k48gO6ig9E+UM12iagD8utInJ4K9UJ2XLcNt+Bc6X+nhNB
	t87iBwrNyeSoBTux9cy4bZmiKRL86JhUadtcM=
Received: by 10.103.134.17 with SMTP id l17mr601314mun.125.1248285757277;
	Wed, 22 Jul 2009 11:02:37 -0700 (PDT)
Received: from ?192.168.1.100? (89.141.11.145.dyn.user.ono.com [89.141.11.145])
	by mx.google.com with ESMTPS id e10sm3182950muf.14.2009.07.22.11.02.36
	(version=SSLv3 cipher=RC4-MD5); Wed, 22 Jul 2009 11:02:36 -0700 (PDT)
From: Javier =?ISO-8859-1?Q?Mart=EDn?= <lordhabbit@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20090722174701.GL8706@thorin>
References: <d7ead6de0907210603k86cf85er4daefb95915e9f22@mail.gmail.com>
	<1248196443.27068.86.camel@mj>
	<d7ead6de0907211301m203528aag9316b1538a0229ab@mail.gmail.com>
	<4A660CE9.6040104@gmail.com> <1248211910.18091.8.camel@mj>
	<d7ead6de0907211445r207a4057p9b282741e4d8737@mail.gmail.com>
	<1248213902.18091.20.camel@mj> <4A66218A.3020506@gmail.com>
	<1248215855.18091.32.camel@mj> <4A663472.5090205@gmail.com>
	<20090722174701.GL8706@thorin>
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature";
	boundary="=-y8Pjw6sl15euOWiswiuK"
Date: Wed, 22 Jul 2009 20:02:41 +0200
Message-Id: <1248285761.10302.55.camel@accesodirecto.casa>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.1 
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] UUID support for UFS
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
X-List-Received-Date: Wed, 22 Jul 2009 18:02:44 -0000


--=-y8Pjw6sl15euOWiswiuK
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

El mi=C3=A9, 22-07-2009 a las 19:47 +0200, Robert Millan escribi=C3=B3:
> On Tue, Jul 21, 2009 at 11:34:42PM +0200, Javier Mart=C3=ADn wrote:
> >> If int and int32_t are different types, gcc will warn about it, at lea=
st
> >> for implicit conversion with data loss.
> > Oh, yes... with the current build system and without -Werror, warnings =
=20
> > are _very_ visible. </sarcasm>
>=20
> Javier, I think I told you once already, but if you're interested in
> productive discussion you should drop that tone.
>=20
> As for -Werror, we're already discussing about enabling it in another
> thread.
>=20
I'm sorry for the exabrupt. Yes, you told me once and at 20 I should be
mature enough to not let myself down this path... I'll open a new thread
with the changes I'm proposing to types.h.

--=20
-- Lazy, Oblivious, Recurrent Disaster -- Habbit

--=-y8Pjw6sl15euOWiswiuK
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Esto es una parte de mensaje firmado digitalmente

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iQIcBAABAgAGBQJKZ1Q7AAoJEKSl+Fbdeo72w9EP/15Yf6jI6i2T3XRD5N1yRxrv
MSB5RzDdzg5vWdkTGePIikqRCzqEx7LnW0pnvXKo+4E7PQ3k2AegX10zc68I/QYv
ZpzaytNLlotJHLbGuCgkisBb0ShoqJ88fQEfqxx0YSXbDKL4LMRNk0xRog95KLnV
60gkjPWwsxpOg1T26kbF+kyjU9YOAhYutzwjqxbXPyTZvlyzoat+YMf4cEkkOIJT
WnHyQ7Tv1o9TRhdUOIms55KwHHfKnphanXMdqzt5FIFcRQ008zuaZUFM4BdgE/mi
U4DirMU9Z/4+iBaWX2Ng6moH6vpq7BvG0KqjXOwLZIcHzBhv5O7f5w9mhTGaTjR5
YNj9MkRI6w/DUNll3REMt1OWUCWPjHOGx46jvXc6gMNCeYouMvGRTuMoGKIyWYb3
1IozWuxheVLFMrUHqM6FJ3oN7Qm3vQtoz+BIDW6OcfjR+TGFv+lSKQfNITZPWF8p
Ce1dpgxfGePqUYvQHuCI8QC8A2tGS2n7qrf5otzMHiVx6257L+NpZJY6513wSeXt
D0x9NJLYE2bgj8MWK0Ipxww6PLOWsi1Fp3NQvg03KsMX46mvKfEYKnwXG6siWrAl
liM3LgIN/4BZi+ztTgiIEbcPK2ELvfar/fXfBSt/XLN7ozOGXGKME0avyFW0BouW
qNMeN6p2FPpr4mhxbGID
=zAkN
-----END PGP SIGNATURE-----

--=-y8Pjw6sl15euOWiswiuK--



