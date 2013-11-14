Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vh3WB-0003wG-H2
	for mharc-grub-devel@gnu.org; Thu, 14 Nov 2013 15:27:59 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52785)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vh3W1-0003vE-BJ
	for grub-devel@gnu.org; Thu, 14 Nov 2013 15:27:57 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vh3Vs-0004IS-TW
	for grub-devel@gnu.org; Thu, 14 Nov 2013 15:27:49 -0500
Received: from mail-wg0-x236.google.com ([2a00:1450:400c:c00::236]:54288)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vh3Vs-0004IG-MV
	for grub-devel@gnu.org; Thu, 14 Nov 2013 15:27:40 -0500
Received: by mail-wg0-f54.google.com with SMTP id y10so2573815wgg.21
	for <grub-devel@gnu.org>; Thu, 14 Nov 2013 12:27:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=xwsqJ/P0lZYB8bZC3NRGmx77bxT8wJ0LF8jClTt7N+Q=;
	b=mAeT7QUQ2Xw04MDvxet91EYKw/6UmHvT2a8bxYcwCSXQvQThrvre0M0jZmRUijaOct
	rEkKMSJWvL3PtOHgYpPQjJIL5XRhXEwcWVYQUv1uYaEcUQtiV6iiMY6L+J3RSuiJQ32W
	tEzJ/VBIbmQ+OOqR6eB9ApGLytflWaBsuARDVjnlefQdkqM02PCAWDdPdU75Y80xFdR3
	bxeyKAhu9OsaRdYNaVUZXM2TML4XaIfNcVSmktgKRFlEzh+Ldm2zB3MUXovhayYv6kqp
	vDdsZfDHdK9zDrzVw8qVC9i47IcOGRH9jp0KJD0t3jIv8FsMN6evoxMZzQexfzuUi7rI
	RU5A==
X-Received: by 10.180.210.134 with SMTP id mu6mr4547689wic.37.1384460858958;
	Thu, 14 Nov 2013 12:27:38 -0800 (PST)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id 44sm2898271eek.5.2013.11.14.12.27.37
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Thu, 14 Nov 2013 12:27:37 -0800 (PST)
Message-ID: <52853239.3060205@gmail.com>
Date: Thu, 14 Nov 2013 21:27:37 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] add grub-core/tests/signatures.h to distfiles
References: <1384459185-25527-1-git-send-email-arvidjaar@gmail.com>
In-Reply-To: <1384459185-25527-1-git-send-email-arvidjaar@gmail.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2ASDIHHJVXLVTVEQLKIQW"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::236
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
X-List-Received-Date: Thu, 14 Nov 2013 20:27:57 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2ASDIHHJVXLVTVEQLKIQW
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Go ahead.
On 14.11.2013 20:59, Andrey Borzenkov wrote:
> ---
>  grub-core/Makefile.core.def | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index 6114519..4fff57f 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -1914,6 +1914,7 @@ module =3D {
>  module =3D {
>    name =3D signature_test;
>    common =3D tests/signature_test.c;
> +  common =3D tests/signatures.h;
>  };
> =20
>  module =3D {
>=20



------enig2ASDIHHJVXLVTVEQLKIQW
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKFMjkACgkQmBXlbbo5nOu9tgEAgykPnOmupmSipyxgn7xTmnQF
FRg6bV6+8CHC/wh2lIUA/0KGuG8uW7R0MXaPIz6VeSw/5rk48YpEWOXf4TID2BkF
=mPUG
-----END PGP SIGNATURE-----

------enig2ASDIHHJVXLVTVEQLKIQW--

