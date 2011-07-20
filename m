Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QjXbS-0003TL-J0
	for mharc-grub-devel@gnu.org; Wed, 20 Jul 2011 10:18:22 -0400
Received: from eggs.gnu.org ([140.186.70.92]:40138)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QjXbM-0003Rs-TE
	for grub-devel@gnu.org; Wed, 20 Jul 2011 10:18:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QjXbF-0000lX-4U
	for grub-devel@gnu.org; Wed, 20 Jul 2011 10:18:16 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:60438)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QjXbE-0000lK-PT
	for grub-devel@gnu.org; Wed, 20 Jul 2011 10:18:08 -0400
Received: by wwf22 with SMTP id 22so222698wwf.30
	for <grub-devel@gnu.org>; Wed, 20 Jul 2011 07:18:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=g7lAB7St8gYYQAHYhPmpstP6/RyxGocjRHKAbyGpD5Q=;
	b=Fpeq8iAvCf1cZxEul9/xWK0Uj8pMw9fFwqIePzG7HBywOPdSnUv1daKmZXm8g7QQ7S
	qikOGxfxKWEcvl1TfoIzVbOhMm6U1uM297N4qXc3MpEW586cqWghI72lIfEhZSxn2xnr
	+DYYNoFrJACk7jSkuFTyHA+1+U6ZVxBnyiYx8=
Received: by 10.227.43.9 with SMTP id u9mr7623762wbe.74.1311171487953;
	Wed, 20 Jul 2011 07:18:07 -0700 (PDT)
Received: from debian.x201.phnet (gprs19.swisscom-mobile.ch [193.247.250.19])
	by mx.google.com with ESMTPS id gd1sm237839wbb.10.2011.07.20.07.18.05
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 20 Jul 2011 07:18:06 -0700 (PDT)
Message-ID: <4E26E39C.5090602@gmail.com>
Date: Wed, 20 Jul 2011 16:18:04 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.18) Gecko/20110626 Iceowl/1.0b2 Icedove/3.1.11
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Legacy GRUB to GRUB2
References: <CAJnayPBc3yz36=SM2-H+cNPd4-Ra0P5A3R6K1xxK=u_+2bnwvg@mail.gmail.com>
In-Reply-To: <CAJnayPBc3yz36=SM2-H+cNPd4-Ra0P5A3R6K1xxK=u_+2bnwvg@mail.gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigD8793B62E6CABD656E261A03"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.49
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
X-List-Received-Date: Wed, 20 Jul 2011 14:18:21 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigD8793B62E6CABD656E261A03
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 20.07.2011 13:52, Yash Jain wrote:
> Hello All,
> I am using a legacy grub boot-loader with patches provided by GRUB-IMA
> for software integrity and  also i am using trusted GRUB for few
> families.
Treacherous GRUB isn't our software. Moreover it puts your freedom in
danger. For more info http://www.gnu.org/philosophy/can-you-trust.html.
> Now i have to upgrade it to the advanced kernel(2.6.37) which will be
> loaded on ext4 DOM,
> Could you please let me know how can i upgrade to GRUB2(because
> trusted GRUB is based on legacy GRUB) or it is still fine if i can use
> the legacy GRUB to load kernel 2.6.37.
Grab the tarball, then ./configure && make && sudo make install && sudo
grub-install /dev/sdX, replace X with boot drive. You can either reuse
your GRUB legacy config by putting following in grub.cfg:
legacy_source /boot/grub/menu.lst
Or generate modern grub.cfg with
grub-mkconfig -o /boot/grub/grub.cfg
> and also could you let me know that how can i build the legacy GRUB on
> a 64bit machine - when ever i try to build it gives me a error "error:
> GRUB requires a working absolute objcopy; upgrade your binutils".
We don't support GRUB Legacy anymore.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigD8793B62E6CABD656E261A03
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk4m45wACgkQNak7dOguQglMrgD/WzuVELADGQOlNxovM2QnDS13
f5fcFaTdgJq0stFgBOwA/2svDz3AtjSVVfzVMlShxdigzuw1haOoXgAjQF0u0bRo
=6wHL
-----END PGP SIGNATURE-----

--------------enigD8793B62E6CABD656E261A03--

