Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UHqUO-00024F-FA
	for mharc-grub-devel@gnu.org; Tue, 19 Mar 2013 02:57:40 -0400
Received: from eggs.gnu.org ([208.118.235.92]:50216)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UHqUM-00021m-5M
	for grub-devel@gnu.org; Tue, 19 Mar 2013 02:57:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UHqUK-0006tB-35
	for grub-devel@gnu.org; Tue, 19 Mar 2013 02:57:38 -0400
Received: from mail-ea0-x229.google.com ([2a00:1450:4013:c01::229]:61367)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UHqUJ-0006t3-Tn
	for grub-devel@gnu.org; Tue, 19 Mar 2013 02:57:36 -0400
Received: by mail-ea0-f169.google.com with SMTP id z7so54837eaf.14
	for <grub-devel@gnu.org>; Mon, 18 Mar 2013 23:57:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=HfJb+VDA0Jghq8whZviANMzxYfpq3erK8I99Ad7GGUA=;
	b=uF7IeqCLFqlTxhwNTwMVA2prgb6+VaPwtTblxuRtw7lPMuu5QPyVqzIPaYLegGXlcE
	TBNRjPMU4lGaAQeL/9TfX8w3dqV/l7qYNK3JSvFhd1mo34mVP3zdvQJWqKSVQasWRZ2v
	Tdd8rnTszh2QlaiaaYSPn5GUhLw+9U2R/facoaX043BnbKdeHTdWUQaYmirQiqyo8gFN
	VS6pJ25DoCONcBFzAfG7Nnm3LBD5zOMfMC4YBVST527DAhNLbNYd2I0d+tMyj5dbvtN3
	Bazv3o6AksJ9ALT4NnR+T5zP5cdwVyQkw2F0oQ7ZpGPob/xhvBZrhKdsG02h0iy7rxus
	r6DA==
X-Received: by 10.14.220.135 with SMTP id o7mr57694202eep.3.1363676255073;
	Mon, 18 Mar 2013 23:57:35 -0700 (PDT)
Received: from debian.x201.phnet ([217.193.148.98])
	by mx.google.com with ESMTPS id t4sm31239666eel.0.2013.03.18.23.57.34
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 18 Mar 2013 23:57:34 -0700 (PDT)
Message-ID: <51480C5B.6080002@gmail.com>
Date: Tue, 19 Mar 2013 07:57:31 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.12) Gecko/20130116 Icedove/10.0.12
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [3/4] [PATCH] start angle (option of circular_progress) is
	measured in unusual quantities
References: <1777262.HjMq9z6GjJ@icedphoenix>
In-Reply-To: <1777262.HjMq9z6GjJ@icedphoenix>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigB94AA7A7675C275A58234050"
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
X-List-Received-Date: Tue, 19 Mar 2013 06:57:39 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigB94AA7A7675C275A58234050
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 13.03.2013 11:52, Vladimir Testov wrote:

> In current state, start angle is measured in "parrots", where 1 "parrot=
" =3D 1 /=20
> 256 of full circle.
>=20
> With simple patch we can set start angle in degrees (which makes no dif=
ference=20
> for the program, but makes configuration to be more user-friendly)
>=20
>=20
> theme.txt:
>=20
> before:
>     start_angle =3D -64
> after:
>     start_angle =3D -90
>=20
> nothing else is affected
>=20
>=20

This breaks backward compatibility with already existing themes.

>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel




--------------enigB94AA7A7675C275A58234050
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlFIDFsACgkQNak7dOguQglFxgD/Rva5Y7lQP0YtDIR8hOOY0JsE
eC+GdNMDImtlqZB6UYIA/iSdCMcDXG85etDuBWHa+vK6GlGny3eZaLYKuEpTOZjK
=/GZr
-----END PGP SIGNATURE-----

--------------enigB94AA7A7675C275A58234050--

