Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VdK9L-0002sZ-An
	for mharc-grub-devel@gnu.org; Mon, 04 Nov 2013 08:24:59 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33244)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VdK9E-0002ro-Fk
	for grub-devel@gnu.org; Mon, 04 Nov 2013 08:24:57 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VdK99-0001Al-4F
	for grub-devel@gnu.org; Mon, 04 Nov 2013 08:24:52 -0500
Received: from mail-bk0-x234.google.com ([2a00:1450:4008:c01::234]:63336)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VdK98-000194-T0
	for grub-devel@gnu.org; Mon, 04 Nov 2013 08:24:47 -0500
Received: by mail-bk0-f52.google.com with SMTP id u14so1950536bkz.25
	for <grub-devel@gnu.org>; Mon, 04 Nov 2013 05:24:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=E41XGGzRrtWX7AlRNW+rBHu3Ls7SZW060pGi2Uyoz94=;
	b=U8SFDUrK0LCsKy9CsqQ9auqXWN8FuESS3ZjAM+/ndqNryKk60XPzwhG7gdgU0Vta2C
	OiJ6K17QFDy5h7HYQ2ArPkROKgw/t8mYbh5Siad328TljJ0qSCoGPJFwIuq1ghvsk+Ed
	+BP0G5zi1ICXRF07n7qljSIiKI1J1UeSnzCPBEWtQQmogNiSYR8zBS1Ro8BxZOp7pzPZ
	MJyy+OjwHT+6NAEJe1d166NjqOjE0B/1+V1yQyzz6zF0DrMGv6mC8rXC1jtD287COR6P
	+N033FG8OyL5NUIXhe2kF/HPu4DwzVlNgvZVyy2vAeBZIcDZ+TyMMcquMczuaM7N8q+o
	YRAA==
X-Received: by 10.204.227.140 with SMTP id ja12mr1737701bkb.29.1383571485804; 
	Mon, 04 Nov 2013 05:24:45 -0800 (PST)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id
	no2sm15060721bkb.15.2013.11.04.05.24.44 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 04 Nov 2013 05:24:45 -0800 (PST)
Message-ID: <5277A01B.2000606@gmail.com>
Date: Mon, 04 Nov 2013 14:24:43 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: New command to check NT's hibernation state
References: <mailman.171.1324141254.27913.grub-devel@gnu.org>
	<4EED5B22.1090904@gmail.com> <5276EEF3.1030904@gmail.com>
	<20131104171354.2fb02a17@opensuse.site>
In-Reply-To: <20131104171354.2fb02a17@opensuse.site>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2NUNUTMIMAFLBTRVEAQQW"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4008:c01::234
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
X-List-Received-Date: Mon, 04 Nov 2013 13:24:58 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2NUNUTMIMAFLBTRVEAQQW
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 04.11.2013 14:13, Andrey Borzenkov wrote:
> =D0=92 Mon, 04 Nov 2013 01:48:51 +0100
> Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=
=B8=D1=88=D0=B5=D1=82:
>=20
>> Going through e-mail archives found this one, looks like it got
>> forgotten. Fixed problems with it and simplified greatly and committed=
=2E
>=20
> Is command name a typo?
>=20
>   cmd =3D grub_register_command ("check_nt_hibrerfil", grub_cmd_nthibr,=

>=20
> Looks like one "r" too much.
>=20
You're right
> Also any reason to omit final "e"? check_nt_hiberfile (or even
> check_nt_hiber_file) looks more readable.
>=20
To be in line with the file name: hiberfil.sys (which itself follows 8.3)=

>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



------enig2NUNUTMIMAFLBTRVEAQQW
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJ3oBsACgkQmBXlbbo5nOt5OwEAol29Stl7kq56xGSPWPC2jMQ3
Pt9rDpM+LHGMfDopVS0A/RV1hkbqrxsBzJqSQ2wsJRo6bYBmiwjFaE0t8IFD+A0T
=kvwq
-----END PGP SIGNATURE-----

------enig2NUNUTMIMAFLBTRVEAQQW--

