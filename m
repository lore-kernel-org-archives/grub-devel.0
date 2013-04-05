Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UO58e-0000tf-Mq
	for mharc-grub-devel@gnu.org; Fri, 05 Apr 2013 07:49:00 -0400
Received: from eggs.gnu.org ([208.118.235.92]:48728)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UO58T-0000qw-2w
	for grub-devel@gnu.org; Fri, 05 Apr 2013 07:48:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UO58J-0002XZ-9y
	for grub-devel@gnu.org; Fri, 05 Apr 2013 07:48:49 -0400
Received: from mail-ea0-x229.google.com ([2a00:1450:4013:c01::229]:34957)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UO58I-0002XJ-Vr
	for grub-devel@gnu.org; Fri, 05 Apr 2013 07:48:39 -0400
Received: by mail-ea0-f169.google.com with SMTP id n15so1376177ead.28
	for <grub-devel@gnu.org>; Fri, 05 Apr 2013 04:48:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=lpjFW0X4ugY/gE/z/9HWGUFYnGlH8jBoMP5qDLpxelA=;
	b=zRHcYjs6rIO0E1QvuEhurY2xE2udDSi2jJPFNAnJtrempzhYJj5jF8OJQhHkctfifL
	1N6xhTilbXGvBBPEnEl8nIrxPiLpdCmhUlGkFwgcVqSjQIjOHYQfFlPj9ecOkC9d/c28
	A6RtKyE27vsFxo1iGY+fUJVsA+3dDi++RuAy5DRw3bK38yhay/OANgHF0a5znwqU2XRM
	RPmzLGoAxIeCXps4+xDuy2k6FaphdV6cJEmiNkZ0l2itHlTV2QyeodcFaYTvWDb6MF61
	I9iCR23a2mkz9lIRGLRdvQP4kZNZXfw9qKTsRpnHKzPGdCa/OXRFynY4vRYCVrxygfhT
	cZ3A==
X-Received: by 10.14.210.132 with SMTP id u4mr8385180eeo.19.1365162518019;
	Fri, 05 Apr 2013 04:48:38 -0700 (PDT)
Received: from debian.x201.phnet (45-233.197-178.cust.bluewin.ch.
	[178.197.233.45])
	by mx.google.com with ESMTPS id ca4sm14977675eeb.15.2013.04.05.04.48.35
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Fri, 05 Apr 2013 04:48:37 -0700 (PDT)
Message-ID: <515EBA12.5020600@gmail.com>
Date: Fri, 05 Apr 2013 13:48:34 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.12) Gecko/20130116 Icedove/10.0.12
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] make autogen.sh work on tardist again
References: <1365161428-8455-1-git-send-email-arvidjaar@gmail.com>
In-Reply-To: <1365161428-8455-1-git-send-email-arvidjaar@gmail.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigD2FE49329D19575A7D035AAF"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::229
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
X-List-Received-Date: Fri, 05 Apr 2013 11:48:59 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigD2FE49329D19575A7D035AAF
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Please includew ChangeLog entry
On 05.04.2013 13:30, Andrey Borzenkov wrote:

> bor@opensuse:~/build/grub/foo/grub-2.00> ./autogen.sh=20
> Importing unicode...
> Importing libgcrypt...
> WARNING: grub-core/lib/libgcrypt-grub already exists
> WARNING: grub-core/lib/libgcrypt-grub/cipher already exists
> WARNING: grub-core/lib/libgcrypt-grub/mpi already exists
> WARNING: grub-core/lib/libgcrypt-grub/src already exists
> ./autogen.sh: line 16: grub-core/lib/libgcrypt/src/gcrypt.h.in: ??? ???=
??? ????? ??? ????????
> bor@opensuse:~/build/grub/foo/grub-2.00> cp ~/src/grub/grub-core/lib/li=
bgcrypt/src/gcrypt.h.in grub-core/lib/libgcrypt/src/gcrypt.h.in
> bor@opensuse:~/build/grub/foo/grub-2.00> ./autogen.sh Importing unicode=
=2E..
> Importing libgcrypt...
> WARNING: grub-core/lib/libgcrypt-grub already exists
> WARNING: grub-core/lib/libgcrypt-grub/cipher already exists
> WARNING: grub-core/lib/libgcrypt-grub/mpi already exists
> WARNING: grub-core/lib/libgcrypt-grub/src already exists
> sed: ?????????? ??????? ???? util/import_gcrypth.sed: ??? ?????? ????? =
??? ????????
>=20
> Signed-off-by: Andrey Borzenkov <arvidjaar@gmail.com>
>=20
> ---
>  conf/Makefile.extra-dist | 2 ++
>  1 file changed, 2 insertions(+)
>=20
> diff --git a/conf/Makefile.extra-dist b/conf/Makefile.extra-dist
> index c862206..2e36500 100644
> --- a/conf/Makefile.extra-dist
> +++ b/conf/Makefile.extra-dist
> @@ -31,11 +31,13 @@ EXTRA_DIST +=3D $(shell find $(top_srcdir)/include =
-name '*.h')
>  EXTRA_DIST +=3D $(shell find $(top_srcdir)/grub-core/lib -name '*.h')
>  EXTRA_DIST +=3D $(shell find $(top_srcdir)/grub-core/gnulib -name '*.h=
')
>  EXTRA_DIST +=3D grub-core/efiemu/runtime/config.h
> +EXTRA_DIST +=3D grub-core/lib/libgcrypt/src/gcrypt.h.in
> =20
>  EXTRA_DIST +=3D grub-core/lib/LzmaDec.c
> =20
>  EXTRA_DIST +=3D BUGS
>  EXTRA_DIST +=3D util/i386/efi/grub-dumpdevtree
> +EXTRA_DIST +=3D util/import_gcrypth.sed
> =20
>  EXTRA_DIST +=3D m4/gnulib-cache.m4
>  EXTRA_DIST +=3D m4/glibc2.m4




--------------enigD2FE49329D19575A7D035AAF
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlFeuhIACgkQNak7dOguQglm0AD/XtEhrLpGJDuF/R9kVAcyGoy+
Rf2flf0LrFaq2Fil5zoA/RYtInGtPU5VsAbKrqXd865mfCWzNE6evV5l7V6qY77s
=rdPj
-----END PGP SIGNATURE-----

--------------enigD2FE49329D19575A7D035AAF--

