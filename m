Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1czR1a-0001MG-FI
	for mharc-grub-devel@gnu.org; Sat, 15 Apr 2017 12:58:14 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35585)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1czR1Y-0001MA-S4
	for grub-devel@gnu.org; Sat, 15 Apr 2017 12:58:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1czR1V-0005O6-R2
	for grub-devel@gnu.org; Sat, 15 Apr 2017 12:58:12 -0400
Received: from mail-lf0-x233.google.com ([2a00:1450:4010:c07::233]:34486)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1czR1V-0005Nf-Jh
	for grub-devel@gnu.org; Sat, 15 Apr 2017 12:58:09 -0400
Received: by mail-lf0-x233.google.com with SMTP id t144so51896507lff.1
	for <grub-devel@gnu.org>; Sat, 15 Apr 2017 09:58:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to; bh=dpMJibXf9pOJvzN0ompfT1/lr1mk60mYOf3z7e9HZNA=;
	b=FFAr42UFnvM9WWvM7/EGXuP9WN8+w0DC0MgtIkcIKOEfmSbN2MYdjm8VzEeu4cqbgN
	Gy5q12J79b3e3AZEnFnZWdq7jn6DdY87q/q6nr56m+OL0hxRpMJtdB2m+QdahofVSFLL
	4p+pVrl6NaUPcGwcaDjqLLw7pJr19x+PmHt0vxJdwqqm1pZyoWunB4kaRVCZU2QNTJjv
	V3ZWAHjqSVyRsggmVbk1KK6pW3KNho8ovCr+cYM/zbqVLr99qPvmvKHIvRFwIqa4D5//
	RLwNzRGhw7esgBQwUw8ius0fuRkyUCjQ+oqi+T9TV3xYBsLvNE0YhMRCm27CjeORfGHa
	BmvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to;
	bh=dpMJibXf9pOJvzN0ompfT1/lr1mk60mYOf3z7e9HZNA=;
	b=Z9vj757Esk3QNGARUi+RuGfpj1EKfmZ3oswIg9wvWK0zpwjEKaxxDTO8lJ0ZR3sj1f
	RkUw8a+t3BQHMn4ZvLPaLPGp79L9v3iQ0/6OUrCtXvMpXcLHaqOo1k+EPJ5cnvobly+o
	gCZPmeC29/Mvf3G/K25arfXJVMMIIuDgZjVwspqmAlOiHrpLI8viTxjQY7J4mY00/xHf
	rTRCkyKNHDLlL6DN1A+lpllOTjHEk4g0uVVZTP/XRd0asKmhVCuftgAzkEybnKPOHONq
	Bev1NaLUKs8X7E8ONdxTFSJXqunesHFYNYGFj4p8K6TN9QsGll+j4p8srlaeMJgUNCY6
	PPPA==
X-Gm-Message-State: AN3rC/7hkEhNtsUP0elCkSm4ah1zGrEAHnOBY/DdfB2xkSyWr4mFJAPJ
	saDE6rpW9n/eEaM1
X-Received: by 10.46.32.226 with SMTP id g95mr76549lji.131.1492275487902;
	Sat, 15 Apr 2017 09:58:07 -0700 (PDT)
Received: from [192.168.1.5] (ppp109-252-90-38.pppoe.spdop.ru. [109.252.90.38])
	by smtp.gmail.com with ESMTPSA id
	a185sm522600lfa.26.2017.04.15.09.58.06 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 15 Apr 2017 09:58:07 -0700 (PDT)
Subject: Re: How to deal with `multiboot` and compressed files
To: grub-devel@gnu.org
References: <1492274848.2222.118.camel@users.sourceforge.net>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <9304b424-0e31-f24f-6441-f99ac3c272a7@gmail.com>
Date: Sat, 15 Apr 2017 19:58:05 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.8.0
MIME-Version: 1.0
In-Reply-To: <1492274848.2222.118.camel@users.sourceforge.net>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="CQpMxq22kkuoSh4DQTaI4aBGD4W7O25uN"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4010:c07::233
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 15 Apr 2017 16:58:13 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--CQpMxq22kkuoSh4DQTaI4aBGD4W7O25uN
Content-Type: multipart/mixed; boundary="0O5kxMWAh9SK34quCpHNL3Jh5iCmVmxe3"
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Message-ID: <9304b424-0e31-f24f-6441-f99ac3c272a7@gmail.com>
Subject: Re: How to deal with `multiboot` and compressed files
References: <1492274848.2222.118.camel@users.sourceforge.net>
In-Reply-To: <1492274848.2222.118.camel@users.sourceforge.net>

--0O5kxMWAh9SK34quCpHNL3Jh5iCmVmxe3
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

15.04.2017 19:47, Paul Menzel =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> Dear GRUB folks,
>=20
>=20
> The payloads for coreboot are normally LZMA compressed, as there is
> only little room on a flash ROM chip. Vladimir adapted SeaBIOS so it=E2=
=80=99s
> Multiboot compatible, so that SeaBIOS and the VGA Option can be easily
> loaded from the hard disk, and not the flash ROM chip.
>=20
> Trying to load such a compressed with the multiboot command=C2=B9, it d=
oes
> abort with the message, that the Multiboot header cannot be found.
>=20
> Is the the multiboot command supposed to be able to deal with
> compressed files?
>=20
> If not, could you please tell me, if there is a way to load such a
> compressed file, and how?
>=20

Try

insmod xzio

before multiboot command.


--0O5kxMWAh9SK34quCpHNL3Jh5iCmVmxe3--

--CQpMxq22kkuoSh4DQTaI4aBGD4W7O25uN
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iEYEARECAAYFAljyUR4ACgkQR6LMutpd94y8BACfcMm6MqaJjHZWu99UzdlR1JR3
nA4AoKvb703v4SKLx0VQBUQ9Qyq4sq5F
=xAFN
-----END PGP SIGNATURE-----

--CQpMxq22kkuoSh4DQTaI4aBGD4W7O25uN--

