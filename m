Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Tyere-0000ug-76
	for mharc-grub-devel@gnu.org; Fri, 25 Jan 2013 03:42:22 -0500
Received: from eggs.gnu.org ([208.118.235.92]:49061)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TyerW-0000sA-MP
	for grub-devel@gnu.org; Fri, 25 Jan 2013 03:42:21 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TyerR-0006Rx-5X
	for grub-devel@gnu.org; Fri, 25 Jan 2013 03:42:14 -0500
Received: from mail-wg0-f51.google.com ([74.125.82.51]:61253)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TyerQ-0006Ro-VO
	for grub-devel@gnu.org; Fri, 25 Jan 2013 03:42:09 -0500
Received: by mail-wg0-f51.google.com with SMTP id 8so75515wgl.6
	for <grub-devel@gnu.org>; Fri, 25 Jan 2013 00:42:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=OeB53B9sTKzfhUZhPIRyxpSbOwdN854Y+r3Zz6nVkUo=;
	b=LDD2W3UgVnGkXNPXgnM8aZQedtprzWPqhLxOApMoivTfBqCcJUbylqqoUc9+EZAhbr
	azSNlPgE1H+anvwnMe0REoK0C30TgfbUWEFnMt4UMHX8fUM1wDm9wWU8CNd6gc3FpMJd
	lFCvw9XXN4hEh5ssKT3Ac/nbTv9nEOBRhaWgF+oDaY9Iu8u84NoqF9oGMCgay2LXMJJy
	xM8sKxIzDXVkLLhqJ++5e/i9QnfNRAODvEae2VF6mkJHqigQHObUCAHXWkc8nXORpv2i
	bgCu6s6akEk7IyoWrU81EAtXhRxWqdoYyjWwt6Hya8VcGdyjllIVc4qmoKGCs1VEdJMT
	Gl4w==
X-Received: by 10.180.75.135 with SMTP id c7mr7362534wiw.10.1359103327863;
	Fri, 25 Jan 2013 00:42:07 -0800 (PST)
Received: from debian.x201.phnet ([217.193.148.98])
	by mx.google.com with ESMTPS id p2sm668355wic.7.2013.01.25.00.42.06
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Fri, 25 Jan 2013 00:42:07 -0800 (PST)
Message-ID: <5102455D.30206@gmail.com>
Date: Fri, 25 Jan 2013 09:42:05 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.11) Gecko/20121122 Icedove/10.0.11
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [PATCH] Add testpci command (v4)
References: <20120927214211.GS2289@earth.li> <20121011002145.GV2289@earth.li>
	<20121012221805.GB2289@earth.li> <50FC6F50.9040507@gmail.com>
	<20130125051241.GP27908@earth.li>
	<CAA91j0V=JZ54bmo8XDWBb4wN7dbzXOG9SRJHZenFV2Mm0s91LA@mail.gmail.com>
In-Reply-To: <CAA91j0V=JZ54bmo8XDWBb4wN7dbzXOG9SRJHZenFV2Mm0s91LA@mail.gmail.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigA6BB3425F06DB986FAD275BE"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 74.125.82.51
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
X-List-Received-Date: Fri, 25 Jan 2013 08:42:21 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigA6BB3425F06DB986FAD275BE
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 25.01.2013 06:22, Andrey Borzenkov wrote:

> Does not "testpci" without parameters always return TRUE?
>=20

No, it tests for presence of PCI bus. This is actually a potentially
useful functionality.
--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enigA6BB3425F06DB986FAD275BE
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlECRV0ACgkQNak7dOguQglTEAD/e1wX4auY8EmHJIyBHYJUsuMx
QwAaO7S7X4SuHEaG4iQA/jAIm2vl+TAzTLOGSVfIzq252YqL0x/RXrIhdlHtxneO
=bc1f
-----END PGP SIGNATURE-----

--------------enigA6BB3425F06DB986FAD275BE--

