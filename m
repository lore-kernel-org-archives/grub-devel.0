Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JsRd0-0002lu-Oc
	for mharc-grub-devel@gnu.org; Sat, 03 May 2008 19:58:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JsRcx-0002lI-Ty
	for grub-devel@gnu.org; Sat, 03 May 2008 19:58:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JsRcw-0002kk-G3
	for grub-devel@gnu.org; Sat, 03 May 2008 19:58:51 -0400
Received: from [199.232.76.173] (port=47158 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JsRcw-0002kh-Df
	for grub-devel@gnu.org; Sat, 03 May 2008 19:58:50 -0400
Received: from srv3.mw-internet.net ([217.79.190.40])
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <admin@keeg.de>) id 1JsRcv-0005Fb-Rn
	for grub-devel@gnu.org; Sat, 03 May 2008 19:58:50 -0400
Received: from kris.mk.net (e177044135.adsl.alicedsl.de [85.177.44.135])
	(authenticated bits=0)
	by srv3.mw-internet.net (8.12.10/8.12.10/SuSE Linux 0.7) with ESMTP id
	m43Nwihu023854
	for <grub-devel@gnu.org>; Sun, 4 May 2008 01:58:44 +0200
Date: Sun, 4 May 2008 01:58:39 +0200
From: Christoph Peltz <admin@keeg.de>
To: grub-devel@gnu.org
Message-ID: <20080504015839.782a64a1@kris.mk.net>
In-Reply-To: <1209855784.24895.8.camel@dv>
References: <07ec306a05bba69def5dfe841f998b94@62.123.21.220>
	<1209855784.24895.8.camel@dv>
X-Mailer: Claws Mail 3.3.1 (GTK+ 2.12.9; x86_64-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; boundary="Sig_/fQjy1yxIffLMAZYlFvTDjT4";
	protocol="application/pgp-signature"; micalg=PGP-SHA1
X-detected-kernel: by monty-python.gnu.org: Linux 2.4-2.6
Subject: Re: chainloader problem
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
X-List-Received-Date: Sat, 03 May 2008 23:58:52 -0000

--Sig_/fQjy1yxIffLMAZYlFvTDjT4
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Am Sat, 03 May 2008 19:03:04 -0400
schrieb Pavel Roskin <proski@gnu.org>:

> I have a trouble understanding you, but anyway, the "chainloader"
> command is broken in version 1.96.  Please try the current CVS version
> of GRUB 2.
>=20

I think he has done that already (he just misspelled cvs as csv).
The problem seems to be, that the chainloader  does not work for him
with grub 2 alone. He has to use grub 1 to load grub2 and then he can
use chainloader with grub 2.
As me limited understanding goes: THAT is wierd.

Regards,
Christoph Peltz

--Sig_/fQjy1yxIffLMAZYlFvTDjT4
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.9 (GNU/Linux)

iEYEARECAAYFAkgc/DMACgkQfJdZn3U2Kx0eggCglk/6KdzP/2GuB8jZzNqVQhkD
FmkAnRt8ERNq502pxoMGIIsypvTDgnDx
=BfGi
-----END PGP SIGNATURE-----

--Sig_/fQjy1yxIffLMAZYlFvTDjT4--


