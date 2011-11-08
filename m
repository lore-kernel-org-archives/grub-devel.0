Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RNtNC-0004e9-Vz
	for mharc-grub-devel@gnu.org; Tue, 08 Nov 2011 16:38:26 -0500
Received: from eggs.gnu.org ([140.186.70.92]:42226)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RNtN9-0004dp-CS
	for grub-devel@gnu.org; Tue, 08 Nov 2011 16:38:24 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RNtN7-0001pz-F8
	for grub-devel@gnu.org; Tue, 08 Nov 2011 16:38:23 -0500
Received: from mail-fx0-f41.google.com ([209.85.161.41]:46895)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RNtN7-0001pn-85
	for grub-devel@gnu.org; Tue, 08 Nov 2011 16:38:21 -0500
Received: by faaq16 with SMTP id q16so1281452faa.0
	for <grub-devel@gnu.org>; Tue, 08 Nov 2011 13:38:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=PxX1XR/wxXcFMrxH/bk+ADgTXhk9VozSuYmX2aHq40w=;
	b=KK8l6xZ2Chr1f2fgGMZA9BHCfWpJiH8pDywd64dNaJaMOFD1BxNvdZ09ROePQZ/Zb1
	+qZNoBfS7Nf3Pj+HwZdq1YZIZqLk5GC0tMoMzGVCCnhkC786e7qVlMmFAIsZp8qB6hH5
	Y2ayo5P17hsMSmiRj26VUKKgPW/uGhv6a19I4=
Received: by 10.223.61.131 with SMTP id t3mr28996603fah.26.1320788300417;
	Tue, 08 Nov 2011 13:38:20 -0800 (PST)
Received: from debian.x201.phnet (gprs37.swisscom-mobile.ch. [193.247.250.37])
	by mx.google.com with ESMTPS id
	y17sm3817481faa.22.2011.11.08.13.38.16
	(version=TLSv1/SSLv3 cipher=OTHER);
	Tue, 08 Nov 2011 13:38:17 -0800 (PST)
Message-ID: <4EB9A146.5090606@gmail.com>
Date: Tue, 08 Nov 2011 22:38:14 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.23) Gecko/20111010 Iceowl/1.0b2 Icedove/3.1.15
MIME-Version: 1.0
To: oi-dev@openindiana.org, The development of GRUB 2 <grub-devel@gnu.org>,
	developer@lists.illumos.org
Subject: Re: [oi-dev] [PATCH] Support OpenIndiana in GRUB2
References: <4EB8839C.2000701@gmail.com> <4EB884CD.2050106@gmail.com>
	<4EB99F38.7020303@alum.mit.edu>
In-Reply-To: <4EB99F38.7020303@alum.mit.edu>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig055D56AAB9A37AE7544D2218"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.161.41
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
X-List-Received-Date: Tue, 08 Nov 2011 21:38:24 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig055D56AAB9A37AE7544D2218
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable


> Once zfs boot/root came on the scene I stopped using Install entirely.
>
> You can find some documentation on Install.sh at
> http://hub.opensolaris.org/bin/view/Community+Group+on/devref_5 but I d=
on't
> think it's worth going out of your way to support this use case.
>
Thanks for the information. Given that GRUB2 has a complete ZFS support
(including raidz and crypto) unless UFS installs are still a target I
see no reason resurrect something that didn't work properly in the first
place and probably is degraded by now.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig055D56AAB9A37AE7544D2218
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk65oUYACgkQNak7dOguQgnhEwD/Tepco5VfWMOG7aOLeTx88dSp
jUuEyNd9+6r1KN218LIA/1+Xx3Gq9NOlA+/jaOyhqhKvg1iP94fnOseVPFSTr8QU
=GD7/
-----END PGP SIGNATURE-----

--------------enig055D56AAB9A37AE7544D2218--

