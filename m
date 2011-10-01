Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RA6xw-000463-3a
	for mharc-grub-devel@gnu.org; Sat, 01 Oct 2011 17:19:24 -0400
Received: from eggs.gnu.org ([140.186.70.92]:58313)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RA6xr-0003yc-4L
	for grub-devel@gnu.org; Sat, 01 Oct 2011 17:19:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RA6xp-00080Z-TO
	for grub-devel@gnu.org; Sat, 01 Oct 2011 17:19:19 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:51330)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RA6xp-00080U-NH
	for grub-devel@gnu.org; Sat, 01 Oct 2011 17:19:17 -0400
Received: by bkbzs2 with SMTP id zs2so3794906bkb.0
	for <grub-devel@gnu.org>; Sat, 01 Oct 2011 14:19:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=qhJnw2hWr8YH2aEqwpR/15haUPI7OXJCpd1dRjaQcOs=;
	b=QTogEf2flSaqL+kcCoo3jU3h6fgdJLdoUdqlApKTvXa89vKOkXY8HgpbgN0m7NiqlF
	LJyb8/ApwUXFi0OSZ7wQ8dyB8PUh9dhoK9p6qUp/xAN45gcdFITnPc+3NEQqvZXIKEKd
	UT9kvKnxJrbsEKZ1LmcZrP79ZoXGosFZWYGSY=
Received: by 10.223.97.220 with SMTP id m28mr20993785fan.20.1317503956610;
	Sat, 01 Oct 2011 14:19:16 -0700 (PDT)
Received: from debian.x201.phnet (139-1.62-81.cust.bluewin.ch. [81.62.1.139])
	by mx.google.com with ESMTPS id
	y8sm13302526faj.10.2011.10.01.14.19.12
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sat, 01 Oct 2011 14:19:15 -0700 (PDT)
Message-ID: <4E8783C3.2060309@gmail.com>
Date: Sat, 01 Oct 2011 23:18:59 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.21) Gecko/20110831 Iceowl/1.0b2 Icedove/3.1.13
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Mouse support in GRUB
References: <CAONxnqKsseHrvK6CWhfSxLA171dj+777xd5hBcJbKuGc1pjOgQ@mail.gmail.com>
	<201110012311.37365.plr.vincent@gmail.com>
In-Reply-To: <201110012311.37365.plr.vincent@gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig42DF84B647D95E8A4425046A"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.214.41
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
X-List-Received-Date: Sat, 01 Oct 2011 21:19:20 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig42DF84B647D95E8A4425046A
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 01.10.2011 23:11, Vincent Pelletier wrote:
> More seriously, I feel the only value in this patch is in the ieee1275 =

> wrappers for framebuffer entrypoints.
Yes, that's interesting. We have ieee1275 framebuffer support on ppc but
it fails and hence is disabled on sparc. Expecting this patch will allow
me to find out why.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig42DF84B647D95E8A4425046A
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk6Hg8MACgkQNak7dOguQgmzZAEAw4ZXfT8QthAhofHwMgJUhuzt
Frex6uCxIbI3pBgJheQA/R0syX7eobhXlIniDUAg7WngIDXkCC4U7nEXRZTsQ/rp
=BkF5
-----END PGP SIGNATURE-----

--------------enig42DF84B647D95E8A4425046A--

