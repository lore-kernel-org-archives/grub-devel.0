Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QaI40-0007kH-GF
	for mharc-grub-devel@gnu.org; Fri, 24 Jun 2011 21:53:36 -0400
Received: from eggs.gnu.org ([140.186.70.92]:52053)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QaI3x-0007iS-Dq
	for grub-devel@gnu.org; Fri, 24 Jun 2011 21:53:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QaI3w-0000nv-8W
	for grub-devel@gnu.org; Fri, 24 Jun 2011 21:53:33 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:50840)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QaI3w-0000nk-1T
	for grub-devel@gnu.org; Fri, 24 Jun 2011 21:53:32 -0400
Received: by wwf22 with SMTP id 22so2701536wwf.30
	for <grub-devel@gnu.org>; Fri, 24 Jun 2011 18:53:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=z4MPmeuLSEUJN0NVS3IWMGcMSI3dmm1uaxa7DHf7xiM=;
	b=N14qvT0y1HRItdrJaUcq2PEMi7kbFRsMphz9V0wTizEdimJzQAvH4XHQcr7Z24mPJ4
	UhRlC3OaqwkwU/kvxahNxCl9M6G23Aflula7SLsHdzh7J+ngbSsV6uiu5Mh3H38/mSSM
	ZbvZsL5xDLzEhoKiFdhObm1D4gmZYZrvQKPWY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=bNGgrTPpeNoNoeyoJ1TEj6X4jGq/QfOvwafmsV3zfSKiGHJU/0iLr2HAtnh0ILOmxx
	g+kTc+hgjov94MzIFteytF0SqJ5vslJC2/91qxGcQzTuamgvIC1hUrkiPTcpmzkaXuH3
	LcQg9CPzLowwqwVbapa+mJXUGiea4k7hdntKk=
Received: by 10.216.62.3 with SMTP id x3mr215454wec.77.1308966810968;
	Fri, 24 Jun 2011 18:53:30 -0700 (PDT)
Received: from debian.x201.phnet (6.71.63.81.cust.bluewin.ch [81.63.71.6])
	by mx.google.com with ESMTPS id gb6sm2402837wbb.0.2011.06.24.18.53.26
	(version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 24 Jun 2011 18:53:27 -0700 (PDT)
Message-ID: <4E053F95.5040307@gmail.com>
Date: Sat, 25 Jun 2011 03:53:25 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.17) Gecko/20110606 Iceowl/1.0b2 Icedove/3.1.10
MIME-Version: 1.0
To: grub-devel@gnu.org, Evgeny Kolesnikov <evgenyz@gmail.com>
Subject: Re: [PATCH] Font antialiasing v2
References: <1267019540.8797.9.camel@EK>
In-Reply-To: <1267019540.8797.9.camel@EK>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig6A67C3E554CA9D3180724B75"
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
X-List-Received-Date: Sat, 25 Jun 2011 01:53:34 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig6A67C3E554CA9D3180724B75
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Was this the latest version? I wanted to apply this feature but this
seems to be latest version but doesn't contain requested corrections.
On 24.02.2010 14:52, Evgeny Kolesnikov wrote:
> Hello!
>
> Here is improved patch for fonts anti-aliasing. Includes:
>
> 1) Optimized blending blitters for 8-bit masks;
> 2) Absolute compatibility with pf2 format. No PFF3 magic additions.
>
> Affected files:
> font/font.c
> include/grub/fbblit.h
> include/grub/font.h                                                    =
                                                                         =
  =20
> include/grub/fontformat.h
> include/grub/video.h
> util/grub-mkfont.c
> video/video.c
> video/fb/fbblit.c
> video/fb/fbutil.c
> video/fb/video_fb.c
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig6A67C3E554CA9D3180724B75
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk4FP5UACgkQNak7dOguQgmcRQD+JiRLAiBgq/9ENGQRSwR1nARI
Z/MH71FXDaMeU8JNsYkBALI9xSzMGgl+0MZUmDUFlQVfthbHXx9m8rrqlhFz/IxI
=EMPb
-----END PGP SIGNATURE-----

--------------enig6A67C3E554CA9D3180724B75--

