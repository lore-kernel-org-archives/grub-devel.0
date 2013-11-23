Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VkAIq-0001SQ-N4
	for mharc-grub-devel@gnu.org; Sat, 23 Nov 2013 05:19:04 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60678)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VkAIi-0001HP-KH
	for grub-devel@gnu.org; Sat, 23 Nov 2013 05:19:03 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VkAIc-0006g6-2A
	for grub-devel@gnu.org; Sat, 23 Nov 2013 05:18:56 -0500
Received: from mail-ea0-x22b.google.com ([2a00:1450:4013:c01::22b]:52904)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VkAIb-0006dU-Rr
	for grub-devel@gnu.org; Sat, 23 Nov 2013 05:18:50 -0500
Received: by mail-ea0-f171.google.com with SMTP id h10so1040429eak.16
	for <grub-devel@gnu.org>; Sat, 23 Nov 2013 02:18:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=9AzXfURHWS/uklSqJG0xmKkAPyqfwTgFb5C2O7AoFXQ=;
	b=VDlxq4ZccPYQqtRe2McMj20U94DNUw6DdJVYhl552dPDAHcWJPW045+yQZE2F8pfBi
	hw3dt8tiIH5Uj41zE5XvoXeANwnl6NBVHHDosg3Oo/TZizFjhmgbTOmR3qe6uOw9atvR
	bt1KXPzy7bVNqu445mIVUXZK5vMKJ7j3Bzswb2Fzw6Ddk376hLEU863ZS4qCxmwVeidV
	t0YDHbHIdmXsigpzspLwLHHitt7weMDBbOCA8UBUae27gaaHCA8cgES8MH2qE1hR1+Zr
	riFkZ9erBLe6xj9HuIEJmNNe4F5fq9W9ic36xUkbgj7Xqu1dGFqCfiTozreFvl2gmds9
	Gcdg==
X-Received: by 10.15.32.73 with SMTP id z49mr22824102eeu.27.1385201927651;
	Sat, 23 Nov 2013 02:18:47 -0800 (PST)
Received: from [192.168.1.121] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id g8sm83985648eep.20.2013.11.23.02.18.46
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 23 Nov 2013 02:18:46 -0800 (PST)
Message-ID: <52908107.9020609@gmail.com>
Date: Sat, 23 Nov 2013 11:18:47 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] add util/garbage-gen.c to EXTRA_DIST
References: <1385195518-13964-1-git-send-email-arvidjaar@gmail.com>
In-Reply-To: <1385195518-13964-1-git-send-email-arvidjaar@gmail.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2WWJQFGNPNQGXHJSDJRPB"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::22b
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
X-List-Received-Date: Sat, 23 Nov 2013 10:19:03 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2WWJQFGNPNQGXHJSDJRPB
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Go ahead
On 23.11.2013 09:31, Andrey Borzenkov wrote:
> ---
>  Makefile.am | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/Makefile.am b/Makefile.am
> index 0293d25..1a69e2e 100644
> --- a/Makefile.am
> +++ b/Makefile.am
> @@ -73,6 +73,7 @@ CLEANFILES +=3D build-grub-mkfont
>  garbage-gen: util/garbage-gen.c
>  	$(BUILD_CC) -o $@ $(BUILD_CFLAGS) $(BUILD_CPPFLAGS)  $^
>  CLEANFILES +=3D garbage-gen
> +EXTRA_DIST +=3D util/garbage-gen.c
> =20
>  build-grub-gen-asciih: util/grub-gen-asciih.c
>  	$(BUILD_CC) -o $@ -I$(top_srcdir)/include $(BUILD_CFLAGS) $(BUILD_CPP=
FLAGS) -DGRUB_MKFONT=3D1 -DGRUB_BUILD=3D1 -DGRUB_UTIL=3D1 $^ $(build_free=
type_cflags) $(build_freetype_libs) -Wall -Werror
>=20



------enig2WWJQFGNPNQGXHJSDJRPB
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKQgQcACgkQmBXlbbo5nOsQhAEAl46cKUpj9PlFa4Hj/LExq8Jg
Nfx3eXndyd+RAQ+hVmYA/iTaCSf+1q4sxyVCyUklZgaEv9vEBtddPg7woyObPIy1
=Xtp6
-----END PGP SIGNATURE-----

------enig2WWJQFGNPNQGXHJSDJRPB--

