Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UXz81-0000Qk-Vv
	for mharc-grub-devel@gnu.org; Thu, 02 May 2013 15:25:17 -0400
Received: from eggs.gnu.org ([208.118.235.92]:55991)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UXz7z-0000MR-KW
	for grub-devel@gnu.org; Thu, 02 May 2013 15:25:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UXz7y-0004qb-O4
	for grub-devel@gnu.org; Thu, 02 May 2013 15:25:15 -0400
Received: from mail-ee0-f47.google.com ([74.125.83.47]:43038)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UXz7y-0004qQ-Ix
	for grub-devel@gnu.org; Thu, 02 May 2013 15:25:14 -0400
Received: by mail-ee0-f47.google.com with SMTP id b47so446710eek.34
	for <grub-devel@gnu.org>; Thu, 02 May 2013 12:25:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=bMW6b4t408ca9tn38GkEer8+7+kYDFS1fEucucFoGa8=;
	b=WZLuwX2IoGt8aYrWsaO1punyvI5N9YbulNnwDxIT0NM/9jqotVhXOXp5ywVJwMO+Xa
	x4lxM92WZoZ1+epbxlhC0KoIaEX3xs1WcikylVMu4FdfJ+WTTSLAqAPA+ZjPEUtuCrs0
	lmSN5mKz6AzAgGQVzz3ysABrFlDxP/8xNDCSK11Zx16Dt741JRwz31xelPH4HY9RMmjL
	o8TlKoMNgd1bGpPfrCRxVFGDcwT1eHk/ZOVBELZ2O/aG3lIQWJ/UcD7rpOI8ZUryRSMh
	kh66pFgqU15JhNbMLrWbJ01ZNi9aThUGPvfEhzmRaeatT05ILVz+F4uRmXOBzIb9iuhu
	v+tw==
X-Received: by 10.15.27.195 with SMTP id p43mr23044399eeu.8.1367522713899;
	Thu, 02 May 2013 12:25:13 -0700 (PDT)
Received: from debian.x201.phnet (245-188.1-85.cust.bluewin.ch. [85.1.188.245])
	by mx.google.com with ESMTPSA id
	bn53sm11560344eeb.7.2013.05.02.12.25.12 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Thu, 02 May 2013 12:25:12 -0700 (PDT)
Message-ID: <5182BD97.4010409@gmail.com>
Date: Thu, 02 May 2013 21:25:11 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.12) Gecko/20130116 Icedove/10.0.12
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 3/7] Initial support for U-Boot platforms
References: <CAF7UmSxMHnoT6fy7bMoAMxJVta=es2Ona_CfYOghncONg_dA4g@mail.gmail.com>
	<5158EC3B.8050504@gmail.com>
In-Reply-To: <5158EC3B.8050504@gmail.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig2E73131555C3105DABAEAEB9"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 74.125.83.47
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
X-List-Received-Date: Thu, 02 May 2013 19:25:16 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig2E73131555C3105DABAEAEB9
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 01.04.2013 04:08, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:

> GRUB_ERR_IO, not GRUB_ERR_INVALID_COMMAND. Perhaps it would be a good
> thing to skip compiling all datetime users on uboot by defining a group=

> "datetime"

After thinking, skipping compiling is probably not a good idea as it
will single-out U-boot even more.


--------------enig2E73131555C3105DABAEAEB9
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlGCvZcACgkQNak7dOguQgkWngD6A0TRGlFot4nfBKFdLNF8KGzj
Tr36IryFdpjyRAsHQkUA/3NzqbbBftnDCKLCJH26644EJkECdF/rCawkv9qkt2/O
=Y0Pd
-----END PGP SIGNATURE-----

--------------enig2E73131555C3105DABAEAEB9--

