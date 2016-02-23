Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aYGq9-00021o-R3
	for mharc-grub-devel@gnu.org; Tue, 23 Feb 2016 12:33:37 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38046)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aYGq7-00021d-GS
	for grub-devel@gnu.org; Tue, 23 Feb 2016 12:33:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aYGq2-00058q-I2
	for grub-devel@gnu.org; Tue, 23 Feb 2016 12:33:35 -0500
Received: from mail-lb0-x233.google.com ([2a00:1450:4010:c04::233]:36660)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aYGq2-00058j-9G
	for grub-devel@gnu.org; Tue, 23 Feb 2016 12:33:30 -0500
Received: by mail-lb0-x233.google.com with SMTP id x1so105038199lbj.3
	for <grub-devel@gnu.org>; Tue, 23 Feb 2016 09:33:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-type;
	bh=r5yvHKMBhUGawDGaOk0AenbzFD9frA5RvZIu3+RbzOA=;
	b=dlHS0Crt5aFAuVz9J2mQiBkRclhBQRDYMYNFAMt+CMwxYEdpa2PgUUjNru5bdqHsMO
	Unalra0toSOElY23w0Avyvwmaxk1zPtdoK4RZXCb53CVWQu0lOeeeDOCF/sqIcKDyLy1
	5RxgUos2svCyPZInNEB6M6NpnL1VCv5kBVkI7RcUww9A1Pde9cxdRDYYRdZKrs3l9S5p
	8/AcbY4T+QIFfiiZPZEUieIbuhPPXlibw5FOzPluTB/gnU0sqQe4r+tSOD0OIMQ5cfHb
	2Oo6DHFZhbCTzzUyTdVP5om4lg5ZJcjv5XA5Z6xmGMaUneliRr33o2RHrLbPOh/orh8t
	n/LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-type;
	bh=r5yvHKMBhUGawDGaOk0AenbzFD9frA5RvZIu3+RbzOA=;
	b=T57nroZJOVLrXINhWpWOWLhk93TJ3bPog1Bok32opDOc3VE1hXL7xEmperEsJiUMAn
	QNCnFvrrL3H+TmTMD8ZNq+LutvfTLjoUQxzr6iW3G9EWEwS07M3wFjob0uGmTY98RqU+
	6gEDCgcc03wI5/1HPbSalGArKIt/qVsUy/Y+MMMUecnhZFrQhW9RibvxpQXT7fs6lewO
	KkvBDgY7bwXW9GDLSqqoqSQMt0VBHXqXHDioD+vJLsinS6M/40IkHK6SxTWFIjxFkAV6
	zWrG2Qoxigbd/jkrqom1Rg/BvsHhde/ndviLcD2OoJu9gouvvOdjN3CV+ZZUu+U4DNOQ
	Ed7A==
X-Gm-Message-State: AG10YOT36yGGyiR7Y4fydN5DXPUdaHhTjxlZK5ws40/D/sOyDZ+MJblwUEurl83gfHfjvg==
X-Received: by 10.112.13.193 with SMTP id j1mr13334858lbc.24.1456248809508;
	Tue, 23 Feb 2016 09:33:29 -0800 (PST)
Received: from [192.168.1.41] (ppp109-252-76-159.pppoe.spdop.ru.
	[109.252.76.159])
	by smtp.gmail.com with ESMTPSA id wj2sm4112348lbb.5.2016.02.23.09.33.28
	for <grub-devel@gnu.org> (version=TLSv1/SSLv3 cipher=OTHER);
	Tue, 23 Feb 2016 09:33:28 -0800 (PST)
Subject: Re: [PATCH] U-Boot self-relocatable images
To: grub-devel@gnu.org
References: <56CC35D6.4010108@gmail.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <56CC97E4.6090100@gmail.com>
Date: Tue, 23 Feb 2016 20:33:24 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Thunderbird/38.5.1
MIME-Version: 1.0
In-Reply-To: <56CC35D6.4010108@gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="IgT4qW5xEo6OS4cEVhhwX4MpcJfD6sNEF"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c04::233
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
X-List-Received-Date: Tue, 23 Feb 2016 17:33:36 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--IgT4qW5xEo6OS4cEVhhwX4MpcJfD6sNEF
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

23.02.2016 13:35, Vladimir '=CF=86-coder/phcoder' Serbinenko =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:
> Currently to compile arm-uboot port for a different platform you need t=
o
> relink it at new address with modifying source code. This set of patche=
s
> changes to U-boot in-place loading and images that relocate themselves.=

> I'd be interested in opinion of ARM guys
>=20
>=20

Does http://git.savannah.gnu.org/cgit/grub.git/log/?h=3Dphcoder/arm
contain the same set of patches?



--IgT4qW5xEo6OS4cEVhhwX4MpcJfD6sNEF
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.22 (GNU/Linux)

iEYEARECAAYFAlbMl+cACgkQR6LMutpd94y35gCcCxVQW4/93O7l+IdeBuxVOvxe
oIYAnRMeh1MWGgBD8pPy2BPPsQTE2AUi
=P7Mg
-----END PGP SIGNATURE-----

--IgT4qW5xEo6OS4cEVhhwX4MpcJfD6sNEF--

