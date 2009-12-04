Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NGaxE-0003Wh-PU
	for mharc-grub-devel@gnu.org; Fri, 04 Dec 2009 11:24:24 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NGaxC-0003WD-Tb
	for grub-devel@gnu.org; Fri, 04 Dec 2009 11:24:22 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NGax8-0003S1-39
	for grub-devel@gnu.org; Fri, 04 Dec 2009 11:24:22 -0500
Received: from [199.232.76.173] (port=41367 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NGax7-0003Rl-V0
	for grub-devel@gnu.org; Fri, 04 Dec 2009 11:24:18 -0500
Received: from mail-ew0-f209.google.com ([209.85.219.209]:52737)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1NGax7-0003xc-Lf
	for grub-devel@gnu.org; Fri, 04 Dec 2009 11:24:17 -0500
Received: by ewy1 with SMTP id 1so245008ewy.34
	for <grub-devel@gnu.org>; Fri, 04 Dec 2009 08:24:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=GiXDVG/Jsv/29Ezrh9pI4q/4IPv+JEJlZIdxR2nr+t4=;
	b=qA44VSEsLUIyLwTfps/PWM3qanWXR31zHDHeaCRukEU91v4f4xkvbMPx5zbNjs9yQG
	6Xn85on/dGT6mR7ltM1DuxXG94040q41f/d03/FstA9YqEVjLV6FbMCxwAphvZ079WwF
	3HGDisA2TEYKvcml7DbQ5OW1sbV/F6eQBUxGg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=TYcQdP1O/UNL9y2dqAJZVOfNti2CrQmx8loqy7/7VjfN+N7mpQmgkqhCrc+l5lTI3T
	xVQMF2UqwKF25mtuQwg3UqODSatOg4eqpGd3BnPGWHRw9Fo4lfSa+hTt/1QLS/oRQJqe
	I+FUIWd4mWgAUUhzly/Y1L0BTmBuuVdknBiDI=
Received: by 10.213.104.10 with SMTP id m10mr3389496ebo.62.1259943856002;
	Fri, 04 Dec 2009 08:24:16 -0800 (PST)
Received: from debian.bg45.phnet (gprs15.swisscom-mobile.ch [193.247.250.15])
	by mx.google.com with ESMTPS id 16sm1964659ewy.6.2009.12.04.08.24.14
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 04 Dec 2009 08:24:14 -0800 (PST)
Message-ID: <4B1937A2.60005@gmail.com>
Date: Fri, 04 Dec 2009 17:24:02 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20091204155853.GA30900@thorin>
In-Reply-To: <20091204155853.GA30900@thorin>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig7F36FBF2894D81945E50262F"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: mips/*/time.h
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 04 Dec 2009 16:24:23 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig7F36FBF2894D81945E50262F
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Robert Millan wrote:
> Hi,
>
> In mips branch grub_cpu_idle() is provided by grub/mips/yeeloong/time.h=

> and grub/mips/qemu-mips/time.h, but there's no grub/mips/time.h.
>
> This breaks mipsel-emu port, which lacks this definition.  Why not merg=
e
> mips/yeeloong/time.h and mips/qemu-mips/time.h into mips/time.h ?  Both=

> files are identical.
>
>  =20
Both are stubs actually. Why does *-emu needs these files at all? *-emu
doesn't see this type of machine info. It should just use host function
for both cpu_idle and get_rtc


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig7F36FBF2894D81945E50262F
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAksZN6kACgkQNak7dOguQgmCcAD+ORKBw31iUeHbmxs06/3yiLsd
jXpqM5d2372XLNEeRCMA/3Ogrok5tlqxaFuG94dJcglxn6Kml4oDM6QAxPIvi5l1
=rHrW
-----END PGP SIGNATURE-----

--------------enig7F36FBF2894D81945E50262F--


