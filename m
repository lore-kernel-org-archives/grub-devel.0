Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aUF6Z-0006gB-MV
	for mharc-grub-devel@gnu.org; Fri, 12 Feb 2016 09:53:55 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40352)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aUF6X-0006dw-Id
	for grub-devel@gnu.org; Fri, 12 Feb 2016 09:53:54 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aUF6W-00072R-E1
	for grub-devel@gnu.org; Fri, 12 Feb 2016 09:53:53 -0500
Received: from mail-wm0-x235.google.com ([2a00:1450:400c:c09::235]:36842)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aUF6W-00072K-78
	for grub-devel@gnu.org; Fri, 12 Feb 2016 09:53:52 -0500
Received: by mail-wm0-x235.google.com with SMTP id p63so24154514wmp.1
	for <grub-devel@gnu.org>; Fri, 12 Feb 2016 06:53:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-type;
	bh=gRHbK6Mz/qLnHtEgbBXVCKjjBU9HXLF0+CU12iPLq9w=;
	b=B7y4/qSQtiS58sKSz/BLajf+6mOann6zthm/fvNjFK5j1xwlJr8ji7StSyvea01woJ
	lQU+8GIZzPIHV7CaVKxtYF7s7UxOryhpIfEfj7Q8avutuX0t6Ieh4ytFH/P+PRyZGmbN
	VZ2vgr+aoOLpUtpDsqy9yl/XFFpGk2PU92Ae+WcbNSUH1Ko9Dk0WJM5wXimOolzxY94I
	7bm4/RJrbB/lvlgZcRB0MSpczcH3e3WOjkZqKMlCd0M6XMekaoOkhTf03W/UypzO0J+l
	unDuD8nlmYEYyupvhqUd+adF73dZ4/VU8WcvASam05cbpLKZhUbobCc/uVM9NmV3xe8/
	RLzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-type;
	bh=gRHbK6Mz/qLnHtEgbBXVCKjjBU9HXLF0+CU12iPLq9w=;
	b=S3Dumc9PNasFWaPTVJazOC5LCpavAtJGUibtOfZTSKlZ5q07aHGxzO143ANOeHF4Bn
	vcqEc9TxhXgfBYgpV1U9CKR+vNBkMv8UipkKYNwqhDX4N2VyTPlFUGYO9r7b0fhhLj/K
	0kJ80nmcqs4bfs8iipGN/UeKxCypPSxbFLZG6/2zflgdPTloooTcvmX9pWDLpM7gPgPC
	0N5JfKDGRJD0xCWoW5hHxw9+Yk698SCqQognGk6P3klQ5UkWwdf03GP3LE17JDtanYbu
	NochN0qx6w+/swsgpQWHDPci4KOPplC1QELpbSChbyUzZn5KOULEWwzhp4e7r8FS5Sl0
	8ugA==
X-Gm-Message-State: AG10YOSQxPyDk7Gz9mXlZno6ERUNDmJT5zglYhmp/Y28A11BxUG6wTICdAWgQsl615/BMg==
X-Received: by 10.194.90.100 with SMTP id bv4mr2178899wjb.11.1455288831421;
	Fri, 12 Feb 2016 06:53:51 -0800 (PST)
Received: from ?IPv6:2620:0:105f:fd00:a2a8:cdff:fe64:b3b5?
	([2620:0:105f:fd00:a2a8:cdff:fe64:b3b5])
	by smtp.gmail.com with ESMTPSA id
	z127sm2748849wme.2.2016.02.12.06.53.50 for <grub-devel@gnu.org>
	(version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 12 Feb 2016 06:53:50 -0800 (PST)
Subject: Re: Plain dm-crypt
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <b6cd059bd3d21b0b1bdad3ba59a0bdab@riseup.net>
	<CAEaD8JMdVXgY3qXWq8FhYQd3dNUyTsYgo4FiywbN3AXnAjsaFA@mail.gmail.com>
	<CAA91j0WBHZ5yHMsBKca59kGNZ7O-4-x645zuuDnoyu3J=hojCA@mail.gmail.com>
From: =?UTF-8?Q?Vladimir_'=cf=86-coder/phcoder'_Serbinenko?=
	<phcoder@gmail.com>
Message-ID: <56BDF1FE.1000309@gmail.com>
Date: Fri, 12 Feb 2016 15:53:50 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Icedove/38.5.0
MIME-Version: 1.0
In-Reply-To: <CAA91j0WBHZ5yHMsBKca59kGNZ7O-4-x645zuuDnoyu3J=hojCA@mail.gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="J3u5vgBUPu2KCW0iJLDsOxL8x26dchStH"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::235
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
X-List-Received-Date: Fri, 12 Feb 2016 14:53:54 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--J3u5vgBUPu2KCW0iJLDsOxL8x26dchStH
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 27.10.2015 12:15, Andrei Borzenkov wrote:
> On Tue, Oct 27, 2015 at 2:10 PM, Vladimir 'phcoder' Serbinenko
> <phcoder@gmail.com> wrote:
>> There are patches for it but they will not be integrated as plain dm-c=
rypt
>> has no advantages compared to LUKS and cannot be configured reliably w=
hen
>> device names change as they have no UUID
>>
>=20
> Still there is real demand. If these patches can be made as
> independent module, providing them as part of grub-extra makes sense.
>=20
I think it makes sense to include them in main repository but it should
be a separate module and not pollute cryptomount command.
>> Le 27 oct. 2015 8:20 AM, <christopher.toews@riseup.net> a =C3=A9crit :=

>>>
>>> Hello;
>>> I apologize if this question has already been asked. A web search did=
n't
>>> turn anything up. Are there any plans to include plain dm-crypt suppo=
rt in a
>>> future version of grub?
>>>
>>> Thank you.
>>> Chris
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--J3u5vgBUPu2KCW0iJLDsOxL8x26dchStH
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iF4EAREKAAYFAla98f4ACgkQmBXlbbo5nOsLQQD/TvgOBkVvWEGj4xyBPF2l6225
DB1W3uWXEP6DU5dVAm4A/0c4x/tC+01Gi6J9QRjY4z3eOvk26ZZ8t68S5CW3DRRA
=XjGY
-----END PGP SIGNATURE-----

--J3u5vgBUPu2KCW0iJLDsOxL8x26dchStH--

