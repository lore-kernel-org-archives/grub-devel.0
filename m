Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Tdgjd-0001Yl-SU
	for mharc-grub-devel@gnu.org; Wed, 28 Nov 2012 07:27:25 -0500
Received: from eggs.gnu.org ([208.118.235.92]:38926)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TdgjS-0001X9-OB
	for grub-devel@gnu.org; Wed, 28 Nov 2012 07:27:24 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TdgjR-0000ki-Dm
	for grub-devel@gnu.org; Wed, 28 Nov 2012 07:27:14 -0500
Received: from mail-wg0-f49.google.com ([74.125.82.49]:37669)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TdgjR-0000kX-3v
	for grub-devel@gnu.org; Wed, 28 Nov 2012 07:27:13 -0500
Received: by mail-wg0-f49.google.com with SMTP id gg4so2871533wgb.30
	for <grub-devel@gnu.org>; Wed, 28 Nov 2012 04:27:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=JIaDMRWi7v8qj6dmbrPqzmQn6esW+O8fGqHkRP20sMg=;
	b=LejooxP9HrkL87Uz4jiVvuviFWec7GiVAquTHC/JG3xdKLaS4dO4ttiDeaWy+JFfwh
	dAw7QCF2qCYySfiU7s8KWYqotxvtdUhNxiX3M1coCfM16YGc9v4mToa/FA2T8UskRSNc
	gm9u5WTrUGa7PujiBykoef7EK+h0YU0CDMlI72zL/xAqO/V5DBso0cgf+dtfEGxHbL2z
	PhyGLsGIvaor4yb3aJSkWePT5PyEzfAHRcrGH3E8fTp7JqDShCuuQZzSKGkZRcfuIDyd
	QOIt67ruVQeitbf4eAENT4+mztMR/YW7AOPzJLbIDo66bkvP6EjfT+2rQkk78A16ocPv
	bJ4A==
Received: by 10.180.103.39 with SMTP id ft7mr28995411wib.15.1354105632380;
	Wed, 28 Nov 2012 04:27:12 -0800 (PST)
Received: from debian.x201.phnet (27-233.197-178.cust.bluewin.ch.
	[178.197.233.27])
	by mx.google.com with ESMTPS id bd7sm7712182wib.8.2012.11.28.04.27.11
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 28 Nov 2012 04:27:11 -0800 (PST)
Message-ID: <50B6031C.4010303@gmail.com>
Date: Wed, 28 Nov 2012 13:27:08 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.9) Gecko/20121014 Icedove/10.0.9
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [PATCH] Typo in types.h
References: <50B3AA6A.2000001@arm.com>
In-Reply-To: <50B3AA6A.2000001@arm.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigF83340286EF0B0BB120833BF"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 74.125.82.49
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
X-List-Received-Date: Wed, 28 Nov 2012 12:27:24 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigF83340286EF0B0BB120833BF
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 26.11.2012 18:44, Leif Lindholm wrote:

> & -> &&
>=20
> Current version functionally correct, but reads a bit funny.
>=20

Please add a correct ChangeLog entry.

> Regards,
>=20
> Leif
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enigF83340286EF0B0BB120833BF
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlC2AxwACgkQNak7dOguQgljuQD/X8g1UaYy4BqRzYN6ntJ6ZcjG
BWsYZdnqnaPqZAVZ9VwA+QGiXxq8awYGfA5KaSSpwOHLNor1r+6Ggyy69PC3uRbJ
=2Hs6
-----END PGP SIGNATURE-----

--------------enigF83340286EF0B0BB120833BF--

