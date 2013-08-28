Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VEjRT-0003MM-Lp
	for mharc-grub-devel@gnu.org; Wed, 28 Aug 2013 13:22:03 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44100)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VEjRJ-0003GT-3C
	for grub-devel@gnu.org; Wed, 28 Aug 2013 13:22:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VEjRA-0003Hv-MT
	for grub-devel@gnu.org; Wed, 28 Aug 2013 13:21:53 -0400
Received: from mail-ea0-x230.google.com ([2a00:1450:4013:c01::230]:34506)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VEjRA-0003Hq-El
	for grub-devel@gnu.org; Wed, 28 Aug 2013 13:21:44 -0400
Received: by mail-ea0-f176.google.com with SMTP id q16so3085734ead.21
	for <grub-devel@gnu.org>; Wed, 28 Aug 2013 10:21:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=n1zfv+BrFZ8guNXzf7668ZVUJqrNMfTJUjwXMmx1Llg=;
	b=VmpgJYIgxpGhwFh54eHaJQ7gniD1JVXnPVH2az04bjcanw3RvhVwAwWG6SwT5hF7yZ
	4cQgeVfaH+b5TO9u/kHQjKmO5OQkxRSzzmVE+hG/hGWwUeFP5KRGImiHdd2cwVkiqNgm
	8t8xtil///Qll1MLyeKled00Gi15xtyVjW+32Vavi+f44z7DbtEppiooC8+hNYlZEHpQ
	Xtdg65E5g03fug0K/82xSzVgTxC0wASgxhYS7sKDrPi98UeeXhJE0HsYoNBFwYwGJko8
	3Lp30XkxYfMyl9NJJURDHxSN7sA1SOUxRo09/gL+IvSVy+NGyS8R+8j+2ISudZOsasco
	kgDw==
X-Received: by 10.14.127.4 with SMTP id c4mr4149494eei.61.1377710503751;
	Wed, 28 Aug 2013 10:21:43 -0700 (PDT)
Received: from [192.168.1.113] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id d8sm39095973eeh.8.1969.12.31.16.00.00
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Wed, 28 Aug 2013 10:21:43 -0700 (PDT)
Message-ID: <521E31A6.8070205@gmail.com>
Date: Wed, 28 Aug 2013 19:21:42 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130821 Icedove/17.0.8
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub2 boot freedos kernel.sys
References: <CAPSTsksNaYcSDPCkz0NoyjgJu784oLBz0bduzo4MH-AMK4pNQA@mail.gmail.com>
In-Reply-To: <CAPSTsksNaYcSDPCkz0NoyjgJu784oLBz0bduzo4MH-AMK4pNQA@mail.gmail.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2ERBCFVJFMQDLDWNXOVLP"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::230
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
X-List-Received-Date: Wed, 28 Aug 2013 17:22:01 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2ERBCFVJFMQDLDWNXOVLP
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 28.08.2013 11:04, Beeblebrox wrote:
>    chainloader --ebx=3D0x0180 (hd0,1)/boot/freedos/kernel.sys
The command to load freedos kernel is "freedos". It can load kernel from
any place accessible by GRUB. As to what FreeDOS kernel expects in order
to load the rest you have to consult FreeDOS documenttion or contact
their devs.
FreeDOS requirement may or may not be different from IBM-/MS-DOS
requirements as described by Lennart. You can always modify FreeDOS to
suit your needs: you have full source.


------enig2ERBCFVJFMQDLDWNXOVLP
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.14 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlIeMaYACgkQNak7dOguQgmyfAD/XVIprwyZazEk7POnvWXx27JQ
5dK1cF7wV+AnNsMiV0wA+wd7NRDFo/SqoDXDT+TLWz1q6tZqALopLaYis0L3THdE
=2sb0
-----END PGP SIGNATURE-----

------enig2ERBCFVJFMQDLDWNXOVLP--

