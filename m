Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VoPue-0008Nt-K0
	for mharc-grub-devel@gnu.org; Wed, 04 Dec 2013 22:47:40 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60801)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VoPuW-0008NE-KX
	for grub-devel@gnu.org; Wed, 04 Dec 2013 22:47:37 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VoPuR-0008MZ-4p
	for grub-devel@gnu.org; Wed, 04 Dec 2013 22:47:32 -0500
Received: from mail-ea0-x22a.google.com ([2a00:1450:4013:c01::22a]:54562)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VoPuQ-0008MQ-UJ
	for grub-devel@gnu.org; Wed, 04 Dec 2013 22:47:27 -0500
Received: by mail-ea0-f170.google.com with SMTP id k10so11116643eaj.29
	for <grub-devel@gnu.org>; Wed, 04 Dec 2013 19:47:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=N4SebRaHrU3FlWVqlon83qgNf7V53xputHXS0QP4e74=;
	b=J/nNrUwcQHMdAkFeTbh39Zl9Y0BKJUotoOM57Ht0g14SmaJzpx9976urwCl0kvSM5I
	It9oM7iu+uG6z4iHVKntCWbcSATFjxCRN496rtpgcxK2xGonOsE4mMZB+h2SDjMsAT0D
	huHerIj8/8cTocI9k7XiKXlzCmkpotocOSaTx7TjOoB3UVssVdNuquTSjmmXStigSHc2
	VZVpT5quhuEEQr0LA0+p/RncSOASBo8mMDbrH8kuXKtTAg/ZjFP/gPT9ievz8u4/KCkw
	uI/Ej75dg3yaIn9ynOyNjSU4jdnXmQf3RbY6bCmYNYdPRR426yG1lzRpl4Hpr8Q0X9Au
	QcyQ==
X-Received: by 10.14.8.1 with SMTP id 1mr10265424eeq.65.1386215245918;
	Wed, 04 Dec 2013 19:47:25 -0800 (PST)
Received: from [192.168.1.16] (85-188.196-178.cust.bluewin.ch.
	[178.196.188.85]) by mx.google.com with ESMTPSA id
	n1sm101335755eep.20.2013.12.04.19.47.24 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Wed, 04 Dec 2013 19:47:24 -0800 (PST)
Message-ID: <529FF74B.6090609@gmail.com>
Date: Thu, 05 Dec 2013 04:47:23 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Built-in module
References: <CAHRe4pO9xK8mw5_9o-ucKtwRE3zykosHRQwaFDyOBA+pDwUcww@mail.gmail.com>
In-Reply-To: <CAHRe4pO9xK8mw5_9o-ucKtwRE3zykosHRQwaFDyOBA+pDwUcww@mail.gmail.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2DOPXUIJAHHUPLQOPLNUR"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::22a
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
X-List-Received-Date: Thu, 05 Dec 2013 03:47:38 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2DOPXUIJAHHUPLQOPLNUR
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Do not use HTML mail on mailing lists. It looks awful and increases
traffic needlessly.
On 05.12.2013 04:09, Trinh Van Thanh wrote:
> Hi all,
>=20
> I see that there is many compiled modules in /boot/grub/. When
> necessary, it can load by using "insmod" command. But I want to
> integrate some modules into grub. Is this possible?
>=20
> --=20
> *Tr=E1=BB=8Bnh V=C4=83n Th=C3=A0nh*
>=20
> Add: No.5, 64/25 Lane, Phan Dinh Giot Street, Thanh Xuan Dist, Hanoi.
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



------enig2DOPXUIJAHHUPLQOPLNUR
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKf90wACgkQmBXlbbo5nOu6gQD/fMjz+d5Bm9vhW2tTcpixo/gL
gik1Eq0J+npvF0LlZl0BAJIYoCtAoP04AYGM/MgaMzFpE2S/NiKkXCpuGe67W8uX
=IfDW
-----END PGP SIGNATURE-----

------enig2DOPXUIJAHHUPLQOPLNUR--

