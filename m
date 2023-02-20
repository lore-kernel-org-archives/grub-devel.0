Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pU6jW-0000BQ-Ds
	for mharc-grub-devel@gnu.org; Mon, 20 Feb 2023 09:01:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ionic@ionic.de>) id 1pU6jS-0000AC-Ma
 for grub-devel@gnu.org; Mon, 20 Feb 2023 09:01:32 -0500
Received: from ionic.de ([145.239.234.145] helo=mail.ionic.de)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ionic@ionic.de>) id 1pU6jQ-0000DO-8Y
 for grub-devel@gnu.org; Mon, 20 Feb 2023 09:01:30 -0500
Authentication-Results: root24.eu; spf=softfail (domain owner 
 discourages use of this host) smtp.mailfrom=ionic.de 
 (client-ip=185.102.219.38; helo=185.102.219.38.adsl.inet-telecom.org; 
 envelope-from=ionic@ionic.de; receiver=<UNKNOWN>)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ionic.de; s=default;
 t=1676901677; bh=SrvacyrLnbVx/xpGf2Fi5XcDSd1GgARoi1EqqBY9S/8=;
 h=Date:Subject:To:References:From:In-Reply-To:From;
 b=pk+Cx1Xgd092xdHbBAXdG3ZcWDBCWsXEM0HQvCxFW3Y1ee1AZEebvbRIV7XmTDocH
 gDtmcte+fKyZQtF90H22ezHT/oSCmKbjvkyLhwfL9SVWC6NmeD5XFk0TqImjvi+kkJ
 6GBtbbU6aZLelbj9WhaVU5tbrh5+PZ3YrbN2vS2A=
Received: from [172.22.111.213] (185.102.219.38.adsl.inet-telecom.org
 [185.102.219.38])
 by mail.ionic.de (Postfix) with ESMTPSA id BA07E1480EA9
 for <grub-devel@gnu.org>; Mon, 20 Feb 2023 15:01:17 +0100 (CET)
Message-ID: <7a3073b5-387b-0ea7-704f-4fa1d9b65a79@ionic.de>
Date: Mon, 20 Feb 2023 15:01:13 +0100
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.5.0
Subject: Re: Running bootstrap script fails on Debian unstable
Content-Language: en-US
To: grub-devel@gnu.org
References: <f66182718e428603039400756f5a98bd80f4b2c4.camel@physik.fu-berlin.de>
From: Mihai Moldovan <ionic@ionic.de>
In-Reply-To: <f66182718e428603039400756f5a98bd80f4b2c4.camel@physik.fu-berlin.de>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------oJulEFReTS3yoWF0zARwjPg4"
Received-SPF: pass client-ip=145.239.234.145; envelope-from=ionic@ionic.de;
 helo=mail.ionic.de
X-Spam_score_int: 11
X-Spam_score: 1.1
X-Spam_bar: +
X-Spam_report: (1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, NICE_REPLY_A=-0.09,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 20 Feb 2023 14:01:32 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------oJulEFReTS3yoWF0zARwjPg4
Content-Type: multipart/mixed; boundary="------------bz0V3A8eADFo4C17e4kAJOpo";
 protected-headers="v1"
From: Mihai Moldovan <ionic@ionic.de>
To: grub-devel@gnu.org
Message-ID: <7a3073b5-387b-0ea7-704f-4fa1d9b65a79@ionic.de>
Subject: Re: Running bootstrap script fails on Debian unstable
References: <f66182718e428603039400756f5a98bd80f4b2c4.camel@physik.fu-berlin.de>
In-Reply-To: <f66182718e428603039400756f5a98bd80f4b2c4.camel@physik.fu-berlin.de>

--------------bz0V3A8eADFo4C17e4kAJOpo
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

* On 2/20/23 10:28, John Paul Adrian Glaubitz wrote:
> I wanted to start the current GRUB master branch on various architectur=
es and it
> turns out that the bootstrap script currently fails on Debian unstable =
due to
> the autoconf syntax changes:
>=20
> running: AUTOPOINT=3Dtrue LIBTOOLIZE=3Dtrue autoreconf --verbose --inst=
all --force -I m4  --no-recursive
> [...]
> autoreconf: running: /usr/bin/autoconf --include=3Dm4 --force
> configure.ac:429: error: possibly undefined macro: AC_CHECK_HEADERS
>       If this token and others are legitimate, please use m4_pattern_al=
low.
>       See the Autoconf documentation.
> configure.ac:520: error: possibly undefined macro: AC_LINK_IFELSE
> configure.ac:1631: error: possibly undefined macro: AC_LANG_CALL
> autoreconf: error: /usr/bin/autoconf failed with exit status: 1
> ./bootstrap: autoreconf failed
>=20
> Does anyone know how to address this issue?

Nothing that would immediately stick out. How is this invoked? Are you us=
ing
sbuild to build the package in an automatic fashion, maybe even via build=
d? Can
you reproduce it locally (but still in a clean chroot, like via passing
--anything-failed-commands=3D'%SBUILD_SHELL' to the sbuild call and havin=
g an
interactive shell) to easily debug this?

AC_CHECK_HEADERS should be defined in /usr/share/autoconf/autoconf/header=
s.m4
(and additionally in the frozen m4 file at
/usr/share/autoconf/autoconf/autoconf.m4f , but I've never really grasped=
 the
concept of frozen m4 files) and AC_LINK_IFELSE in
/usr/share/autoconf/autoconf/lang.m4 .

These are standard macros, so if autoconf cannot find them, something rea=
lly
weird must be going on. You'll probably have to strace autoreconf to figu=
re out
what it's reading. Unfortunately, debugging autotools is a nightmare.



Mihai

--------------bz0V3A8eADFo4C17e4kAJOpo--

--------------oJulEFReTS3yoWF0zARwjPg4
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEEbhHQj3UzgcdE8cg8H9Yu2W4lOocFAmPzfSkFAwAAAAAACgkQH9Yu2W4lOofM
GBAAmS2Lug2DvielXhvLyLidRg9w2SJ9ZuAp2lf2pDKl8OW11WWOShDucrLclk/X9HqYCwBp2p0E
H3ZkD3Ie1TqaCGJaKuOySSt3pReCXpoZzB0QoJ2g8CGlMzg4JvQqvLciEIhPMou4GDmp9qVD+4aP
ierYW9oQhs6WHUq+C7B1jRJtQeTODPu25RQ3iEcbEStN6w4bmfjsT99i2Tz6LCUxJS85M9Sn8ZUV
NYY9gYzI8hq3ihbporF3kTtA9Yy2V6kcJiUUwsjAcJjsUGm7J0qABa+UzCMK9Abfp/PizMydly5L
/dOsr7nbftgUmEWv/wB+Cxa13UY0d0I1kfiZIUqJE6mfeHemVwRciCr+ohhudeP3o++mMgfUR27w
YN3vl3RJUwWT93ZHRirNkGM3J+4cTP84dm1Rc0OnyeM1azsgCFJ2pYbxkzSiWfZAho+Vz2KUap1C
P8vY8njsFNtCs/TfVAjltKRQZlOcKzpxM2z74H6dLaRXpe36unEJyu4tQ6wI4rF1mT4a2AgCIXBl
Y2WYnguo83Bu9pasGojJoMDWVVkcA8xYZ+sbo4m7buMvo34LtfZvHI0MFIEU6gKoIVrt8zs205HX
dKUztqOcI0sYDAxdn4H/iR4ZQfomQFtCoaWrUCoaAr6SRDvbSkp524PxORPf1FT1fi0f6msNGg+y
/68=
=bEmi
-----END PGP SIGNATURE-----

--------------oJulEFReTS3yoWF0zARwjPg4--

