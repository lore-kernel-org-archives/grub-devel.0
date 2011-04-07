Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q7qmL-00065g-NE
	for mharc-grub-devel@gnu.org; Thu, 07 Apr 2011 11:05:49 -0400
Received: from [140.186.70.92] (port=50790 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q7qmI-00064a-GN
	for grub-devel@gnu.org; Thu, 07 Apr 2011 11:05:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q7qmG-0001DI-FL
	for grub-devel@gnu.org; Thu, 07 Apr 2011 11:05:46 -0400
Received: from mail-fx0-f41.google.com ([209.85.161.41]:45954)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q7qmG-0001D5-8n
	for grub-devel@gnu.org; Thu, 07 Apr 2011 11:05:44 -0400
Received: by fxm18 with SMTP id 18so2152659fxm.0
	for <grub-devel@gnu.org>; Thu, 07 Apr 2011 08:05:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:cc
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=KM4GcrVXFsW50h2c5+wg4TfvhGkn30wguKk/hsNqdmQ=;
	b=ZEx8E/GVuaOeWnQxTCHU2iRJbJbqLfYkzUmd8CHnkW1rEnbcFZ/9LKBLrKNTzBUWyt
	j3M5UAu+37U7mwoN6enYUHFsDzcHm7P841B0Sz5dF0lE2/ChxC0fDKtzfgPFZ/4R7UH4
	1//4CNFjXSyehQzGLUhDO+rDewPg97Tsq6vSc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:cc:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=LbmYDUGnVRhFEYwNcCmVUzSa6G03k3WYK0f6mveidGKQmNLdhA/WaCbP0P4GzyNqHY
	NA48TrGJQ0z+0oISNlXgKr1c2ESlxwLAZeiBTFWG+5eyYf5pS0bX/A4aB4ZC0WWMau2F
	JQwuvtExntXutAk9T9blagWFmY8OENrCJLVhY=
Received: by 10.223.75.1 with SMTP id w1mr1003013faj.17.1302188743509;
	Thu, 07 Apr 2011 08:05:43 -0700 (PDT)
Received: from debian.x201.phnet (gprs59.swisscom-mobile.ch [193.247.250.59])
	by mx.google.com with ESMTPS id 17sm510335far.43.2011.04.07.08.05.41
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 07 Apr 2011 08:05:42 -0700 (PDT)
Message-ID: <4D9DD2C2.8070207@gmail.com>
Date: Thu, 07 Apr 2011 17:05:38 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.15) Gecko/20110402 Iceowl/1.0b2 Icedove/3.1.9
MIME-Version: 1.0
CC: The development of GNU GRUB <grub-devel@gnu.org>
References: <BANLkTiko0UDYzzxk0Og7Nja1CNgJ9iRQkg@mail.gmail.com>	<4D9C211E.3090002@gmail.com>	<BANLkTim_fjGLFEutgPX1cgnefaWDi5mQog@mail.gmail.com>	<4D9C5921.2080408@gmail.com>	<BANLkTimCtxO-8kU-ODxDo4hqX6=o+eYcxA@mail.gmail.com>	<4D9C82D9.8040305@gmail.com>
	<BANLkTik0Q2A0FWLhe6JDzA__NnzmQbYTrA@mail.gmail.com>
In-Reply-To: <BANLkTik0Q2A0FWLhe6JDzA__NnzmQbYTrA@mail.gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigE75BFC47820BDE972EDF7AF8"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.161.41
Subject: Re: With grub.cfg Linux Kernel boot hangs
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
X-List-Received-Date: Thu, 07 Apr 2011 15:05:47 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigE75BFC47820BDE972EDF7AF8
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 07.04.2011 13:13, Naresh Bhat wrote:
> 1. I have downloaded GRUB from ftp://alpha.gnu.org/gnu/grub/
> 2. No luck with debug=3Drelocator option. Same thing is repeated.
I need the output with debug=3Drelocator in latest bzr. Also the pohotos
you sent me contain only EFI shell

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigE75BFC47820BDE972EDF7AF8
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk2d0sIACgkQNak7dOguQgkhHAEAq08LpFAgghltBr1yZreBleFt
2x/ZyoIw1BZzv/+KnhoBAIbhAEdQb+bhh3EsH3VM5zd5uYm9AOOivDVz4nMlzTqV
=EsFX
-----END PGP SIGNATURE-----

--------------enigE75BFC47820BDE972EDF7AF8--

