Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SRgAt-0001j1-EV
	for mharc-grub-devel@gnu.org; Tue, 08 May 2012 04:53:39 -0400
Received: from eggs.gnu.org ([208.118.235.92]:40600)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SRgAm-0001ig-Do
	for grub-devel@gnu.org; Tue, 08 May 2012 04:53:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SRgAj-0004Fr-Jd
	for grub-devel@gnu.org; Tue, 08 May 2012 04:53:31 -0400
Received: from mail-wg0-f49.google.com ([74.125.82.49]:37119)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SRgAj-0004E8-A7
	for grub-devel@gnu.org; Tue, 08 May 2012 04:53:29 -0400
Received: by wgbds1 with SMTP id ds1so4327943wgb.30
	for <grub-devel@gnu.org>; Tue, 08 May 2012 01:53:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=ukk4FzlFcLu/0tXmrNDHPQq8IPdDl9uozHzrWEhYejs=;
	b=TJwEZ8+YAh/TXQeRVmFcIxvs0vb1B3/iruvdaBxUqRybv9+HFcIL7l1rarIxybRbJL
	lSJSFSK7M2vqT03Wf5SMptXtDGZGdAUFWARsS9jZyeeR2DSL4sWzvkmkvWRJz72H7NLQ
	I5Gf/GBJkdRJvbDD7MeX09lVGQnz7G6g+itmyOuARKJqpiLdWSraUSS2HHA8aiCxEt+b
	8tJbfL1KFtfWVBXJQ5p+p6W5S5zixMDMd5XVihbDsmhuLzosLpy/FUT5qbqXj7VXZNTZ
	6FME53vVBdq+p4kgi3RbcNaXnTJzUoHwMGHnQMhjQXOolygJsW6b7kniIOD+AH5H4xC2
	Ow1Q==
Received: by 10.180.104.137 with SMTP id ge9mr14520672wib.20.1336467207107;
	Tue, 08 May 2012 01:53:27 -0700 (PDT)
Received: from debian.x201.phnet (91-233.197-178.cust.bluewin.ch.
	[178.197.233.91])
	by mx.google.com with ESMTPS id ca3sm27836796wib.6.2012.05.08.01.53.25
	(version=TLSv1/SSLv3 cipher=OTHER);
	Tue, 08 May 2012 01:53:25 -0700 (PDT)
Message-ID: <4FA8DEFD.8010009@gmail.com>
Date: Tue, 08 May 2012 10:53:17 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.3) Gecko/20120329 Icedove/10.0.3
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: fix build of grub with automake 1.12
References: <20120507190529.GA22264@nbuild0.sc.intel.com>
In-Reply-To: <20120507190529.GA22264@nbuild0.sc.intel.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig2A1C986D9F0C22A68691E961"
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
X-List-Received-Date: Tue, 08 May 2012 08:53:38 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig2A1C986D9F0C22A68691E961
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 07.05.2012 21:05, Nitin A Kamble wrote:
> Attached patch fixes build of grub with automake 1.12
Long since fixed in HEAD.
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig2A1C986D9F0C22A68691E961
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk+o3v8ACgkQNak7dOguQglQzgD+LmlCdgOd2pyKm51uOsdVsDAp
MFB9Wlr1NqVCTn7Ap1MBAK6hPPkBz85NCe7BlaUVjb78LpfqkePwgAie6nerEHoH
=VEZg
-----END PGP SIGNATURE-----

--------------enig2A1C986D9F0C22A68691E961--

