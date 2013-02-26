Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UARTs-00046f-E1
	for mharc-grub-devel@gnu.org; Tue, 26 Feb 2013 15:50:32 -0500
Received: from eggs.gnu.org ([208.118.235.92]:52219)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UARTq-00045r-6P
	for grub-devel@gnu.org; Tue, 26 Feb 2013 15:50:31 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UARTo-0007a7-KX
	for grub-devel@gnu.org; Tue, 26 Feb 2013 15:50:30 -0500
Received: from mail-wg0-f52.google.com ([74.125.82.52]:65240)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UARTo-0007Zu-E7
	for grub-devel@gnu.org; Tue, 26 Feb 2013 15:50:28 -0500
Received: by mail-wg0-f52.google.com with SMTP id 12so3692882wgh.31
	for <grub-devel@gnu.org>; Tue, 26 Feb 2013 12:50:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=2xVlir6oTlUcjfB8heWRhkQW/9t4rCnAGQwnGujVsIc=;
	b=HEPSqUGk9yrdHA2Ji7Arfa/2UqJWbgFyqVG/oqIB7/PNY5t1yPpjRuCqGAF/jSUJB5
	jvT20lC64Y5SmysPlBg+LeM/6FJnyZ+V4OIZiobaRU6qnKNz2GkKcXTSZp9VTh6+8pb3
	nSiBXaHBTuqE3Mmzd6QAKoq8QQkOu1zMzjq4YngzcRNxsWzNJr4eeP4fm/9erivKCgyE
	Ervk8ddpBV5A8odbj68wDCVE2mub9bhI+0khaVVlk8PjLWn0jK1yF9X1jhCJ5L/y2LBc
	RKwVVJrCIRVhSo5jKZ3+esccI68FiIg8JrNH3+KGC9DqFYo9R890bQ0S/FLZ1InR4PBd
	0MLQ==
X-Received: by 10.194.108.229 with SMTP id hn5mr29330278wjb.8.1361911827619;
	Tue, 26 Feb 2013 12:50:27 -0800 (PST)
Received: from debian.x201.phnet ([217.193.148.98])
	by mx.google.com with ESMTPS id q13sm28472033wie.0.2013.02.26.12.50.26
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 26 Feb 2013 12:50:26 -0800 (PST)
Message-ID: <512D200D.8080800@gmail.com>
Date: Tue, 26 Feb 2013 21:50:21 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.12) Gecko/20130116 Icedove/10.0.12
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: ticks_disappear option in circular_progress has no default value
References: <5077536.pO2PMQJg02@icedphoenix>
In-Reply-To: <5077536.pO2PMQJg02@icedphoenix>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig845CBD6F18E5EFD99BA61A6C"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 74.125.82.52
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
X-List-Received-Date: Tue, 26 Feb 2013 20:50:31 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig845CBD6F18E5EFD99BA61A6C
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 06.02.2013 17:35, Vladimir Testov wrote:

> ticks_disappear option in circular_progress has no default value
>=20

It does. The whole structure is allocated with zalloc so all members are
set to 0, so 0 is default value for ticks_disappear.

> And it's no good.
>=20
> fix included
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel




--------------enig845CBD6F18E5EFD99BA61A6C
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlEtIA0ACgkQNak7dOguQgnllAD/b/1VqnbckbTzUpdgZP77ZbMq
//JgrfxdT853tEoovboBAKKNKAsstGhtzEjcVx/lRLHt244KJIZzXg67j3dplPyE
=kBRh
-----END PGP SIGNATURE-----

--------------enig845CBD6F18E5EFD99BA61A6C--

