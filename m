Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YENCV-0000SQ-8D
	for mharc-grub-devel@gnu.org; Thu, 22 Jan 2015 14:13:55 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35611)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YENCS-0000SC-HC
	for grub-devel@gnu.org; Thu, 22 Jan 2015 14:13:53 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YENCR-0002A7-MT
	for grub-devel@gnu.org; Thu, 22 Jan 2015 14:13:52 -0500
Received: from mail-we0-x230.google.com ([2a00:1450:400c:c03::230]:47970)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YENCR-00029z-CW
	for grub-devel@gnu.org; Thu, 22 Jan 2015 14:13:51 -0500
Received: by mail-we0-f176.google.com with SMTP id w62so3607232wes.7
	for <grub-devel@gnu.org>; Thu, 22 Jan 2015 11:13:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=T4x4xIwgA8bGtgFJjd/IQbxohfJgdP65SC1VV+sdLfA=;
	b=YXwwYTz4XeDfAXeYmDf6F4Jl+qzxE3TMvuK+hZaMgKBH0HA1td8BvW01puAe/GLnO7
	uRhh5s/C9YTJk+Vg3ValGybcrGFTdZi0Ns03ZnDXURpFVwo2wP4W6bmE9Q3OxKqlSgYh
	VlA1HuXJsGbLG43zLvulyU8Pnr5tiG7fexxp4CLGscBqRZ4SgLQRGttmXAyJa6STyWSJ
	coPLKLqmP8+9Pq4Jst/KYkmkB5HRLd/boQgDXtD7vNQtINttBl/ZA9ronoAzBb1oq2dI
	K7legxpOm6XOAZ93C4l9KhPOVFIpj1OuBdt5+t6WFFCj03cZdBT/JFUjef0hmzWELgmt
	TYqQ==
X-Received: by 10.180.5.131 with SMTP id s3mr18464236wis.82.1421954030849;
	Thu, 22 Jan 2015 11:13:50 -0800 (PST)
Received: from ?IPv6:2620:0:105f:fd00:c6e9:2fff:fe57:96ed?
	([2620:0:105f:fd00:c6e9:2fff:fe57:96ed])
	by mx.google.com with ESMTPSA id d6sm4241757wic.1.2015.01.22.11.13.50
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 22 Jan 2015 11:13:50 -0800 (PST)
Message-ID: <54C14BED.9020203@gmail.com>
Date: Thu, 22 Jan 2015 20:13:49 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Icedove/31.3.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: GRUB test environment
References: <CAN9vWDJbqphshwt88tigOiSwM_crVbC7PawicE1KoXiWRK7fGg@mail.gmail.com>
In-Reply-To: <CAN9vWDJbqphshwt88tigOiSwM_crVbC7PawicE1KoXiWRK7fGg@mail.gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="sPOkcQhp0VdmCD2UT4RBNSDwowNvRwHgf"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::230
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
X-List-Received-Date: Thu, 22 Jan 2015 19:13:53 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--sPOkcQhp0VdmCD2UT4RBNSDwowNvRwHgf
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 28.12.2014 14:17, Michael Zimmermann wrote:
> What's the best way to easily test non arch specific changes to GRUB?
> The qemu tutorial usually are about booting linux and executing the gru=
b
> installer which is not what u want when u need to test changes very oft=
en.
>=20
Try grub-emu
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--sPOkcQhp0VdmCD2UT4RBNSDwowNvRwHgf
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1

iF4EAREKAAYFAlTBS+0ACgkQmBXlbbo5nOu4iAEAjN2Uyhq0DhyTe6ZbOYIyYk70
l9pnfZ7PTaVkj4sKntoA/2XTf9jsZEgqsAcxwbSPNEvPEy/6tNGV4x6w1v1lvUmA
=2GCk
-----END PGP SIGNATURE-----

--sPOkcQhp0VdmCD2UT4RBNSDwowNvRwHgf--

