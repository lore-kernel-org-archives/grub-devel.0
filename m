Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1U3NZ3-0007ED-9m
	for mharc-grub-devel@gnu.org; Thu, 07 Feb 2013 04:14:41 -0500
Received: from eggs.gnu.org ([208.118.235.92]:51100)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1U3NYu-0007Cr-Qh
	for grub-devel@gnu.org; Thu, 07 Feb 2013 04:14:38 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1U3NYt-00038s-LL
	for grub-devel@gnu.org; Thu, 07 Feb 2013 04:14:32 -0500
Received: from mail-wi0-f171.google.com ([209.85.212.171]:33789)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1U3NYt-00038i-DS
	for grub-devel@gnu.org; Thu, 07 Feb 2013 04:14:31 -0500
Received: by mail-wi0-f171.google.com with SMTP id hn17so5307565wib.16
	for <grub-devel@gnu.org>; Thu, 07 Feb 2013 01:14:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=tpcTe2YB27gvRlqcoDegS04EF0abzwzgP2Al1ZRGt4c=;
	b=LwyiLgrpVwObAGScl6RD5GsQhiRgIpmmhDhsct1X9M3aWRNdSbcNP/WV1nAm+nm3FT
	DK0mm7IdRGnCyrWQswIO1uxgqiBB09NxWMV6pvjWNVBNb/NdzQGh6pgmPt/Aa5ph1heq
	QcIm0L8bTRCUMYItGVAqvTOSz2NNPW3Jz9e/pizY25+0uHhEvnEeMUYkD4Mj93j1JmHZ
	IbWOJi23dMy813e6THsxWhmKxj0iTSw5gAXOwL7JDgivsDkyXAghdXvmmc2T4dTe0dqY
	K2v3fTszek/fEVOKGIvbOdtkYnpTdPVfjV2uGFIHyh8DcQkeOsCtnriKyQh51PYi5YMR
	X8eg==
X-Received: by 10.194.83.97 with SMTP id p1mr1062604wjy.17.1360228466787;
	Thu, 07 Feb 2013 01:14:26 -0800 (PST)
Received: from debian.x201.phnet ([217.193.148.98])
	by mx.google.com with ESMTPS id q13sm7685910wie.0.2013.02.07.01.14.25
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Thu, 07 Feb 2013 01:14:25 -0800 (PST)
Message-ID: <51137070.7030105@gmail.com>
Date: Thu, 07 Feb 2013 10:14:24 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.11) Gecko/20121122 Icedove/10.0.11
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: does grub-emu is supposed to build right ? (was Re: grub2-rc1-emu
	under cygwin)
References: <510AEE21.20104@laposte.net> <51130C3A.3070003@laposte.net>
In-Reply-To: <51130C3A.3070003@laposte.net>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigE764EB1914543E31942348FD"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.212.171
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
X-List-Received-Date: Thu, 07 Feb 2013 09:14:38 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigE764EB1914543E31942348FD
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 07.02.2013 03:06, Cyrille Lefevre wrote:

> manually editing the Makefile

After such a manipulation, no, it's not supposed to build.
Apparently you have missed export.h altogether.
--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enigE764EB1914543E31942348FD
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlETcHAACgkQNak7dOguQgmEXQD+KjfeRkOM6Rs5Qv2HepdsHPen
Xb72Rj/xm0kRPn3OmzgA/38oEtQeCmB0wyajjUeTQG/KVtkWHLz1Xwvz/c7/9u9X
=jzWZ
-----END PGP SIGNATURE-----

--------------enigE764EB1914543E31942348FD--

