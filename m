Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UR4ql-0002FH-VL
	for mharc-grub-devel@gnu.org; Sat, 13 Apr 2013 14:06:55 -0400
Received: from eggs.gnu.org ([208.118.235.92]:55497)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UR4qj-0002Ek-Eo
	for grub-devel@gnu.org; Sat, 13 Apr 2013 14:06:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UR4qi-0000Lx-Ch
	for grub-devel@gnu.org; Sat, 13 Apr 2013 14:06:53 -0400
Received: from mail-ea0-x22a.google.com ([2a00:1450:4013:c01::22a]:52143)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UR4qi-0000Lh-6N
	for grub-devel@gnu.org; Sat, 13 Apr 2013 14:06:52 -0400
Received: by mail-ea0-f170.google.com with SMTP id a15so1622198eae.15
	for <grub-devel@gnu.org>; Sat, 13 Apr 2013 11:06:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:cc
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=faLlkaCfDpofywLVrhQUR4pZmCbb7fPpySfShS+W3/4=;
	b=BHqgk6aRh50058HqWUw/rl0ZG03TV/GPMjTIqYjiDvJ9FM5lBslTtrAQ4zjqfBNzTR
	e2AXerO8u5yPivL7LmlJHwH7AKvuaHzhTO1QU99HtdKh3EIL529Klm8yd9QzbMtKcGIt
	CqEWENuapd68skqtj7nhrVeSZ7vNF3+TdTXsk7LM3PGyz2AAudupfuSuH/ESDHeW8aeo
	IbrH85pO6XxHC7FCPcNOajSYuJvYEfOMLLDu6iQenBh40YXJ1ALxwzydiZT6GP7GqJKr
	8SdwmHMrfEAdCoj7vsQpjTQzcWoPVu+7FVGg0X9c76VS+/tkfQsIB8gyUGvjmL8hs5a2
	uaFQ==
X-Received: by 10.15.45.136 with SMTP id b8mr42348418eew.11.1365876410405;
	Sat, 13 Apr 2013 11:06:50 -0700 (PDT)
Received: from debian.x201.phnet (245-188.1-85.cust.bluewin.ch. [85.1.188.245])
	by mx.google.com with ESMTPS id d47sm17576692eem.9.2013.04.13.11.06.48
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 13 Apr 2013 11:06:48 -0700 (PDT)
Message-ID: <51699EB6.1030604@gmail.com>
Date: Sat, 13 Apr 2013 20:06:46 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.12) Gecko/20130116 Icedove/10.0.12
MIME-Version: 1.0
To: Francesco Lavra <francescolavra.fl@gmail.com>
Subject: Re: [PATCH, RFT] ubootnet
References: <5164A1EC.8000701@gmail.com> <51698C81.8050801@gmail.com>
In-Reply-To: <51698C81.8050801@gmail.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig9A36273A3EB14325013366A6"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::22a
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Sat, 13 Apr 2013 18:06:54 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig9A36273A3EB14325013366A6
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Most issues fixed in ubootnet and ofnet

> card->txbuf, card->data and card itself should be freed as well.
Not a good idea. Some connections may still be active. Memory leak is min=
or.


--------------enig9A36273A3EB14325013366A6
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlFpnrYACgkQNak7dOguQgnqsQD9ET9jXdVJlAmYMT7aU2Uez3Ex
u4LpJjPsJypOKVP0NUoBAJ0pNYXbclA/SC1OUz7q8wH6kmPOIq96qIcfcxSfbzTc
=A0rp
-----END PGP SIGNATURE-----

--------------enig9A36273A3EB14325013366A6--

