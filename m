Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VtivM-0008T1-5b
	for mharc-grub-devel@gnu.org; Thu, 19 Dec 2013 14:06:20 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50716)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VtivF-0008Ln-Pw
	for grub-devel@gnu.org; Thu, 19 Dec 2013 14:06:19 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VtivA-0000eq-Fc
	for grub-devel@gnu.org; Thu, 19 Dec 2013 14:06:13 -0500
Received: from mail-we0-x230.google.com ([2a00:1450:400c:c03::230]:49572)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VtivA-0000ec-8W
	for grub-devel@gnu.org; Thu, 19 Dec 2013 14:06:08 -0500
Received: by mail-we0-f176.google.com with SMTP id p61so1507471wes.21
	for <grub-devel@gnu.org>; Thu, 19 Dec 2013 11:06:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=TLbjPkpREkNmUR+6pduQFGSWsFuNmIEJAsz7edubL3g=;
	b=wOXhNmUNYQgZJvSwHVHfE33El2+othW4sX199WGxZH8ohSArIlN0+e13bHBsFGyyt/
	39s7o8pLnpzQG0iRo5Qcrguau+uShpQyW11mc/pfJFZffi4U8oBAFGaRjle7BxV+rUDq
	WbDxiC83VuxNSHatr5HteLZAUdoQVRhEh53MmTI9wAaZF19hht1XSQUQUaVuXUD0yAlU
	CbshMPXJoydUa+9/RYcJsrj8EdyHNmkFQ7zqe8uCOn7dZ5MTg3XC1ltjhUT7Te7Fuszo
	UT3d0iAuzJhY71pjx9DRuMv0PocNHI2/53c0RU9+pLTwcDFStpB5j6zyaHCuF5+VGLtr
	tMUQ==
X-Received: by 10.180.205.205 with SMTP id li13mr4522471wic.12.1387479967336; 
	Thu, 19 Dec 2013 11:06:07 -0800 (PST)
Received: from [192.168.1.16] (85-188.196-178.cust.bluewin.ch.
	[178.196.188.85])
	by mx.google.com with ESMTPSA id 1sm11861202eeg.4.2013.12.19.11.06.06
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Thu, 19 Dec 2013 11:06:06 -0800 (PST)
Message-ID: <52B3439B.3000809@gmail.com>
Date: Thu, 19 Dec 2013 20:06:03 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131103 Icedove/17.0.10
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] add arm64 UEFI Linux loader
References: <20131216135551.GV22356@rocoto.smurfnet.nu>
	<20131216201301.24356028@opensuse.site>
	<20131216162403.GW22356@rocoto.smurfnet.nu>
	<52AF71FB.1080700@gmail.com>
	<20131218165439.GD22356@rocoto.smurfnet.nu>
	<52B1D9FA.209@gmail.com>
	<20131219185710.GE22356@rocoto.smurfnet.nu>
In-Reply-To: <20131219185710.GE22356@rocoto.smurfnet.nu>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="5F0lM4uAxaQFEwBGN4BiNPMSTLog3KERf"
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
X-List-Received-Date: Thu, 19 Dec 2013 19:06:19 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--5F0lM4uAxaQFEwBGN4BiNPMSTLog3KERf
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

>> if grub_errno is set you shouldn't override it. And please use the sam=
e
>> message verbatim (unexpected end of file): it decreases work for trans=
lators
>=20
> Well, since I have already checked the file size before this, any
> failure will be an i/o error - so I'll just goto fail instead.
>=20
If the file is read from network it may change size between when you
check it and when you read it.
> /
>     Leif
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--5F0lM4uAxaQFEwBGN4BiNPMSTLog3KERf
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKzQ5wACgkQmBXlbbo5nOuezAD/bOILW4evhq5hwrA4Wr7LtnIs
vbqvAGZ9i5l/GX3MWtcA/1mccBIg/R42cS2WcRhHlpriuanvowvLveJPWyYkbp3a
=dnKj
-----END PGP SIGNATURE-----

--5F0lM4uAxaQFEwBGN4BiNPMSTLog3KERf--

