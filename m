Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VfboM-0005OP-Dm
	for mharc-grub-devel@gnu.org; Sun, 10 Nov 2013 15:40:46 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36514)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VfboF-0005Gr-8Y
	for grub-devel@gnu.org; Sun, 10 Nov 2013 15:40:43 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VfboA-0003Ie-8M
	for grub-devel@gnu.org; Sun, 10 Nov 2013 15:40:39 -0500
Received: from mail-ee0-x22d.google.com ([2a00:1450:4013:c00::22d]:58283)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vfbo9-0003IW-Ts
	for grub-devel@gnu.org; Sun, 10 Nov 2013 15:40:34 -0500
Received: by mail-ee0-f45.google.com with SMTP id c4so530569eek.4
	for <grub-devel@gnu.org>; Sun, 10 Nov 2013 12:40:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:content-type;
	bh=XLHWQiOj6/YIUgbcWRj1KL3TT1F/AUECgGjm/hpXjxI=;
	b=OvXWqqM50bS+K9a97XUutmH7wpCSAzQVkXkvH9EJSHE5eNIOU5xBpqDIvUHScH1FQ3
	OZHXtckU9OFDGuvYg5YkRTgIkUOeD1oTy4+RUfj/+JUg2gJNDYwaEtq99AiAHcDqAi67
	6hE8nR+9tx6HjzyEkIN4eC1+TeFESOI0gtyyPdgbcenelCf1EaMrpc2NiZl5kleOA10O
	T/ZX9xUkb2ADWpJDM4vn7oPDFDmUQ6IV0uSqrDuthsHiiW02fYDFyepi04blQoYf6wOE
	Vof4I7Vjyq57VwAQ7GSWqD1yW2SuCdEAa59TWQmnh9Ln7LJwv3Vi01v0IvoC7bvXP2ZI
	Nq8Q==
X-Received: by 10.15.94.201 with SMTP id bb49mr31090224eeb.23.1384116033013;
	Sun, 10 Nov 2013 12:40:33 -0800 (PST)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id
	v45sm53577259eef.11.2013.11.10.12.40.31 for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 10 Nov 2013 12:40:32 -0800 (PST)
Message-ID: <527FEF3D.1050906@gmail.com>
Date: Sun, 10 Nov 2013 21:40:29 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] remove dependency on /boot/config-* in grub.d/20_linux_xen
References: <20130715180006.GA2433@phenom.dumpdata.com>
In-Reply-To: <20130715180006.GA2433@phenom.dumpdata.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2OFPMHPTVRQSTBPSAXLMH"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::22d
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
X-List-Received-Date: Sun, 10 Nov 2013 20:40:44 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2OFPMHPTVRQSTBPSAXLMH
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 15.07.2013 20:00, Konrad Rzeszutek Wilk wrote:
> Hey,
>=20
> There is a discussion on the linux-kernel mailing list in which the
> Linus states that "if you depend on any config file, you're broken
> by definition" (https://lkml.org/lkml/2013/7/15/368).
>=20
Please try my grub_file branch:
http://git.savannah.gnu.org/cgit/grub.git/log/?h=3Dphcoder/grub_file
It should do what you want.


------enig2OFPMHPTVRQSTBPSAXLMH
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJ/7z4ACgkQmBXlbbo5nOve3gD/a9I9TnyMSc1kjkHHGAjQpS0Q
Ok/kHADDBXHHZe1vkl4A/j8FcdVBbEPPESjOGMqbpqF9Weck8zMltoe/Qz2Yc8SC
=/OCG
-----END PGP SIGNATURE-----

------enig2OFPMHPTVRQSTBPSAXLMH--

