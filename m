Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UamHm-0007Uy-Ua
	for mharc-grub-devel@gnu.org; Fri, 10 May 2013 08:18:55 -0400
Received: from eggs.gnu.org ([208.118.235.92]:40522)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UamHj-0007O1-Ao
	for grub-devel@gnu.org; Fri, 10 May 2013 08:18:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UamHi-0000II-2k
	for grub-devel@gnu.org; Fri, 10 May 2013 08:18:51 -0400
Received: from mail-ea0-x233.google.com ([2a00:1450:4013:c01::233]:34081)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UamHh-0000Hx-Ru
	for grub-devel@gnu.org; Fri, 10 May 2013 08:18:49 -0400
Received: by mail-ea0-f179.google.com with SMTP id h14so2137589eaj.10
	for <grub-devel@gnu.org>; Fri, 10 May 2013 05:18:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=cO+XxxSb30qNsgzolCo8JfvRnRYAMZaYSmjbF8BlSu8=;
	b=Bdkz7asjZV8vCMG3QAJAfsw7KPFsSgjHLyMnTGlqebcPeLp7hQkgihddkBg5n1V98L
	oBQRfySiSIiZtLWgkFbMmZZuySnApqRCkGbBQ2kXTQxYPC0tEjtWvhs6ubh4zFr1a+5U
	cQwt21hzHaQWTk0A5HMbCK5lYKg1TRIt946f6HeXmwiyaGhwgrqV24Dga4ClMumEg0fY
	8J3QNzWUqk4htjLshQ9OY1BMXYz807fOopV/QSV9fFFoTn3ceafwXkami4nXJ1pG8PCY
	juViCURYZBlC2H+Yg/5Sjc2atSI5mMEPdye7wJlnXok9uBT32V5GPDuaxAlZjKyxDurj
	40Ug==
X-Received: by 10.14.3.137 with SMTP id 9mr41297059eeh.0.1368188328658;
	Fri, 10 May 2013 05:18:48 -0700 (PDT)
Received: from debian.x201.phnet (85-235.197-178.cust.bluewin.ch.
	[178.197.235.85])
	by mx.google.com with ESMTPSA id e2sm3189483eem.16.2013.05.10.05.18.45
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Fri, 10 May 2013 05:18:47 -0700 (PDT)
Message-ID: <518CE5A2.3060500@gmail.com>
Date: Fri, 10 May 2013 14:18:42 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.12) Gecko/20130116 Icedove/10.0.12
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Loading OS/X 10.7 by grub x86_64-efi fails
References: <20130509223205.2ce91646@opensuse.site>
In-Reply-To: <20130509223205.2ce91646@opensuse.site>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig4EF110B35BC8AC831BEA5D0A"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::233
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
X-List-Received-Date: Fri, 10 May 2013 12:18:52 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig4EF110B35BC8AC831BEA5D0A
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 09.05.2013 20:32, Andrey Borzenkov wrote:

> I have MacBook (Pro?) 3.1 with OS/X 10.7. I installed as second OS
> openSUSE 12.3 using EFI CD boot (worked just fine) and x86_64-efi
> grub2. I had to manually bless grub on EFI partition to actually boot
> it. os-prober also found installed OS/X and added to boot menu.
>=20
> The problem is, both 32 and 64 menu options crash during boot. Is it
> supposed to work in the first place? If yes, which diagnostic I can
> collect to debug it further?

I suppose that the bootargs structure may have changed. I'll look into
it, thank you for reporting.

>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20




--------------enig4EF110B35BC8AC831BEA5D0A
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlGM5aIACgkQNak7dOguQglu7QD/YhMri8dXgOR+SbKl0daEG4H5
/zXitq3Dyr+T/POApZAA/02bsQoqAgSK3X0gpCqIjtxjCmMwcf72JSaKWz6dC1gS
=Qs2o
-----END PGP SIGNATURE-----

--------------enig4EF110B35BC8AC831BEA5D0A--

