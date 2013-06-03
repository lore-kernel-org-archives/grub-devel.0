Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UjRi5-0006Se-6Q
	for mharc-grub-devel@gnu.org; Mon, 03 Jun 2013 06:09:53 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45969)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UjRi0-0006Mx-Eq
	for grub-devel@gnu.org; Mon, 03 Jun 2013 06:09:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UjRhx-000779-6A
	for grub-devel@gnu.org; Mon, 03 Jun 2013 06:09:48 -0400
Received: from mail-ea0-x22d.google.com ([2a00:1450:4013:c01::22d]:63124)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UjRhx-00076w-0P
	for grub-devel@gnu.org; Mon, 03 Jun 2013 06:09:45 -0400
Received: by mail-ea0-f173.google.com with SMTP id n15so3274517ead.32
	for <grub-devel@gnu.org>; Mon, 03 Jun 2013 03:09:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=+Fr2Y8jO8YG2r1R4pAPOfkTnywFoqIdTDAR7gGJwymA=;
	b=ctQwF+/OzJLUvt0KONDkD623cdvoehMqT8/JWW4Xtmut92/P8CTF/Bvqb/VgBW8t1d
	8lfU6PZKqRKBpLLnz/6MLFRmlnJJbevQrRMoMPT4dHxjCpgcwQJghDykxSyJaq0YuOyf
	gla2t0LnbTpEqig2DGuZJ4nSEooc/02ZPFQoxTSVZvYKk4FkTrVyVTKcmcBD0V/VCqbJ
	HULkFVs9PBrSfWgiSfIpqiUerzBSTiES9PRZfvZ4l2TroBxwuHuv5j5/ZDkUvuhnVWq1
	5EQtf5tLmTJilR9psPmRBlFSKymbTyDpC2W7Sxj54Gx0cbWTjR4s1Fjfihb+n+JKoYEr
	iRew==
X-Received: by 10.14.109.71 with SMTP id r47mr22860164eeg.84.1370254184386;
	Mon, 03 Jun 2013 03:09:44 -0700 (PDT)
Received: from [192.168.1.113] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id g7sm83883187eew.15.2013.06.03.03.09.43
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 03 Jun 2013 03:09:43 -0700 (PDT)
Message-ID: <51AC6B66.4030700@gmail.com>
Date: Mon, 03 Jun 2013 12:09:42 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130518 Icedove/17.0.5
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [RFC] Dedicated LVM volume as alternative to embedding
References: <CAFzhf4pWu1Pbz7hYT7vXcCKZemjC8p-rMFgkiBRygm8VSQ0G1A@mail.gmail.com>
	<51ABF0BF.6050508@gmail.com>
	<20130603084241.495befc5@opensuse.site>
In-Reply-To: <20130603084241.495befc5@opensuse.site>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2NIWEOTVGKSIQHOVJBEUA"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::22d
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
X-List-Received-Date: Mon, 03 Jun 2013 10:09:49 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2NIWEOTVGKSIQHOVJBEUA
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 03.06.2013 06:42, Andrey Borzenkov wrote:
> =D0=92 Mon, 03 Jun 2013 03:26:23 +0200
> Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=
=B8=D1=88=D0=B5=D1=82:
>=20
>> This solution wouldn't play well with LVM layers. A better solution is=

>> being jointly developped with lvm guys.
>=20
> Do you have pointers to this discussion?
>=20
>=20
meatspace://berlin/linuxtag
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



------enig2NIWEOTVGKSIQHOVJBEUA
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlGsa2YACgkQNak7dOguQglttgD+NmKqFQbgST12ogMKcqEuOZIt
F+KZDtbufx4fItt1LiMA/0HANNzryRSzNLTSg/VBoWmHvKayedz3iPD1eG9IUDDW
=2C1S
-----END PGP SIGNATURE-----

------enig2NIWEOTVGKSIQHOVJBEUA--

