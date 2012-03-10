Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S6KXl-0000fA-9J
	for mharc-grub-devel@gnu.org; Sat, 10 Mar 2012 06:33:01 -0500
Received: from eggs.gnu.org ([208.118.235.92]:40961)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1S6KXi-0000eY-JA
	for grub-devel@gnu.org; Sat, 10 Mar 2012 06:32:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1S6KXg-0002Bi-L4
	for grub-devel@gnu.org; Sat, 10 Mar 2012 06:32:58 -0500
Received: from mail-we0-f169.google.com ([74.125.82.169]:43472)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1S6KXg-0002Ba-Bt
	for grub-devel@gnu.org; Sat, 10 Mar 2012 06:32:56 -0500
Received: by werj55 with SMTP id j55so2262448wer.0
	for <grub-devel@gnu.org>; Sat, 10 Mar 2012 03:32:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=6J6DCK+YMRKvQ4yLo22oAWPCwjGCcD1dZaiEeLZ601A=;
	b=FnI1Z0bUC8UafyJIAE3CPeRK3E8TuH7+Vrrn5e9AgLLg9ze24xofIDDFbTl+u1WUZd
	AejwPEUZ1olyUzZ5YBtZi+ylkACWu1yPQm1hYenK5lrcugOPl4USMv32Qg0k5gB7tcoT
	4YXItiuGUehukfBaZGy4+MMFhkTq2Hj/XrTdfRfURr9zQwjzniXEy+0Wa/pP7wj3BiqY
	bOGt1HQanROs1KH1OD/e8aUOBXfOvBQ4l/5PEBHm6pN2BcZ8BrRgchaEEwkflg2/n7ZA
	YbAc1koEojuKt+0aFkCPrsOoYYUB4J7O2YCC4EZ+WlHiva/aUt0Ky3kKcQ0D37aGt4rM
	fJOQ==
Received: by 10.180.85.69 with SMTP id f5mr12408240wiz.18.1331379174421;
	Sat, 10 Mar 2012 03:32:54 -0800 (PST)
Received: from fedora.x201.phnet (60-68.203-62.cust.bluewin.ch. [62.203.68.60])
	by mx.google.com with ESMTPS id ff2sm24845848wib.9.2012.03.10.03.32.50
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sat, 10 Mar 2012 03:32:53 -0800 (PST)
Message-ID: <4F5B3BCD.9050601@gmail.com>
Date: Sat, 10 Mar 2012 12:32:29 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0) Gecko/20120131 Thunderbird/10.0
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [PATCH] Don't install empty starfield directory
References: <CAJ0EP40OhEd41p4aihAKsYe+XNDogyiVJsa1am-yx-ica1ZxuA@mail.gmail.com>
In-Reply-To: <CAJ0EP40OhEd41p4aihAKsYe+XNDogyiVJsa1am-yx-ica1ZxuA@mail.gmail.com>
X-Enigmail-Version: 1.3.5
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigB125D65DF5BB314F3386E623"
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
X-List-Received-Date: Sat, 10 Mar 2012 11:33:00 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigB125D65DF5BB314F3386E623
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 06.03.2012 01:30, Mike Gilbert wrote:
> If the starfield theme is disabled, the build system currently creates
> an empty directory when you run make install. This confuses
> grub-install, which simply checks for -d $pkgdatadir/themes/starfield.
Changed it to

-f $pkgdatadir/themes/starfield/theme.txt

> The attached patch avoid creating the empty directory by moving the
> definition of starfielddir to within the COND_STARFIELD conditional
> block.
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigB125D65DF5BB314F3386E623
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk9bO80ACgkQNak7dOguQgnN/wEAqfMlIkHjuL+5SPsU/K5ElkiN
IeCjV70mZmaP1CGYZRAA/3R4B7n9hkwxrM+hwRGLLOCbVYNRcJ908MVcwHY+34NJ
=I7h3
-----END PGP SIGNATURE-----

--------------enigB125D65DF5BB314F3386E623--

