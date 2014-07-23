Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XAQhm-0000Ow-Ju
	for mharc-grub-devel@gnu.org; Thu, 24 Jul 2014 17:37:38 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54741)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1XAQhk-0000MI-91
	for grub-devel@gnu.org; Thu, 24 Jul 2014 17:37:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1XAQhj-0003Bb-8l
	for grub-devel@gnu.org; Thu, 24 Jul 2014 17:37:36 -0400
Received: from mail-wg0-x22d.google.com ([2a00:1450:400c:c00::22d]:39432)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1XAQhj-0003B5-2I
	for grub-devel@gnu.org; Thu, 24 Jul 2014 17:37:35 -0400
Received: by mail-wg0-f45.google.com with SMTP id x12so3333401wgg.28
	for <grub-devel@gnu.org>; Thu, 24 Jul 2014 14:37:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=VX6jtUnfltMNe+qJXR/6IR26vctUr4Z/hHTgkgWYwuQ=;
	b=TQ2NWegbyPPvWxsa+wRRoLlgCGHQo15NJwuarmN9Lg8YMo5v014k5x6MVH9l0114TO
	DWGTyadKYOnh1cjTP7Sb5oeLQgX4LacSIbak9MQt3t4O8KYFaUr9BS761kzXfnwvkx18
	F+1kdXqkyZ+z55DjeLmiN+5LjNKTdtUvR8PTKoQk3wTBBNx0ao7pkx3u5f4JosISxPdF
	rDHoOTl13nOVIhVwXifzm0DBKf5c+wW/nhZTYg+aQAlpOXpllYpuMEtFpMDfdJ+qxs2F
	/Qcg8KKrEzBqYMsPRY/mUJBNB2NWKZd5j4Yw/IxelSKaWlCA7d0KxrrA9IwCG+LMqSYK
	K04g==
X-Received: by 10.180.90.233 with SMTP id bz9mr7392wib.42.1406237854144;
	Thu, 24 Jul 2014 14:37:34 -0700 (PDT)
Received: from ?IPv6:2a02:1205:34e1:3c90:3e77:e6ff:feb1:aba3?
	([2a02:1205:34e1:3c90:3e77:e6ff:feb1:aba3])
	by mx.google.com with ESMTPSA id bg2sm24429wib.21.2014.07.24.14.37.27
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 24 Jul 2014 14:37:28 -0700 (PDT)
Message-ID: <53CF6732.4030500@gmail.com>
Date: Wed, 23 Jul 2014 09:41:38 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Icedove/31.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: HOST_* flags are not used by gnulib
References: <20140403220112.3741074b@opensuse.site>
In-Reply-To: <20140403220112.3741074b@opensuse.site>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="0KcGEIqJ5V0sXfsgrM89DmC2M7VnooS0r"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::22d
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
X-List-Received-Date: Thu, 24 Jul 2014 21:37:38 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--0KcGEIqJ5V0sXfsgrM89DmC2M7VnooS0r
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 03.04.2014 20:01, Andrey Borzenkov wrote:
> I noticed that host flags are not propagated to gnulib. This does not
> feel right; in particular I noticed it because attempt to enable
> debugging for host tools (HOST_CFLAGS=3D-g) did not work for gnulib fil=
es.
>=20
It should be just CFLAGS (refer to INSTALL)
> Is it intentional?
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--0KcGEIqJ5V0sXfsgrM89DmC2M7VnooS0r
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1

iF4EAREKAAYFAlPPZzIACgkQmBXlbbo5nOu0GwD+PG2jnTdlPLU9c2N9aHSfiT+k
jZdU1g0rqRjBvmEWU0wA/0Ha+suKxWGXokIeIS+90j+4eqU0LkggGc6bcPvUU5it
=/CbF
-----END PGP SIGNATURE-----

--0KcGEIqJ5V0sXfsgrM89DmC2M7VnooS0r--

