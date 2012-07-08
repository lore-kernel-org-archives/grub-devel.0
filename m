Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Snnaa-0001hQ-F3
	for mharc-grub-devel@gnu.org; Sun, 08 Jul 2012 05:15:36 -0400
Received: from eggs.gnu.org ([208.118.235.92]:47424)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SnnaX-0001gn-Du
	for grub-devel@gnu.org; Sun, 08 Jul 2012 05:15:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SnnaV-0004D2-IU
	for grub-devel@gnu.org; Sun, 08 Jul 2012 05:15:32 -0400
Received: from mail-wi0-f177.google.com ([209.85.212.177]:57523)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SnnaV-0004Cr-2H
	for grub-devel@gnu.org; Sun, 08 Jul 2012 05:15:31 -0400
Received: by wibhm11 with SMTP id hm11so1510662wib.12
	for <grub-devel@gnu.org>; Sun, 08 Jul 2012 02:15:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=Ax/3z1mw4CAFoU4MznIPHHZXSolBc06m9kggCKV0J78=;
	b=hyKN4EvttQdeqrVaDzoU4P4H3Esw61dnL/Ni7V/0KOrqFW1gEy/H1c2C7HiU5c4CqX
	1qCYHNTW0jXliuJNcR3rjIwypUtWHnV/+nlEk4Eu3PHbrBvaoX2KpEAgpS52KfILYkMT
	o2W5cm+OcyCMK3b5Dy7eGilCKmClKBANLzsIM2VRPsrG2m4teuiYTkTq+n1clwWD46lL
	oGv4HwWLswa0gtiKL8NysYD4W1g/yyy1NHMtk7qZ4vxmkslBRG+zRQBmiYMFG/0VtRYr
	2htY1q6VLyYzJ0G64Al4XMqLyLwfaw2vvu1Nf0E570tE/ca1oHNEZIh73N6L5omeGtZD
	p+Mg==
Received: by 10.180.97.201 with SMTP id ec9mr20731803wib.12.1341738928452;
	Sun, 08 Jul 2012 02:15:28 -0700 (PDT)
Received: from debian.x201.phnet (168-184.203-62.cust.bluewin.ch.
	[62.203.184.168])
	by mx.google.com with ESMTPS id fu8sm16531462wib.5.2012.07.08.02.15.27
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sun, 08 Jul 2012 02:15:27 -0700 (PDT)
Message-ID: <4FF94F9F.1080704@gmail.com>
Date: Sun, 08 Jul 2012 11:15:11 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.5) Gecko/20120624 Icedove/10.0.5
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: patch for 20_memtest86+
References: <4FF8201A.4030204@maisondouf.fr>
In-Reply-To: <4FF8201A.4030204@maisondouf.fr>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig1B30E0BD2DB8CF5134AC3280"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.212.177
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 08 Jul 2012 09:15:34 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig1B30E0BD2DB8CF5134AC3280
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 07.07.2012 13:40, Alain SAURAT wrote:

> Hi
> I use grub2 on a blind server which have only a serial port to comunica=
te.
>=20
> I use the "GRUB_TERMINAL=3Dserial" in /etc/default/grub and so I have t=
he
> grub menu on my tty.
>=20
> But, in the grub  menu there is always the menuentry for memtest86
> displayed on internal graphic.... and then nothing is displayed and I
> have to stop the server with AC power...
>=20
> So I think to avoid this menuentry when serial terminal is choosen in
> default options of grub
>=20
> I send you a diff file to path 20_memtest86+
>=20

This file isn't part of GRUB project but is distributed with memtest86+

> Best regards, Alain
>=20
>=20
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enig1B30E0BD2DB8CF5134AC3280
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk/5T64ACgkQNak7dOguQgmUlQD/U70OkgAqLsOF99XPa+0mx9cL
PqhJ6O8lwEr21ZI2fyMA/RAS3q3hehCDqEBpblGW6x/FH7dhJmFn+OHrtwKUlpoQ
=3MoT
-----END PGP SIGNATURE-----

--------------enig1B30E0BD2DB8CF5134AC3280--

