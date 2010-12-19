Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PUNg7-000137-8a
	for mharc-grub-devel@gnu.org; Sun, 19 Dec 2010 13:08:15 -0500
Received: from [140.186.70.92] (port=51044 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PUNg4-00012m-Nm
	for grub-devel@gnu.org; Sun, 19 Dec 2010 13:08:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PUNg3-000219-IO
	for grub-devel@gnu.org; Sun, 19 Dec 2010 13:08:12 -0500
Received: from mail-wy0-f169.google.com ([74.125.82.169]:37848)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PUNg3-00020e-Bs
	for grub-devel@gnu.org; Sun, 19 Dec 2010 13:08:11 -0500
Received: by wyj26 with SMTP id 26so2357706wyj.0
	for <grub-devel@gnu.org>; Sun, 19 Dec 2010 10:08:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:cc:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=Spspe9g+g1J4iEhsxHbSDsXkuQIwf5cPJnCU8iGGll4=;
	b=AXHKp8h6GVpWyrqnxVkyGom5XiBRiqXu0lzvs96L3brlP70JLka83r15+VCm4/c7s9
	tybvW3AiwbO+Q8lVgxCDmG8ZUQn7eAnza/xWNtj9SAayy2mogG/f44tFHzc6OzpbN7xI
	/DBJSON5ALKOW1gFv+m1n73D5KjXXdMEQRPgU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	b=a3BuAN4CaCOH4+SWzfJ926oOsycsYAUkF2xC9xt5I8gNL+AAS+GjkqFRNG1X4vrZ3h
	CziaOfK1E0n1ZZfTLH74maFKz4s2Xjfd+h65mcvHuMKi3C6mAzDJzfx6t375Fvofbm17
	7trmyPjPebSDRDudEf/RUNpN+aR16CQ8T0ww8=
Received: by 10.227.161.13 with SMTP id p13mr2049063wbx.164.1292782090175;
	Sun, 19 Dec 2010 10:08:10 -0800 (PST)
Received: from debian.bg45.phnet (91-9.203-62.cust.bluewin.ch [62.203.9.91])
	by mx.google.com with ESMTPS id 11sm2036794wbj.13.2010.12.19.10.08.07
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sun, 19 Dec 2010 10:08:09 -0800 (PST)
Message-ID: <4D0E49FD.4070704@gmail.com>
Date: Sun, 19 Dec 2010 19:07:57 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.16) Gecko/20101211 Icedove/3.0.11
MIME-Version: 1.0
To: Phillip Susi <psusi@cfl.rr.com>
References: <4D0D2604.5060607@cfl.rr.com> <4D0D2D33.1050903@gmail.com>
	<4D0E3F04.6040203@cfl.rr.com>
In-Reply-To: <4D0E3F04.6040203@cfl.rr.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig0C46D0FC82AF8A1180CD4187"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Altering the font size
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 19 Dec 2010 18:08:14 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig0C46D0FC82AF8A1180CD4187
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 12/19/2010 06:21 PM, Phillip Susi wrote:
> On 12/18/2010 04:52 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko wrot=
e:
>> The only problem on GRUB side was ignoring errors from
>> FT_Set_Pixel_Sizes. The underlying problem is that freetype is unable =
to
>> scale bitmap fonts like unifont. You can either take the issue to
>> freetype devs or use TTF fonts (TTF font of unifont is available)
>
> That makes sense.  I tried using a ttf:
> /usr/share/fonts/truetype/ubuntu-font-family/Ubuntu-R.tff and get a
> bunch of unknown gsub feature errors for sups, tnum, ss01, sinf, salt,
> pnum, ordn, numr, frac, locl, dnom, case, and calt fetures.
>
They are warnings, not errors


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig0C46D0FC82AF8A1180CD4187
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk0OSf0ACgkQNak7dOguQgnMhAD/bJHajhEwjvfRPo+TTHCoKEkz
3li6UiFgAtcdQGP6G9EA/Rix4J1lP7seHcQHsYGHV9vk8Gdzt5Fbnj5eSu8EaDeS
=xHBa
-----END PGP SIGNATURE-----

--------------enig0C46D0FC82AF8A1180CD4187--

