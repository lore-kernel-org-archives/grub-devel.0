Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vv63l-0004Ux-Ff
	for mharc-grub-devel@gnu.org; Mon, 23 Dec 2013 09:00:41 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44684)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vv63d-0004UH-2g
	for grub-devel@gnu.org; Mon, 23 Dec 2013 09:00:38 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vv63W-0004A6-7E
	for grub-devel@gnu.org; Mon, 23 Dec 2013 09:00:32 -0500
Received: from mail-ea0-x232.google.com ([2a00:1450:4013:c01::232]:64208)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vv63W-00049p-0s
	for grub-devel@gnu.org; Mon, 23 Dec 2013 09:00:26 -0500
Received: by mail-ea0-f178.google.com with SMTP id d10so2339352eaj.23
	for <grub-devel@gnu.org>; Mon, 23 Dec 2013 06:00:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=e3sQlU4xgeuW10k0Xp9DO2NYElj6gI/zZAWdRfR1ba4=;
	b=vLhQIfwFuT6YxqGnDmhVG2TF/eBCMfMm4Hb5zcxj90v/lY9BxZwy7PJ4NJruVPsCEm
	vz9P1oPWrcY+/1KwIKXJt+0tvXK5c869nlzKihEPeQPugH+LyQwwr3H0M/bkoDwx9GDA
	nJEZ1npgDecooeC/Nk+eMoU7K86otdf/J/EJWP02uM8Gbvg/AY0PdZiyP4K1oeiJWFyZ
	2EHlzPUDDEdDRZH3OiC/XTB3XXNHlzXw6hDk4UyvIlkMKbjcCMz2vaoTD+q25CuS5iw8
	FjUxGEZD4I3wL0is6RzQqZBHkmr/U9Kdt7DNdtpS8JfAK0zf7X2MAcY3NKWYAgogz6e1
	P9Bg==
X-Received: by 10.14.100.4 with SMTP id y4mr20793201eef.40.1387807224786;
	Mon, 23 Dec 2013 06:00:24 -0800 (PST)
Received: from [192.168.43.150] (60-225.197-178.cust.bluewin.ch.
	[178.197.225.60]) by mx.google.com with ESMTPSA id
	g47sm45849810eeo.19.2013.12.23.06.00.22 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 23 Dec 2013 06:00:23 -0800 (PST)
Message-ID: <52B841F3.6030802@gmail.com>
Date: Mon, 23 Dec 2013 15:00:19 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131103 Icedove/17.0.10
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: "Decompressor is too big" building i386-pc image on Cygwin
References: <CAA91j0Vot==0Sn9oiLWX7MHDKn28T5uOfVSK7t1iQHy+m247Zw@mail.gmail.com>
In-Reply-To: <CAA91j0Vot==0Sn9oiLWX7MHDKn28T5uOfVSK7t1iQHy+m247Zw@mail.gmail.com>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="kFdsSNnu2SGsdms6vB3SINE8QLnmCLiEF"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::232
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
X-List-Received-Date: Mon, 23 Dec 2013 14:00:38 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--kFdsSNnu2SGsdms6vB3SINE8QLnmCLiEF
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 23.12.2013 13:42, Andrey Borzenkov wrote:
> bor@server ~/grub-2.02~beta1
> $ ./grub-mkimage -d grub-core -O i386-pc -o grub.img
> ./grub-mkimage: error: Decompressor is too big.
>=20
> bor@server ~/grub-2.02~beta1
> $ ls -l grub-core/*_decompress.img
> -rwxr-xr-x 1 bor None 3604 Dec 23 15:53 grub-core/lzma_decompress.img
>=20
> bor@server ~/grub-2.02~beta1
> $
>=20
> Well, 3604 is indeed more than size it checks (0x9000 - 0x8200 =3D=3D
> 3584). As I definitely can use beta1 on Linux for the same platform,
> it looks like Cygwin related?
>=20

It has a .rdata section with following contents:
Contents of section .rdata:
 9000 4743433a 2028474e 55292034 2e382e32  GCC: (GNU) 4.8.2
 9010 00000000
We'll need to find an option to inhibit this
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--kFdsSNnu2SGsdms6vB3SINE8QLnmCLiEF
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlK4QfMACgkQmBXlbbo5nOu5kgEAhD/fMG/KY74sjbFvc1S0OAZP
aUfHjdMAocqE+ahYARMBAKQP+9d3Z+9fsTx3FtKwAYH63+1VQatnnOTAI6GqjY0Z
=7vOD
-----END PGP SIGNATURE-----

--kFdsSNnu2SGsdms6vB3SINE8QLnmCLiEF--

