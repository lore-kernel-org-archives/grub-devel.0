Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SILIy-0001xF-Dt
	for mharc-grub-devel@gnu.org; Thu, 12 Apr 2012 10:47:24 -0400
Received: from eggs.gnu.org ([208.118.235.92]:36083)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SILIr-0001wO-2m
	for grub-devel@gnu.org; Thu, 12 Apr 2012 10:47:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SILIk-0004fB-7v
	for grub-devel@gnu.org; Thu, 12 Apr 2012 10:47:16 -0400
Received: from mail-ee0-f41.google.com ([74.125.83.41]:42723)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SILIj-0004eh-VW
	for grub-devel@gnu.org; Thu, 12 Apr 2012 10:47:10 -0400
Received: by eeke53 with SMTP id e53so570936eek.0
	for <grub-devel@gnu.org>; Thu, 12 Apr 2012 07:47:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=E2yqAbasTFrjPD4wgKPSIW9CKOhFX17YhggHQLjep+8=;
	b=fhVDMgGetHwb/MlLx0+XTaNCEmMjloOlysTx4VyBZKjGavRXNuhI0Ge30C8xUipdmR
	VB/QxWAyzPvWBQNoLT2KSMb9IWwV9GILZ4DR91+S49UA1XK+6ms3SMmUVV4eZmNxrvDX
	rlmhnYzGut2kAKCu8h2lDlsYjLvagDJK2Yxh/7JdAJcT2noxaYrH5tEChux85evBdAFV
	4i0IrpdDnnamnqrX2rYAOqtRS63HTlhfw+QQC25Rgq8EfYwwOUg2uCT8J4jwWIzUkPoc
	Q5P9nl/3fGGDyYvfprwv2D5bb2Aorm/5pgzvc0dMdLqwsq3A9IoWoe3niYHpA3piGRK3
	eNdQ==
Received: by 10.213.35.10 with SMTP id n10mr230500ebd.75.1334242027924;
	Thu, 12 Apr 2012 07:47:07 -0700 (PDT)
Received: from debian.x201.phnet (121-234.197-178.cust.bluewin.ch.
	[178.197.234.121])
	by mx.google.com with ESMTPS id y11sm28769501eem.3.2012.04.12.07.47.06
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 12 Apr 2012 07:47:06 -0700 (PDT)
Message-ID: <4F86EAE8.9080006@gmail.com>
Date: Thu, 12 Apr 2012 16:47:04 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.3) Gecko/20120329 Icedove/10.0.3
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: disklabel support
References: <CAF49s6Ge9LZ50rVxeoSDssXAPAS3SoekUkgLuKU30sL2LyCPsQ@mail.gmail.com>
	<4F86DFB9.4010702@gmail.com>
	<CAF49s6FddAUgNrGx0_r4n1D77Un9n6Rtkx7j-vE9bTS2OC7vDQ@mail.gmail.com>
In-Reply-To: <CAF49s6FddAUgNrGx0_r4n1D77Un9n6Rtkx7j-vE9bTS2OC7vDQ@mail.gmail.com>
X-Enigmail-Version: 1.4
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig8FE49683D3EAE43D8A15BD56"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.83.41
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
X-List-Received-Date: Thu, 12 Apr 2012 14:47:22 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig8FE49683D3EAE43D8A15BD56
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 12.04.2012 16:43, tripun goel wrote:
> Please see if this helps ?
> http://leaf.dragonflybsd.org/cgi/web-man?command=3Ddisklabel64&section=3D=
8
It doesn't. You need on-disk format.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig8FE49683D3EAE43D8A15BD56
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk+G6ugACgkQNak7dOguQglBawD+MPRxSUFfMc1dm/JG4s5xBSH+
2DMojmqHdNGb+Eyji4IA/Ag9pCR+wZGQ59qhdSDWdHOcRZY2Bzv2wb7lMY0z2UT/
=skIJ
-----END PGP SIGNATURE-----

--------------enig8FE49683D3EAE43D8A15BD56--

