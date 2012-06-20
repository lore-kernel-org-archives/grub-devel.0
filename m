Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ShGlx-0006fA-9X
	for mharc-grub-devel@gnu.org; Wed, 20 Jun 2012 05:00:21 -0400
Received: from eggs.gnu.org ([208.118.235.92]:48927)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ShGlp-0006eg-Mv
	for grub-devel@gnu.org; Wed, 20 Jun 2012 05:00:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ShGle-0004d6-FU
	for grub-devel@gnu.org; Wed, 20 Jun 2012 05:00:13 -0400
Received: from mail-we0-f169.google.com ([74.125.82.169]:61839)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ShGld-0004bg-Vw
	for grub-devel@gnu.org; Wed, 20 Jun 2012 05:00:02 -0400
Received: by wefh52 with SMTP id h52so6466706wef.0
	for <grub-devel@gnu.org>; Wed, 20 Jun 2012 01:59:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=PRJbrsofgk/FCy9ymoROc4OjI2HVfWIP9yPNxt+lvU8=;
	b=UdWFmI6lefNXIQYorO0ganpp+EqiOclmgCuzLNWCGhq2WGFuO5H0vbkteXdCz+fPB4
	LvP1Bmzz6z9TUgKwWekQgKzzgAshyW+S5GIp5hCYwHIE/7LQM+TijMLaDODFlqDSLoOU
	gfKvkVs4BIk3Tg/zrbRpNByTKXQDZ/O4kongmE2OQ1yqxQb12OYFoEchPyR7gxinrnYg
	U+PiONrx4GNQHEBhKntH8m/6+jCTBkySzPzZlYvk5EnmU0343rge81dSmTsq0FT27SDF
	aE2opy+k3ytJhsrNn1D09RA6O1Uyw5zrbUH2v+ESojx+Wp/2fk20IRJkgV4ZXFU6+pwI
	RCrw==
Received: by 10.216.213.226 with SMTP id a76mr12280553wep.142.1340182799692;
	Wed, 20 Jun 2012 01:59:59 -0700 (PDT)
Received: from debian.x201.phnet (105-234.197-178.cust.bluewin.ch.
	[178.197.234.105])
	by mx.google.com with ESMTPS id db7sm37881068wib.6.2012.06.20.01.59.58
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 20 Jun 2012 01:59:59 -0700 (PDT)
Message-ID: <4FE19109.5000706@gmail.com>
Date: Wed, 20 Jun 2012 10:59:53 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.4) Gecko/20120510 Icedove/10.0.4
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Trying to ping Vladimir Serbinenko
References: <27304994356980754487@scdbackup.webframe.org>
In-Reply-To: <27304994356980754487@scdbackup.webframe.org>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig71624DB59D3F0A076054D61C"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.82.169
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
X-List-Received-Date: Wed, 20 Jun 2012 09:00:19 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig71624DB59D3F0A076054D61C
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 20.06.2012 10:11, Thomas Schmitt wrote:

> Hi,
>=20
> since more than a week, my mail discussion with Vladimir about
>   https://lists.gnu.org/archive/html/grub-devel/2012-01/msg00061.html
> has stalled. (I did not see that mail in January but was pointed to
> it by Vladimir a month ago. xorriso is now making progress on the issue=
=2E)
>=20

Sorry, got busy last times. I've read your mail, just haven't answered
yet. Will try to do so today

>=20
> One question is particularly urgent:
>=20
> Vladimir prescribed MBR partition type 0x42 for PReP.
> About any other list of partition types says 0x41 instead.
> Vladimir: Can you confirm 0x41 ?
>=20

Yes, it is 41. I typoed once in first spec and corrected you to 41 ever
since.

>=20
> -----------------------------------------------------------------------=
--
> Vladimir: Did you get these mails by me ?
> If yes, did you answer them ?
>=20
>=20
> Sun, Jun 10 2012 10:03:12 +0200
> Re: Detailfragen zu -prep-boot und -chrp-boot.
>=20
> Sun, Jun 10 2012 12:39:07 +0200
> Re: Detailfragen zu -prep-boot und -chrp-boot.
>=20
> Sun, Jun 10 2012 16:25:19 +0200
> Backup GPT ist nun am Ende des Image
>=20
> Sun, Jun 10 2012 21:18:44 +0200
> Von -as mkisofs -fat nach Ecma119Image.fat
>=20
> Tue, Jun 12 2012 14:05:55 +0200
> Provisorische Moeglichkeit fuer PreP und EFI GPT
>=20
> Tue, Jun 12 2012 22:07:05 +0200
> CHRP boot kombinierbar mit HFS+ ?
>=20
> Thu, Jun 14 2012 14:11:25 +0200
> Umgebuat: hfsplus_classes.c und hfsplus_decompose.c
>=20
> Mon, Jun 18 2012 15:56:49 +0200
> Overall goals: Wo wir jetzt stehen
>=20
> Tue, Jun 19 2012 12:15:16 +0200
> grub-install revamp and grub-mkrescue adjustments <-> Overall goals
>=20
> Tue, 19 Jun 2012 21:10:39 +0200
> Re: grub-install revamp and grub-mkrescue adjustments <-> Overall goals=

> (Correcting my confusion about -boot-info-table and isohybrid)
>=20

Yes, got all of them. Just some other stuff was more important.

> -----------------------------------------------------------------------=
--
>=20
>=20
> Have a nice day :)
>=20
> Thomas
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enig71624DB59D3F0A076054D61C
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk/hkQkACgkQNak7dOguQgkjgAD8C0RpTqM9N32+9RR0AxVyxSOc
J1veHYqKMEe8QfUaM9MBALHErsOOjeumB5JgTWhXrqiSEuZAZrbr9w2SGNeg0ysf
=u8Eu
-----END PGP SIGNATURE-----

--------------enig71624DB59D3F0A076054D61C--

