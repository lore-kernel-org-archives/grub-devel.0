Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QjrB2-0006rM-G9
	for mharc-grub-devel@gnu.org; Thu, 21 Jul 2011 07:12:24 -0400
Received: from eggs.gnu.org ([140.186.70.92]:46476)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QjrAy-0006mX-LI
	for grub-devel@gnu.org; Thu, 21 Jul 2011 07:12:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QjrAx-0004mo-LU
	for grub-devel@gnu.org; Thu, 21 Jul 2011 07:12:20 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:46329)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QjrAx-0004mh-Ge
	for grub-devel@gnu.org; Thu, 21 Jul 2011 07:12:19 -0400
Received: by wyg36 with SMTP id 36so929049wyg.0
	for <grub-devel@gnu.org>; Thu, 21 Jul 2011 04:12:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=/DKZMDrtydRdHvDSPWWX95lUGGqQkzUDqhTsaExqCus=;
	b=dv//vmNgMiY2y1wP83DSt2TtL36XXUfBWGr1+w2xvJWuUB7PdGqk+xGdDhFcyg7DBA
	Jg25gcJRUxqJ4JdMbdJj7UAPBIseXpgQLq2KYi/OzbMo//E6MQySueZWK1C0nACgPS4W
	rknvQZdv7iic/OGM6P3/CEVmF3g43gnf5AwZs=
Received: by 10.216.202.40 with SMTP id c40mr109480weo.58.1311246738668;
	Thu, 21 Jul 2011 04:12:18 -0700 (PDT)
Received: from debian.x201.phnet (137.113.63.81.cust.bluewin.ch
	[81.63.113.137])
	by mx.google.com with ESMTPS id z83sm772594weq.44.2011.07.21.04.12.15
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 21 Jul 2011 04:12:17 -0700 (PDT)
Message-ID: <4E280989.3040804@gmail.com>
Date: Thu, 21 Jul 2011 13:12:09 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.18) Gecko/20110626 Iceowl/1.0b2 Icedove/3.1.11
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Sector size on NetBSD
References: <4E10FBB9.5000008@gmail.com>
In-Reply-To: <4E10FBB9.5000008@gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig873A252D51B2CED9CD94F693"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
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
X-List-Received-Date: Thu, 21 Jul 2011 11:12:21 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig873A252D51B2CED9CD94F693
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 04.07.2011 01:31, Gr=C3=A9goire Sutre wrote:
> Hi,
>
> NetBSD does not know about BLKSSZGET.  The attached patch retrieves
> the sector size from the disk label (for NetBSD).
>
Go ahead
> Gr=C3=A9goire
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig873A252D51B2CED9CD94F693
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk4oCYkACgkQNak7dOguQgkFjwD/aVPU+3SkSi0Ho28iGOGSUlIN
1jiEnCgkGjGLcjPgs5YA/10I8zMGhFjfrWfHjCuqjrWTD/8RLCfb7P7KgGscWE6c
=+6Sj
-----END PGP SIGNATURE-----

--------------enig873A252D51B2CED9CD94F693--

