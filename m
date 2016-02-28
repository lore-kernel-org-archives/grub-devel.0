Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aa4S3-0000m6-Dg
	for mharc-grub-devel@gnu.org; Sun, 28 Feb 2016 11:44:11 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52911)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aa4S1-0000lx-0Z
	for grub-devel@gnu.org; Sun, 28 Feb 2016 11:44:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aa4Rx-0006Aj-QV
	for grub-devel@gnu.org; Sun, 28 Feb 2016 11:44:08 -0500
Received: from mail-lf0-x229.google.com ([2a00:1450:4010:c07::229]:35447)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aa4Rx-0006AW-Hy
	for grub-devel@gnu.org; Sun, 28 Feb 2016 11:44:05 -0500
Received: by mail-lf0-x229.google.com with SMTP id j186so3915125lfg.2
	for <grub-devel@gnu.org>; Sun, 28 Feb 2016 08:44:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to; bh=vy7pG1iXrZqaeBL6uyjjwnOxNskI9P7ZT2LMKdozd+8=;
	b=vM/X+oVCWfh/cnGXUKmybGOfv/K3/SFSJyICmewZcR0UmNp3l+HwNECojRBQX4JGFk
	X5QJI1F3Av9nW4tzm1MEwrNWk/R+K1sy+++uGAcI6kSa3e/BNUq7biwNyVkCcVaIGXAq
	wItSIboNvVKqm/iSVUxj56otK4rJvP/STWDi/5OpKZIGOeclJp22lFIn4/tw136ZK04B
	Q4Ca9Y433x+xaFJF9M1t9W9nP8c2E5hhUTYNMzMo8L+vFnCdQ5kAh8QPBlbU5ykaH5Dr
	MLgas+LAfL9lN6hNDmLsyg78VMxJeniK59wpBeOrJbLMvc/2sT3kU+Hufrx+Vclr80Z+
	79EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to;
	bh=vy7pG1iXrZqaeBL6uyjjwnOxNskI9P7ZT2LMKdozd+8=;
	b=WN6ErEr08A77ajBIwzoNqwo/K6IgWib8OLFGDKq9+Em8m5SkcVDLRG/KlvUS5ffx2M
	Z3+nLQ+lxmN0md86Ov5jul41/29ggWLd+pkmVImcZOeEoCPZTJBTOSbsovjxUe5c7JZw
	lkGsWnf4dsuQ74MgwrpiU+2Ixw1ztO1PdYhcBu9vZM67us3bzSGUukZvER2u0w58Od7/
	5936xbsnB9bLjYc1frgvjyIlxSWRe9JZ3WdbjImzlDrFbOYN7f2m++gPfQpWrmOkWT3b
	y5H0Tj6D1CvLcTOFR364JC2WxQj8R0T+q/tuVNw8D/CyZ6XzRGmQbjmz4By0aXrOPuam
	mHtA==
X-Gm-Message-State: AD7BkJKRfJsqN81767fmfjRwSWhVGU0csVXhfy7FKasFKmRZ0BpXOib4K7wyKIi3FyuhWA==
X-Received: by 10.25.8.4 with SMTP id 4mr3986855lfi.164.1456677844554;
	Sun, 28 Feb 2016 08:44:04 -0800 (PST)
Received: from [192.168.1.41] (ppp109-252-76-159.pppoe.spdop.ru.
	[109.252.76.159])
	by smtp.gmail.com with ESMTPSA id o7sm2523758lfb.15.2016.02.28.08.44.03
	for <grub-devel@gnu.org> (version=TLSv1/SSLv3 cipher=OTHER);
	Sun, 28 Feb 2016 08:44:03 -0800 (PST)
Subject: Re: 2.02~beta3 release
To: grub-devel@gnu.org
References: <56D30278.1090204@gmail.com> <56D32316.5040806@gmail.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <56D323D3.7040909@gmail.com>
Date: Sun, 28 Feb 2016 19:44:03 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Thunderbird/38.5.1
MIME-Version: 1.0
In-Reply-To: <56D32316.5040806@gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="CRptI2bGX3aTH3iJKGMm2F9TaQAh0aweC"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::229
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
X-List-Received-Date: Sun, 28 Feb 2016 16:44:10 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--CRptI2bGX3aTH3iJKGMm2F9TaQAh0aweC
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

28.02.2016 19:40, Andrei Borzenkov =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> You forgot to tag GIT. I think we discussed that release tag should be
> signed, not sure if this is achievable.

Oh, sorry, was confused that tag name pattern is different from beta2.
We should pick one rule and stick to it (I do not really care which).

>=20
> 28.02.2016 17:21, Vladimir '=CF=86-coder/phcoder' Serbinenko =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:
>> Hello, all. I've just released 2.02~beta3. The goal of this release is=

>> to chase bugs so that we can move to 2.02 release. So from now on if y=
ou
>> think that your patch should be included in 2.02 rather than in 2.03,
>> please add [2.02] to the beginning of your email subject
>>
>> The tarball is available at
>> http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz
>> and signature at
>> http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz.sig
>>
>> Signed with following fingerprint:
>>  E53D 497F 3FA4 2AD8 C9B4  D1E8 35A9 3B74 E82E 4209
>>
>> It's also available as a signed tag grub-2.02-beta3 in official git
>> repository.
>>
>> If you don't have xz support alternatively you may consider files
>> http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz
>> and signature at
>> http://alpha.gnu.org/gnu/grub/grub-2.02~beta3.tar.xz.sig
>>
>>
>>
>>
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>=20
>=20



--CRptI2bGX3aTH3iJKGMm2F9TaQAh0aweC
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.22 (GNU/Linux)

iEYEARECAAYFAlbTI9MACgkQR6LMutpd94w/ggCguV9qU8SUAz/o8wbKZ0dvZy2K
xIcAnRljG9VEk8Pb/DfYHBv572wKXuRl
=N0fX
-----END PGP SIGNATURE-----

--CRptI2bGX3aTH3iJKGMm2F9TaQAh0aweC--

