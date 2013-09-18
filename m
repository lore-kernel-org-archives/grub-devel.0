Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VMGGR-0006Ks-Sz
	for mharc-grub-devel@gnu.org; Wed, 18 Sep 2013 07:49:47 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39988)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VMGGP-0006KR-Bc
	for grub-devel@gnu.org; Wed, 18 Sep 2013 07:49:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VMGGL-0003Xj-NG
	for grub-devel@gnu.org; Wed, 18 Sep 2013 07:49:45 -0400
Received: from mail-we0-x22f.google.com ([2a00:1450:400c:c03::22f]:38336)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VMGGL-0003Xb-FS
	for grub-devel@gnu.org; Wed, 18 Sep 2013 07:49:41 -0400
Received: by mail-we0-f175.google.com with SMTP id q59so6276346wes.20
	for <grub-devel@gnu.org>; Wed, 18 Sep 2013 04:49:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=jrwLQY5/aPpTu3qphWsI6/JrnpZh6mCITaizrra0mhU=;
	b=x3gk50992ATwE9PN6BEVFNuR3meiWXYT/Pxfs9X+rMqgasH8hwAsn9WI6lgPsZpoht
	QTvkOVITqi4lDzRRECS6UltpyBZFVFzW2y7bpbgYdKhEp9Zq4B3GTUdXFuA57LGpUnnN
	4V8Q692kalb2u58Vio5JyvET9Q4lqayBUv2WFDzmudtjtaygeM5PwMWLjY/SL9pC0wXm
	Nk8iUVg5m+RtmCtS9MQHWZ3pIgqbNOtfxnYtVeEyIdSReitXSZF+yVbatddoPkktGYMw
	aLEFEK0IxGQL8hLvx+S524H0TEoMmgo9TiKM4HoCZu5MdZWr92mhnud4bTceXZ7Wtk0v
	GSyA==
X-Received: by 10.194.75.165 with SMTP id d5mr31194654wjw.18.1379504980551;
	Wed, 18 Sep 2013 04:49:40 -0700 (PDT)
Received: from ?IPv6:2001:67c:10ec:3ec2:8000::1c14?
	([2001:67c:10ec:3ec2:8000::1c14]) by mx.google.com with ESMTPSA id
	dq11sm11089574wid.3.1969.12.31.16.00.00
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Wed, 18 Sep 2013 04:49:39 -0700 (PDT)
Message-ID: <52399352.2020705@gmail.com>
Date: Wed, 18 Sep 2013 13:49:38 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130821 Icedove/17.0.8
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: GRUB2 on OpenBSD 5.3-amd64: linking problem
References: <201308091537.37473.Ilya_Bakulin@genua.de>
	<52150FC5.3040109@gmail.com> <52165590.4050207@gmail.com>
	<201308231126.22583.Ilya_Bakulin@genua.de>
	<52172BDA.4030409@gmail.com> <5220D779.9040106@cpan.org>
In-Reply-To: <5220D779.9040106@cpan.org>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2BUPJIHCUFPRWBFIKXJWE"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::22f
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
X-List-Received-Date: Wed, 18 Sep 2013 11:49:46 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2BUPJIHCUFPRWBFIKXJWE
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 30.08.2013 19:33, Douglas Ray wrote:
>=20
> calomel.org asserts that, as of OpenBSD 5.1, all their random devices
> use the arc4 library;  /dev/urandom now gives as good as /dev/arandom.
This is good enough. We are not crypto society which goes into security
holes in other software. Also impact of bad random is minor in GRUB
case. If X is considered the right to get random on given OS then it's ok=
=2E


------enig2BUPJIHCUFPRWBFIKXJWE
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.14 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlI5k1IACgkQNak7dOguQglF2AD9Hom+Cyzdizn8gX/oMu6X5jHl
sP37ATGqOux/SrMO/FIA/1BB6z23UzBsn3nG3ezr+3e+95EvBAybFrnqKpJenopu
=KP/t
-----END PGP SIGNATURE-----

------enig2BUPJIHCUFPRWBFIKXJWE--

