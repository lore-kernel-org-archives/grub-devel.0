Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aa1bK-0003z5-KU
	for mharc-grub-devel@gnu.org; Sun, 28 Feb 2016 08:41:34 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47024)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aa1bI-0003xl-1b
	for grub-devel@gnu.org; Sun, 28 Feb 2016 08:41:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aa1bG-0003NR-Va
	for grub-devel@gnu.org; Sun, 28 Feb 2016 08:41:31 -0500
Received: from mail-wm0-x235.google.com ([2a00:1450:400c:c09::235]:37500)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aa1bG-0003NN-Og
	for grub-devel@gnu.org; Sun, 28 Feb 2016 08:41:30 -0500
Received: by mail-wm0-x235.google.com with SMTP id p65so14349507wmp.0
	for <grub-devel@gnu.org>; Sun, 28 Feb 2016 05:41:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to; bh=3DS/lB4BfcpnGJJpWYxZqJVJ/7kUui7rOyYHRnbtN9w=;
	b=CH7j2gd1LabqX7F872kE51mGoqlD209kBb3tTRxHpCZKqNf6dxDAY1u5rgazFknT8v
	5I5VbiSnW4gIjE4cK+dTdAt5iVm0Y27QIZOYcL91Uy3N3N65M/htNKaNGF+NK27QaWVr
	8fIsVmFGEo8EaEd21XQdCenKyMa5qzkN1mHS7QHhh4sRk9NTKI6T9z5HaIpUFtRa1Mmx
	L37kv8ADMlTHTAo60ywUeaDKIUqHx0pUEnBmNAqPK0zhLP99Pooed0InCH/ETp25Qtv4
	j/QFuLeZlnXMnbyRLmFjlOac+zCSZY2GmGB2bpRoB0aroJ8hl+ycfHlse9pOOgrDwIcI
	otuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to;
	bh=3DS/lB4BfcpnGJJpWYxZqJVJ/7kUui7rOyYHRnbtN9w=;
	b=V+D6PheMc/pty+QuKDKhC83kog+3fRpms+v7BWEsExcnRe6gE/wiRTK1PDw8BsKbbt
	oyWwDDvge2Lm/8227kCtwCsdWXCeChggi6tiVz0CsDXeB+vPZQmW1+eRmcMEjtzJbIqh
	EEmXocZGFHvv4QPDHnsg+ZbwPwOpAKwrI1H4kUYKSczjA0NwZbb4UHAuTiqZLktaOowD
	cnO+huKiPYh0X3ajpxXxZ8+AqCZMj1pMPdXooJPqNyB0/e+vE0i8sYE0co8zCi5X6hNH
	kEfd+1CcBjaoLm5d4kfjzU8Zt6Gg4j4ZvaWVc4lqAmj7rVbwIaO1fdbsnbj6MeHBdyBM
	VLGw==
X-Gm-Message-State: AD7BkJKEX9/fmGUCbgv6kUm1W4WszPu/neUuhprj9suZQW+cKguvmuv2JHbT/eeX7+gDOw==
X-Received: by 10.28.220.134 with SMTP id t128mr6642206wmg.61.1456666889994;
	Sun, 28 Feb 2016 05:41:29 -0800 (PST)
Received: from ?IPv6:2a02:120b:2c41:63f0:a2a8:cdff:fe64:b3b5?
	([2a02:120b:2c41:63f0:a2a8:cdff:fe64:b3b5])
	by smtp.gmail.com with ESMTPSA id
	v78sm11597718wmv.23.2016.02.28.05.41.28 for <grub-devel@gnu.org>
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sun, 28 Feb 2016 05:41:28 -0800 (PST)
Subject: Re: Grub translation
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <CANGe_ubPSeR83QnYV0A7b0202RL+iLLMcUXnNh_eHR27qGajJQ@mail.gmail.com>
From: =?UTF-8?Q?Vladimir_'=cf=86-coder/phcoder'_Serbinenko?=
	<phcoder@gmail.com>
Message-ID: <56D2F8FE.4040308@gmail.com>
Date: Sun, 28 Feb 2016 14:41:18 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Icedove/38.6.0
MIME-Version: 1.0
In-Reply-To: <CANGe_ubPSeR83QnYV0A7b0202RL+iLLMcUXnNh_eHR27qGajJQ@mail.gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="Xe8OCBucaLvHbbdxw17dUf6sehQ46PRXs"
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
X-List-Received-Date: Sun, 28 Feb 2016 13:41:33 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--Xe8OCBucaLvHbbdxw17dUf6sehQ46PRXs
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 28.02.2016 14:32, Baadur Jobava wrote:
> Hello, is there some resource out there on how to get into Grub
> localization?
>=20
> I'd like to look at translating Grub to Romanian.
>=20
It's managed by Translation project.
https://translationproject.org/html/welcome.html.
> Thanks!
>=20
> Jobava
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--Xe8OCBucaLvHbbdxw17dUf6sehQ46PRXs
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iF4EAREKAAYFAlbS+P8ACgkQmBXlbbo5nOtmnwEAjAC0DdfDF8zv+G7Aw03R+s8S
MrzSl2C9Ic3aDrotrhEA/iiRtVvG5iYNBT/r1PSpTtLPbuv+nU97LxZxik0AlvM+
=kkMj
-----END PGP SIGNATURE-----

--Xe8OCBucaLvHbbdxw17dUf6sehQ46PRXs--

