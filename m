Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XOWn5-0007QE-6X
	for mharc-grub-devel@gnu.org; Mon, 01 Sep 2014 14:57:23 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41480)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1XOWn2-0007PC-Hj
	for grub-devel@gnu.org; Mon, 01 Sep 2014 14:57:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1XOWn1-0002Nl-5x
	for grub-devel@gnu.org; Mon, 01 Sep 2014 14:57:20 -0400
Received: from mail-wg0-x22e.google.com ([2a00:1450:400c:c00::22e]:46243)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1XOWn0-0002NW-U1
	for grub-devel@gnu.org; Mon, 01 Sep 2014 14:57:19 -0400
Received: by mail-wg0-f46.google.com with SMTP id x13so5789186wgg.29
	for <grub-devel@gnu.org>; Mon, 01 Sep 2014 11:57:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=9H6JdPFA0Y5KLMgsOYuN2/hgWRANzWV7ng5Gk59gb6Q=;
	b=KxxGrpuQRLVggBnU1yeyqsq6zHsNmIlB4fLflSTJM78RpfNm1fCYUzfSIJz2Vb5mRu
	GIPmoa/byyjGfxJVzr7BneDXhJA5E1R4plqrpvAUmQCkxb6poi5/FLc4wTxSW065hQOZ
	Q8Yd1jfeZ9YZ6R8maWf/FhhSk0lCPLB8K6xyiUBK2AbMzKY7qEGmLDN4qorgS9Txbqmz
	V5ULLuIIwPt3y7Gr6Y1ifWOnHcytzKxxvRe9otJvB8rnvmnjQgRBaUUcIBZI/isBRikJ
	GXVrsOs7sZZFuKt/RSj6S5oI2/F5wGb9HV2Lag8J4IECq4K2qocn7GlD95QSVRoWnEpj
	sWSw==
X-Received: by 10.180.187.7 with SMTP id fo7mr23769125wic.58.1409597837348;
	Mon, 01 Sep 2014 11:57:17 -0700 (PDT)
Received: from ?IPv6:2620:0:105f:fd00:a288:b4ff:fe98:acc?
	([2620:0:105f:fd00:a288:b4ff:fe98:acc])
	by mx.google.com with ESMTPSA id cj7sm3933688wjc.37.2014.09.01.11.57.15
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 01 Sep 2014 11:57:16 -0700 (PDT)
Message-ID: <5404C175.3090601@gmail.com>
Date: Mon, 01 Sep 2014 20:56:53 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Icedove/31.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Has anyone integrate openSSL into GRUB?
References: <CAA0a8nXUjyAYqiTneyzm=bE7iuxv5ytY6uTqR9fRs3Yw_0pHhQ@mail.gmail.com>
In-Reply-To: <CAA0a8nXUjyAYqiTneyzm=bE7iuxv5ytY6uTqR9fRs3Yw_0pHhQ@mail.gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="rKqxSN2Q4fDPaTpAdwRjqjGF1QoToGwXK"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::22e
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
X-List-Received-Date: Mon, 01 Sep 2014 18:57:21 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--rKqxSN2Q4fDPaTpAdwRjqjGF1QoToGwXK
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 30.08.2014 00:55, Mat Troi wrote:
> Hi,
>=20
> Just wondering if anyone has tried to integrate openSSL into GRUB?
>=20
It's possible to integrate GnuTLS in GRUB. It may even appear to work.
But without good entropy source SSL/TLS is as good as xoring with
49686176656e6f6964656161626f757463727970746f
> Thanks,
> Matt
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--rKqxSN2Q4fDPaTpAdwRjqjGF1QoToGwXK
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1

iF4EAREKAAYFAlQEwYoACgkQmBXlbbo5nOtyZwD+IF8IwWorw07S9uRWp4ZMw0wc
/Pcq6yGDJS3B+AmPTJEA/R7ucNNZjMwZ0av0PqY24R2ncdhiRQsp24CAEJiItiU9
=6W3j
-----END PGP SIGNATURE-----

--rKqxSN2Q4fDPaTpAdwRjqjGF1QoToGwXK--

