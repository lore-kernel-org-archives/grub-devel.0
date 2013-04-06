Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UOZ7C-0006P2-E8
	for mharc-grub-devel@gnu.org; Sat, 06 Apr 2013 15:49:30 -0400
Received: from eggs.gnu.org ([208.118.235.92]:53022)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UOZ73-0006OJ-U5
	for grub-devel@gnu.org; Sat, 06 Apr 2013 15:49:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UOZ6x-0002eg-If
	for grub-devel@gnu.org; Sat, 06 Apr 2013 15:49:21 -0400
Received: from mail-ea0-x22f.google.com ([2a00:1450:4013:c01::22f]:35773)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UOZ6x-0002ca-65
	for grub-devel@gnu.org; Sat, 06 Apr 2013 15:49:15 -0400
Received: by mail-ea0-f175.google.com with SMTP id r16so1724605ead.20
	for <grub-devel@gnu.org>; Sat, 06 Apr 2013 12:49:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=K6GUUQBqRZOulMjlbjw/tyyu35wXLOrgAbTOvfZhcVM=;
	b=kNgLGVq02REUUEFJPIRAlN7YhznSMlWQXnISMm/QgoIwEKWrPModuLq667DwP5Wiyk
	/i+DM3UHRCrDKSnB8KHGRiSpOEB/xyNssuGYTjjHZajwhcrlVkfOLmG+XmJaBzLMeCyQ
	yiQMGw84co7Y4/C8/fD823LlglPLvLqL54CPhJDzKE0QcvquO0rc4U4L8x6Vc03ttU2p
	IhJo/Ee5GZRVXhxrxSQ1IZNwfVMs3ppxfCJvmybVG6A1PI9s6hHwxQtZKVywDos9CYXg
	dfWEh8Og54DPh7NgATip3a98ryYI8ASsizWyh8/VHt41mrZTU8D/Br6ehbVb9LB/PNCO
	NqTA==
X-Received: by 10.14.207.200 with SMTP id n48mr19836464eeo.4.1365277754382;
	Sat, 06 Apr 2013 12:49:14 -0700 (PDT)
Received: from debian.x201.phnet (245-188.1-85.cust.bluewin.ch. [85.1.188.245])
	by mx.google.com with ESMTPS id 44sm22652640eek.5.2013.04.06.12.49.13
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 06 Apr 2013 12:49:13 -0700 (PDT)
Message-ID: <51607C38.7010101@gmail.com>
Date: Sat, 06 Apr 2013 21:49:12 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.12) Gecko/20130116 Icedove/10.0.12
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] docs/grub-dev.texi: Fix out of place @itemize and fix
	makeinfo warnings
References: <95B3256D-334D-45E6-AE41-5A1BD5FDBB02@gmail.com>
In-Reply-To: <95B3256D-334D-45E6-AE41-5A1BD5FDBB02@gmail.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigDDF9615367231B51A726CC36"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::22f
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
X-List-Received-Date: Sat, 06 Apr 2013 19:49:28 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigDDF9615367231B51A726CC36
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 04.04.2013 22:19, Bryan Hundven wrote:

> In @node Bitmap_API, @itemize is not in the @subsection, and causes mak=
einfo to return 1.

I wasn't able to reproduce this. At all.

> Fix this and move sections in the texi to match the menu order to get r=
id of the warnings.
>=20

It's better to change menu to match, than the other way round.

> I'm new to bzr and contributing to grub. This unified patch applies aga=
inst trunk/grub.
>=20
> I've looked around and found a contribution workflow from 2010 in the M=
L archives, and followed those directions. If there is a better way, plea=
se advise.
>=20
> Thanks,
>=20
> -Bryan
>=20
>=20
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel




--------------enigDDF9615367231B51A726CC36
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlFgfDgACgkQNak7dOguQgnNlQEAtggUV9uzZ5lCBrJUD/U/2ItI
L3s3lMM9UOw6zYgKi4EBAJsJk4C/dzxTl2s02spx/qscizNmonJA+CJL0O0WuhUz
=VOge
-----END PGP SIGNATURE-----

--------------enigDDF9615367231B51A726CC36--

