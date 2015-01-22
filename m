Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YEOvb-0005lk-Gx
	for mharc-grub-devel@gnu.org; Thu, 22 Jan 2015 16:04:35 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60359)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YEOvZ-0005lc-Rv
	for grub-devel@gnu.org; Thu, 22 Jan 2015 16:04:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YEOvX-000717-SX
	for grub-devel@gnu.org; Thu, 22 Jan 2015 16:04:33 -0500
Received: from mail-wg0-x231.google.com ([2a00:1450:400c:c00::231]:56860)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YEOvX-00070f-Lv
	for grub-devel@gnu.org; Thu, 22 Jan 2015 16:04:31 -0500
Received: by mail-wg0-f49.google.com with SMTP id l18so4038957wgh.8
	for <grub-devel@gnu.org>; Thu, 22 Jan 2015 13:04:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=oy4TNKB7sb75A+hNSxKkMtxtwls05+JyWKeTKUzwLFo=;
	b=peO81Lkr/j2lseQMpR/Lpi1aGVFXXJYp7M6YxNkUqH0yxT5U4J3NZaMGJPW7PmXt2/
	mz7G7SWXgWQDhURr4XdqYQL2M3zXTpJQGA+huTOhiOMIEv2U0+NZsMJEs6diR9y6XkCw
	y9y7b9hVmIYtLPZjH3xMlFu/eU8LMdKBVAqS4/+WDn9WKtKTtjjxzyiEVkARG+4G9YtZ
	Mhrbsyg4TQAY2lD1077pSLBed3v6gWIT0WkqamaRWkh3fmF2jlMmN0vQGWLG9kQ0arVt
	SSpj8xKC1S3NIKU3FBsA4pyrgZRD68TyF0liK0Cd21K1N0HA0YY79VKZ9U9Q989Lvnxl
	Mq0g==
X-Received: by 10.194.2.178 with SMTP id 18mr6961809wjv.67.1421960671026;
	Thu, 22 Jan 2015 13:04:31 -0800 (PST)
Received: from ?IPv6:2a02:1205:501d:9210:c6e9:2fff:fe57:96ed?
	([2a02:1205:501d:9210:c6e9:2fff:fe57:96ed])
	by mx.google.com with ESMTPSA id cs8sm4576544wib.1.2015.01.22.13.04.30
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 22 Jan 2015 13:04:30 -0800 (PST)
Message-ID: <54C165DD.4010109@gmail.com>
Date: Thu, 22 Jan 2015 22:04:29 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Icedove/31.3.0
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Patches to cryptomount (plain support, keyfiles and LUKS detached
	headers)
References: <548EC66C.2050006@jelmail.com>
In-Reply-To: <548EC66C.2050006@jelmail.com>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="UrQiwhRJHHGR5UlOtNg9bCxtwkTFvjQp4"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::231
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
X-List-Received-Date: Thu, 22 Jan 2015 21:04:35 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--UrQiwhRJHHGR5UlOtNg9bCxtwkTFvjQp4
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 15.12.2014 12:30, John Lane wrote:
> Hello, I've been working over the past couple of weeks on adding some
> functionality to the "cryptomount" command to support plain-mode
> dm-crypt, keyfiles and LUKS detached headers. I've put my work on GitHu=
b
> and written a few notes on http://grub.johnlane.ie, along with my
> patches. I believe this is the right list to post this kind of thing on=
=2E
>=20
Sorry, we cannot accept patches which aren't sent to this ml by author.
I'm not sure that all features are good. For starters plain mode is just
difficult to setup and use. Please provide usecases not already covered
by current features.
> I can explain in detail what I did if there's interest in what I've
> done. I haven't added much code -  I mostly made use of what was alread=
y
> there, using it in different ways to support some additional use-cases
> that I needed.
>=20
> Best,
> John Lane
>=20
>=20
>=20
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--UrQiwhRJHHGR5UlOtNg9bCxtwkTFvjQp4
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1

iF4EAREKAAYFAlTBZd0ACgkQmBXlbbo5nOv3XwD9GCNm+FmVwVU1pQqVINe+IsL1
m9eso3IMSaepvDNpkzsA/A5v5Mlxn8XplGPGKNJ44Mj6xHePE6RixezNl+s4ybM0
=ic5W
-----END PGP SIGNATURE-----

--UrQiwhRJHHGR5UlOtNg9bCxtwkTFvjQp4--

