Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1USRgO-0002u7-6V
	for mharc-grub-devel@gnu.org; Wed, 17 Apr 2013 08:41:52 -0400
Received: from eggs.gnu.org ([208.118.235.92]:35752)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1USRgJ-0002rp-Ef
	for grub-devel@gnu.org; Wed, 17 Apr 2013 08:41:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1USRgI-0007OP-Ad
	for grub-devel@gnu.org; Wed, 17 Apr 2013 08:41:47 -0400
Received: from mail-ea0-x22f.google.com ([2a00:1450:4013:c01::22f]:33660)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1USRgI-0007OA-4d
	for grub-devel@gnu.org; Wed, 17 Apr 2013 08:41:46 -0400
Received: by mail-ea0-f175.google.com with SMTP id r16so705491ead.34
	for <grub-devel@gnu.org>; Wed, 17 Apr 2013 05:41:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:cc
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=dUzGnp7NgXof1iFaQ0u6N6Ww5zJfrnM1lKyYUntNIXY=;
	b=h9NiG27zoMXw3h1ZrWXno2+vQi1/BMcjZ5Rn3b6jpvGs9PPSfN76kL5H255sueN3T0
	Z3j12Sh8Bou+Y5ww2p2FQ0O63LijvYoQWJcDstRzsmhRjuyRpUZFtq5HARpo9panyfxf
	uAflXKvWKaH/MPxHEswR3EMy/GKg3D4+7cZGKS66SIkIWlI3E0BXqULj+xFViwC/bPpY
	9UMqkPgZfjReDUQWuZljUlvYcnvWXFl2qzXp99j0nnLHxzFsSQ5qR/Fdnwad9Pb8d7C9
	m28BVJk7eXhbPCNB07Pp6ls1/Fevuq3jtxM2IXDOUPqlkvcRvvWnVc6TZ+pB+Iswbggk
	sd5w==
X-Received: by 10.15.36.135 with SMTP id i7mr17901476eev.34.1366202505172;
	Wed, 17 Apr 2013 05:41:45 -0700 (PDT)
Received: from debian.x201.phnet (public-docking-cx-4-104.ethz.ch.
	[129.132.171.104])
	by mx.google.com with ESMTPS id a2sm8734504eem.11.2013.04.17.05.41.44
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Wed, 17 Apr 2013 05:41:44 -0700 (PDT)
Message-ID: <516E987F.40801@gmail.com>
Date: Wed, 17 Apr 2013 14:41:35 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.12) Gecko/20130116 Icedove/10.0.12
MIME-Version: 1.0
To: Vladimir Testov <vladimir.testov@rosalab.ru>
Subject: Re: [PATCH] multistring support in gui_label
References: <1720724.fd4NVO69U8@icedphoenix> <516E48DB.8070506@gmail.com>
	<21349117.1Nj3dUL9Cm@icedphoenix> <1369975.AMEnTUhb9u@icedphoenix>
In-Reply-To: <1369975.AMEnTUhb9u@icedphoenix>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig72E26802D3BB4FEDB6D85315"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::22f
Cc: grub-devel@gnu.org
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
X-List-Received-Date: Wed, 17 Apr 2013 12:41:48 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig72E26802D3BB4FEDB6D85315
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable


> Looks like I've misunderstood something... Sorry. Can't see where the p=
roblem=20
> is...
>=20

blit_comb has dry run mode and it's what's used to get constructed length=
=2E


--------------enig72E26802D3BB4FEDB6D85315
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlFumH8ACgkQNak7dOguQgk6kwD7B/VpghD9gCX38/5YsWw3CiJG
47RXRsTK8HxqShkxf28BAJPTEuYCqSUxg6Uk0yhLMlhdsoIEcuN5EkSoN+a6AjYS
=99O1
-----END PGP SIGNATURE-----

--------------enig72E26802D3BB4FEDB6D85315--

