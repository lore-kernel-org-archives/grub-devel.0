Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Xpgi8-0000jr-Ib
	for mharc-grub-devel@gnu.org; Sat, 15 Nov 2014 12:00:32 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42545)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Xpgi4-0000h6-Lg
	for grub-devel@gnu.org; Sat, 15 Nov 2014 12:00:29 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Xpgi3-0005Mh-NO
	for grub-devel@gnu.org; Sat, 15 Nov 2014 12:00:28 -0500
Received: from mail-wi0-x236.google.com ([2a00:1450:400c:c05::236]:38096)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Xpgi3-0005MM-Dt
	for grub-devel@gnu.org; Sat, 15 Nov 2014 12:00:27 -0500
Received: by mail-wi0-f182.google.com with SMTP id h11so5439201wiw.3
	for <grub-devel@gnu.org>; Sat, 15 Nov 2014 09:00:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=Nq1nG8Z1qZYdcZHINkp9XhvC6DQdVW1Svn4e90NpAUI=;
	b=ODiQeogj95XYiJ1WdWdjssV/RKQ+KB2DtF4QAOANAw1d5m1+CyGitX+4ppWEdtq/uI
	/p6iyhHQVsKnzYylCIgcSLMdVjv5uTjISkxjBcHyFEaMIsR4P8YOgdqOZAhj5LNqTToS
	NGYmEnL5zXyxz2X6kovTm7unaZUZ4oZEbvHGElFPBMOXek3DE4SX8cfwV3UwCyvhWj7I
	S/9LJ+VdI2h7ODjGT7qUr3tWz48Jx3lR7yXleWh9wap8vRZloXAf8XIhKFci35o4QFhP
	Dusw5So7A15Nj+VcC9Rx8Sb6+OhNFcDuhgpfdpvxYUryQv/HSGlb3DWUtvsv0v4AkSpP
	44eA==
X-Received: by 10.194.170.232 with SMTP id ap8mr24326159wjc.2.1416070826191;
	Sat, 15 Nov 2014 09:00:26 -0800 (PST)
Received: from ?IPv6:2a02:1205:501d:9210:863a:4bff:fe50:abc4?
	([2a02:1205:501d:9210:863a:4bff:fe50:abc4])
	by mx.google.com with ESMTPSA id nc11sm2741220wic.0.2014.11.15.09.00.24
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 15 Nov 2014 09:00:25 -0800 (PST)
Message-ID: <5467869F.8060500@gmail.com>
Date: Sat, 15 Nov 2014 18:00:15 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Icedove/31.2.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: REISER4 GRUB2 MODULE
References: <CAPtyVpEVx8ms+hWuPaFDR5M8W-hc==Nh1vV7mFM0OB2bpum5Ag@mail.gmail.com>
In-Reply-To: <CAPtyVpEVx8ms+hWuPaFDR5M8W-hc==Nh1vV7mFM0OB2bpum5Ag@mail.gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="1XSMiU7HoNVsXo93nvqHDnKUceHrEpuXf"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::236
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
X-List-Received-Date: Sat, 15 Nov 2014 17:00:29 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--1XSMiU7HoNVsXo93nvqHDnKUceHrEpuXf
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 11.11.2014 09:30, Ga Da wrote:
> I would like to bring to the attention of grub2 developers an
> opportunity to be the first to produce a REISER4 module for linux users=

> everywhere?
>=20
Sure, write a patch and send it.
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--1XSMiU7HoNVsXo93nvqHDnKUceHrEpuXf
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1

iF4EAREKAAYFAlRnhqgACgkQmBXlbbo5nOsTtAD8DSXMl9ydKn8Gzps8HQPzU+NH
D7/7xpvYQiHvYqt4DdsA/Az/ui1fn6BO+/fK9hZtTmgnpre2K4dNME30vNdLsZZ6
=q4Vx
-----END PGP SIGNATURE-----

--1XSMiU7HoNVsXo93nvqHDnKUceHrEpuXf--

