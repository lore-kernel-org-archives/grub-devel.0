Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UMcqp-0005ou-LT
	for mharc-grub-devel@gnu.org; Mon, 01 Apr 2013 07:24:35 -0400
Received: from eggs.gnu.org ([208.118.235.92]:47841)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UMcqi-0005jV-N9
	for grub-devel@gnu.org; Mon, 01 Apr 2013 07:24:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UMcqe-0003PJ-KS
	for grub-devel@gnu.org; Mon, 01 Apr 2013 07:24:28 -0400
Received: from mail-ea0-x22d.google.com ([2a00:1450:4013:c01::22d]:45674)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UMcqe-0003PB-Dg
	for grub-devel@gnu.org; Mon, 01 Apr 2013 07:24:24 -0400
Received: by mail-ea0-f173.google.com with SMTP id k11so967411eaj.4
	for <grub-devel@gnu.org>; Mon, 01 Apr 2013 04:24:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=XWFEq/qzo7bWX4pYhH8CE/jOo2pPVxafiGnB61HFE78=;
	b=iZZSJ7RgmWujCQyTVUjDXhsV2oEjtD7eilU/AoZq/eEf0d93aaufhWkuWT9qxqP+zy
	hBw2jvGqHAEFaFUCrUNL7ZAJwGwZ5fj5xoEPeHZFocGY5N+s3pnVquJ996cCxXKQmdl+
	VE+KcQXfwC99qBWRWKl3lMgY5tUV9OuPv3oiBYXEi2oxvHSQfwJVHIvc3pKQQ+B+BF1i
	wgUDIold4h2EIli0lEXCOGoRFYOGbYG5TyFxjY4aPoTZkmoi0ogdxFt3VnOWrV1zEcpg
	R/TI61aSWI99TJmKkrl2AG4j9i8xaiU0BzV4LG0fyI8hkkahV79SnvESAqPannnUY4Gs
	DK4Q==
X-Received: by 10.14.193.134 with SMTP id k6mr36704375een.37.1364815463717;
	Mon, 01 Apr 2013 04:24:23 -0700 (PDT)
Received: from debian.x201.phnet (245-188.1-85.cust.bluewin.ch. [85.1.188.245])
	by mx.google.com with ESMTPS id 44sm20605198eek.5.2013.04.01.04.24.22
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 01 Apr 2013 04:24:23 -0700 (PDT)
Message-ID: <51596E66.5080202@gmail.com>
Date: Mon, 01 Apr 2013 13:24:22 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.12) Gecko/20130116 Icedove/10.0.12
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 4/7] Support for ARM/U-Boot platforms
References: <CAF7UmSwm_MMp7Kw4+ozEt4TNQRNTydBFoG_FSA2GuK5ZMSjF2A@mail.gmail.com>
	<5158EDA7.2040906@gmail.com> <51595908.8040604@gmail.com>
In-Reply-To: <51595908.8040604@gmail.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigC73D57C5D1D326479C407404"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::22d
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
X-List-Received-Date: Mon, 01 Apr 2013 11:24:34 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigC73D57C5D1D326479C407404
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 01.04.2013 11:53, Francesco Lavra wrote:

> On 04/01/2013 04:15 AM, Vladimir '=CF=86-coder/phcoder' Serbinenko wrot=
e:
>> > Which architecture is raspberry pie? I have one here and it would be=

>> > good if I could use it for testing.
> It's ARMv6, so unfortunately it's not supported by this port, which
> works only on ARMv7.
>=20

Which parts prevent it from working on ARMv6?


--------------enigC73D57C5D1D326479C407404
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlFZbmYACgkQNak7dOguQgmk5wEAufAV2FtYsOzWDQcbt08rx1MP
K1zo1WGwa2ehxGL04jcA/11xdByZGzSh4D9cxUM/g+4jHwI/nKhLo6dC6IqdMKER
=yLoF
-----END PGP SIGNATURE-----

--------------enigC73D57C5D1D326479C407404--

