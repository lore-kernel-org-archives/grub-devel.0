Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W4ZTU-0006W9-Cd
	for mharc-grub-devel@gnu.org; Sat, 18 Jan 2014 12:14:24 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52720)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1W4ZTM-0006V0-Rv
	for grub-devel@gnu.org; Sat, 18 Jan 2014 12:14:22 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1W4ZTC-0000zW-QN
	for grub-devel@gnu.org; Sat, 18 Jan 2014 12:14:16 -0500
Received: from mail-qc0-x234.google.com ([2607:f8b0:400d:c01::234]:44622)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1W4ZTC-0000zO-LU
	for grub-devel@gnu.org; Sat, 18 Jan 2014 12:14:06 -0500
Received: by mail-qc0-f180.google.com with SMTP id i17so4759920qcy.11
	for <grub-devel@gnu.org>; Sat, 18 Jan 2014 09:14:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=from:content-type:message-id:mime-version:subject:date:references
	:to:in-reply-to;
	bh=g5Gtmgun/r4OI519rzAym4Kjp99C7vQKmtWRJ5vCRpM=;
	b=C25F+mPQLovu5QWUz6Mx8K0HS9NhYen6bryKJFqg1yBYhOQ0LwdK+6tmfu80C8CNTt
	ARw2tTt0pLr3hvsUIZ+zx9474gtju0PPTYTZmR4s67SB1Yap+L3dF2aWk8RpULHknYmF
	vk5xuGKAalW1dmhA4X9mx6bJkMfS4cTCKYDUT/KlwaffFsuCZJZLHvBWrpP654dDX14C
	WAdD4m4MVbp6tQMMhzVwNCJGQhvOMaU6WJW9dMBkcM5C0ZWWtmu2jmnKnfdFS7izVdCe
	LW6i2163feQyV+yDxNLOP3GK0rUiFRL2QMtsQRmK60nAVD+OfF8xw00DjIN3nDcBAQN/
	Aybg==
X-Received: by 10.140.39.208 with SMTP id v74mr13110650qgv.81.1390065246045;
	Sat, 18 Jan 2014 09:14:06 -0800 (PST)
Received: from [10.0.0.14] (c-50-169-245-128.hsd1.nh.comcast.net.
	[50.169.245.128])
	by mx.google.com with ESMTPSA id m7sm20910122qer.16.2014.01.18.09.14.04
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 18 Jan 2014 09:14:05 -0800 (PST)
From: SevenBits <sevenbitstech@gmail.com>
Content-Type: multipart/signed;
	boundary="Apple-Mail=_A305ABA8-F54C-43BD-AB00-FFA549F3CC3B";
	protocol="application/pgp-signature"; micalg=pgp-sha512
Message-Id: <3B7CEF98-4265-4D20-A5B6-98697F9E5376@gmail.com>
Mime-Version: 1.0 (Mac OS X Mail 7.1 \(1827\))
Subject: Re: conflicting types for 'grub_list_push' on MinGW (include loop)
Date: Sat, 18 Jan 2014 12:13:55 -0500
References: <20140113221705.4fa58f60@opensuse.site>	<20140113183341.GA16811@riva.ucam.org>	<20140113234455.0dfb7b9b@opensuse.site>	<52D4620F.5000805@gmail.com>
	<20140115221412.721dbd2e@opensuse.site>
	<52DAB60E.7030106@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <52DAB60E.7030106@gmail.com>
X-Mailer: Apple Mail (2.1827)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c01::234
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
X-List-Received-Date: Sat, 18 Jan 2014 17:14:22 -0000


--Apple-Mail=_A305ABA8-F54C-43BD-AB00-FFA549F3CC3B
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8

On Jan 18, 2014, at 12:12 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko =
<phcoder@gmail.com> wrote:

> On 15.01.2014 19:14, Andrey Borzenkov wrote:
>> + *  Copyright (C) 2014  Free Software Foundation, Inc.
> please preserve copyright years when copying code around (just copying
> whole string and adding 2104 is fine)

I assume you meant 2014.

> Otherwise, go ahead.
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--Apple-Mail=_A305ABA8-F54C-43BD-AB00-FFA549F3CC3B
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment;
	filename=signature.asc
Content-Type: application/pgp-signature;
	name=signature.asc
Content-Description: Message signed with OpenPGP using GPGMail

-----BEGIN PGP SIGNATURE-----
Version: GnuPG/MacGPG2 v2.0.20 (Darwin)
Comment: GPGTools - http://gpgtools.org

iQEcBAEBCgAGBQJS2rZVAAoJEFbRvtGxmFPEP9kH/RKkREUTVV+HHtQM4s2tVaKK
wYTKsBiVYWTmU8W1MZkIlbKuCjvKFFtCF+/uDoe4o7jx2/VNrlTo7sqyBGERq5G/
t1Jjr0fsiTYJXv4A75e/Lgs2Dh/BSQT/Z3jjpRg2HQ2OGmwPWj2L+h8d2F/j8zeb
cb/nscWAzTpKLcoycKCKhv2kBvykq57hOEBJq11xqlU/8y/mZ792WCdmr7vH/U0Q
73vasFy1QWOMyYz5lGyr+PuHgXU3dcK0cLIEH4KZIt4BFv3Aat5lkMkoWq9f+r4S
vnd6/uTPpc89GwHvDf8Vh7dgMYRgmlQL5KXYndNEEDHMhMTYcxLuk2JowS3YgqQ=
=hBmU
-----END PGP SIGNATURE-----

--Apple-Mail=_A305ABA8-F54C-43BD-AB00-FFA549F3CC3B--

