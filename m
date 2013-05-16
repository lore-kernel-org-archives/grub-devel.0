Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ud7ff-0007jh-JY
	for mharc-grub-devel@gnu.org; Thu, 16 May 2013 19:33:15 -0400
Received: from eggs.gnu.org ([208.118.235.92]:41401)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ud7fd-0007jY-5T
	for grub-devel@gnu.org; Thu, 16 May 2013 19:33:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ud7fc-0004ns-3S
	for grub-devel@gnu.org; Thu, 16 May 2013 19:33:13 -0400
Received: from mail-ea0-x22d.google.com ([2a00:1450:4013:c01::22d]:47474)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ud7fb-0004nS-Ov
	for grub-devel@gnu.org; Thu, 16 May 2013 19:33:12 -0400
Received: by mail-ea0-f173.google.com with SMTP id n15so2073689ead.18
	for <grub-devel@gnu.org>; Thu, 16 May 2013 16:33:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=1DK0NFckPRMoRpcD1skdEVzD1EGB2qH8UQNavDxs8xM=;
	b=L0nU93IysfXk3Vid8OyXLMLFdM9lQ5L5iYkFY+6f4lxyEmPLtUZ3YMagBss+bN5tqv
	2fMkf4DHygBUmYROQeOq+3qgYn+D1VSJG9T7uvfsAWnC7Ib7dPNb6h36I8Kn3LqAh91J
	GwcjXTIDS2K0wVKaIqiWw4K0HdYKTjRBDnCG7+lkfbAe1KJcNZK8ebj7s+nQOxau/C/r
	C0Qz1MiFliTPVJbzLCoK2Kj/ARWPNnMVR61oE1RaLiWQfdHm5bN4WJrb1+BNnjXJublr
	rWHDGGkFyyIGIJtWsntuhZT6um+G7iJS2+7rQuU7/XVRFYZqRJabEXPQ7uSq4pynOieD
	4ACg==
X-Received: by 10.15.21.9 with SMTP id c9mr122638103eeu.7.1368747190955;
	Thu, 16 May 2013 16:33:10 -0700 (PDT)
Received: from debian.x201.phnet (245-188.1-85.cust.bluewin.ch. [85.1.188.245])
	by mx.google.com with ESMTPSA id
	bp51sm14305046eeb.5.2013.05.16.16.33.09 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Thu, 16 May 2013 16:33:10 -0700 (PDT)
Message-ID: <51956CB4.2020508@gmail.com>
Date: Fri, 17 May 2013 01:33:08 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.12) Gecko/20130116 Icedove/10.0.12
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Why do I have cutesy little stars appearing on my grub-terminal?
References: <BLU173-W39B3BB10EA26AC7C0D9F97FDA30@phx.gbl>,
	<51954692.6050005@gmail.com>
	<BLU173-W228576E4217C5C50280AC6FDA30@phx.gbl>
In-Reply-To: <BLU173-W228576E4217C5C50280AC6FDA30@phx.gbl>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig2F8C8E8D8C3ABD5F7A6FE634"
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
X-List-Received-Date: Thu, 16 May 2013 23:33:14 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig2F8C8E8D8C3ABD5F7A6FE634
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 16.05.2013 23:16, Gerard Butler wrote:

> I don't anyone who had access to my computer and know how to modify
> configuration files. :(

Standard GRUB doesn't create any such stars and it's too well-shaped to
be a bug. So your GRUB is modified and it's not just config files,
binaries would need to be modified to achieve such effect.

>=20
> Date: Thu, 16 May 2013 22:50:26 +0200
> From: phcoder@gmail.com
> To: grub-devel@gnu.org
> Subject: Re: Why do I have cutesy little stars appearing on my
> grub-terminal?
>=20
> On 16.05.2013 22:12, Gerard Butler wrote:
> =20
>> I tried googling this, but nothing showed up, and as far as I know, th=
e
>> only way to set a terminal background is by putting a line for
>> GRUB_BACKGROUND in /etc/default/grub. But I never did any of this. Thi=
s
>> just came up randomly during a reboot. The stars are random, the amoun=
t
>> of stars and their positions change as well as their rotations. There'=
s
>> also nothing related to them in my grub theme. So any ideas why this i=
s
>> happening?
>>=20
> =20
> Perhaps someone replaced your GRUB with a slightly modified one as a pr=
ank.
> =20
>>=20
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
> =20
> =20
> =20
>=20
>=20
> _______________________________________________ Grub-devel mailing list=

> Grub-devel@gnu.org https://lists.gnu.org/mailman/listinfo/grub-devel
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel




--------------enig2F8C8E8D8C3ABD5F7A6FE634
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlGVbLQACgkQNak7dOguQgnbjwD/bT/DF5yCrzsfyOnC5MAuRgHN
w6j4T5nHGuL/l9TZVT8A/0hcFfeaxqNix1HOf9Uug9r/BGVsQC46s+eFm4zJCeFH
=CUnE
-----END PGP SIGNATURE-----

--------------enig2F8C8E8D8C3ABD5F7A6FE634--

