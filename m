Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Sxxfs-0002Ue-7i
	for mharc-grub-devel@gnu.org; Sun, 05 Aug 2012 06:03:04 -0400
Received: from eggs.gnu.org ([208.118.235.92]:34863)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Sxxfp-0002UR-G7
	for grub-devel@gnu.org; Sun, 05 Aug 2012 06:03:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Sxxfo-0004N9-C8
	for grub-devel@gnu.org; Sun, 05 Aug 2012 06:03:01 -0400
Received: from mail-wi0-f177.google.com ([209.85.212.177]:43257)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Sxxfo-0004N3-6l
	for grub-devel@gnu.org; Sun, 05 Aug 2012 06:03:00 -0400
Received: by wibhm11 with SMTP id hm11so625190wib.12
	for <grub-devel@gnu.org>; Sun, 05 Aug 2012 03:02:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=qyJmsXeficUQ6657xAn3dppan/SHx2yBeA/zYD5lTzU=;
	b=mQe3izSI9mqw69KG8Ol8wFFK4hocOEHMjzK6Cj8G9YQpxi1i4YSXyOc9qtdHDXOYBk
	a1Gf5sQk+eAw/vOigoIxaIkyAeQxWzkCZUSn1u7NnXNRVi9Fe1dM/O/ydsVckwCOx9bt
	6oeZajtfOv97lAO7LhMCe/O4BVpDRj6DuPoE7QG1y3exIjKQ/PjhiEObyrGxxu9Htf3G
	Xeff2LB/vGre49VAljLMGdoWqkPwlKeSmCMGakgaabO8FjNH/s1iIPQ61GsUmfCJfpdv
	4Jx2Fx/xNa3q2dof77QNorSgU2bXBVYFLLuIAP57qAI5vX17zSMdIaKwMvbaeIPY/6dv
	MrHA==
Received: by 10.180.83.66 with SMTP id o2mr10003102wiy.14.1344160979344;
	Sun, 05 Aug 2012 03:02:59 -0700 (PDT)
Received: from debian.x201.phnet (9-165.79-83.cust.bluewin.ch. [83.79.165.9])
	by mx.google.com with ESMTPS id
	bc2sm12800620wib.0.2012.08.05.03.02.58
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sun, 05 Aug 2012 03:02:58 -0700 (PDT)
Message-ID: <501E44D1.2010301@gmail.com>
Date: Sun, 05 Aug 2012 12:02:57 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.5) Gecko/20120624 Icedove/10.0.5
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Strengthen the test for working -nostdinc -isystem
References: <5018684B.30803@gmail.com>
In-Reply-To: <5018684B.30803@gmail.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig34C0FC77686ED3096C611876"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.212.177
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
X-List-Received-Date: Sun, 05 Aug 2012 10:03:02 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig34C0FC77686ED3096C611876
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 01.08.2012 01:20, Gr=C3=A9goire Sutre wrote:

> This prevents configure from believing that -nostdinc -isystem
> works in some cases where it doesn't (NetBSD with non-native
> gcc 4.4).
>=20
> The patch simply adds the requirement that #include <stddef.h>
> works with -nostdinc -isystem.
>=20

Go ahead.

> Gr=C3=A9goire
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enig34C0FC77686ED3096C611876
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlAeRNEACgkQNak7dOguQglEuQEAqlGGNyaiD0Z/2+Ug6vcmsIDw
R7pigyMcYkrRetDeKTAA/jey+xE3dRYlnWkvTpY2yOeWScQQSTyJA7fMU9FcJiSg
=lprG
-----END PGP SIGNATURE-----

--------------enig34C0FC77686ED3096C611876--

