Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SS6eG-0006o4-18
	for mharc-grub-devel@gnu.org; Wed, 09 May 2012 09:09:44 -0400
Received: from eggs.gnu.org ([208.118.235.92]:39703)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SS6e9-0006mu-Ll
	for grub-devel@gnu.org; Wed, 09 May 2012 09:09:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SS6e4-0007k4-R2
	for grub-devel@gnu.org; Wed, 09 May 2012 09:09:37 -0400
Received: from mail-wg0-f49.google.com ([74.125.82.49]:55337)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SS6e4-0007jj-IQ
	for grub-devel@gnu.org; Wed, 09 May 2012 09:09:32 -0400
Received: by wgbds1 with SMTP id ds1so175263wgb.30
	for <grub-devel@gnu.org>; Wed, 09 May 2012 06:09:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=o8DiJuDraOnZiVUf5XXfSVyQqNqsBBK1Hvxw05Oszts=;
	b=K7ly13nckC2MhPk7E5TVhyXyeM2sYcHWje3vpZ7v5B/cG04rfgViAcPJCvs6by+5j/
	fI9u+2g3uCOLYbfjl/kHZcBpXdT4FRKdPA2TZWrxpCLfWKlflWci0/YPeAIL9q2PZvO4
	uMaWvChGxEyAXNimu6Yr1K4zC5Z+27eSkATua7i2aMVSqYQO/FGHYEkhfWdRWtT6kPyU
	L9REBUxVfep93i9dEmI7AhscEGShGaAiOcS5n+v0INtmum2BpmiFGtJQLb60YQlNhdRG
	ebnrLB+BcxgadvIXuUgjLA6WmvfxrKubh62GCw/5W9gZqa/l7ADylz1dQma9g4ySg6l7
	FwFw==
Received: by 10.180.78.164 with SMTP id c4mr6911979wix.10.1336568970619;
	Wed, 09 May 2012 06:09:30 -0700 (PDT)
Received: from debian.x201.phnet (public-docking-hg-r-164.ethz.ch.
	[195.176.113.164])
	by mx.google.com with ESMTPS id r2sm9492834wif.7.2012.05.09.06.09.29
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 09 May 2012 06:09:29 -0700 (PDT)
Message-ID: <4FAA6C87.3090201@gmail.com>
Date: Wed, 09 May 2012 15:09:27 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.3) Gecko/20120329 Icedove/10.0.3
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Getting Started
References: <mailman.75.1336492816.24481.grub-devel@gnu.org>
	<002c01cd2dc0$909420d0$6500a8c0@Compaq1>
In-Reply-To: <002c01cd2dc0$909420d0$6500a8c0@Compaq1>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig1089BE6A299A34569366FF53"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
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
X-List-Received-Date: Wed, 09 May 2012 13:09:42 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig1089BE6A299A34569366FF53
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable


> "Coercing" would have been a better choice of words, but I see you poin=
t.  I
> am still free to install GRUB2 to the partition boot sector of any dist=
ro
> which demands it, and chainload GRUB2 from GRUB Legacy or any other boo=
t
> loader I choose.
Make sure that you understand the insecurity and unreliability of this
config (blocklist issue).
> Regards
> Stephen Burtchin
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig1089BE6A299A34569366FF53
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk+qbIgACgkQNak7dOguQgmGpgD+NPACduWIuBoQOJXhYJnexLs1
76VUc5TZtp8HCX+AxboBALgP4XdwPSABsQvOjVkFxlfTa67bu/n+qTKCShggy1oe
=PN1S
-----END PGP SIGNATURE-----

--------------enig1089BE6A299A34569366FF53--

