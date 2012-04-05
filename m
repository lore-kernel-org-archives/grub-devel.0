Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SFbjD-0006Y2-6u
	for mharc-grub-devel@gnu.org; Wed, 04 Apr 2012 21:43:11 -0400
Received: from eggs.gnu.org ([208.118.235.92]:57651)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SFbjA-0006XK-QM
	for grub-devel@gnu.org; Wed, 04 Apr 2012 21:43:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SFbj5-0000Ov-Ly
	for grub-devel@gnu.org; Wed, 04 Apr 2012 21:43:08 -0400
Received: from mail-wg0-f49.google.com ([74.125.82.49]:40021)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SFbj4-0000OV-Ej
	for grub-devel@gnu.org; Wed, 04 Apr 2012 21:43:03 -0400
Received: by wgbdr1 with SMTP id dr1so623913wgb.30
	for <grub-devel@gnu.org>; Wed, 04 Apr 2012 18:42:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=EzndtwPCYan+oQnLEkVlgKfE/AoxG3G5vxXf0ggr324=;
	b=uRPlhnZREN0qSoJhOha9/GSBstQY9kATbTkCazx1nDQGc8pzWcWk1JwHUfXbEICPty
	SUNFkvebcvVf47T/AiVO5EMpEZGb/9dljbOGbm1HWI8cBVgZV/xqdWqTPzSegtLPVJRy
	xYGTQMnnkd8fncYDG/f4/vnwkJ3fQeYi6nEC3om0J7HMxZe6zUZZYrsQCPfq4Ss1qXD6
	+WQEc3dGYCrCdB/paIFNAVUCdbtfAC6Hd4gqVXymmRrLdt6Gy8UvHMZukbHGlE9uIRyE
	KoSDO2Id+91RdKdnjl7Jhtub+CdpWORj1nqr6qCGxxGYAMdtCT6+4msx1cLkhfXmja4d
	HJvw==
Received: by 10.216.132.8 with SMTP id n8mr514344wei.36.1333590177245;
	Wed, 04 Apr 2012 18:42:57 -0700 (PDT)
Received: from debian.x201.phnet (103-232.197-178.cust.bluewin.ch.
	[178.197.232.103])
	by mx.google.com with ESMTPS id fz9sm9460046wib.3.2012.04.04.18.42.55
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 04 Apr 2012 18:42:56 -0700 (PDT)
Message-ID: <4F7CF89D.6000501@gmail.com>
Date: Thu, 05 Apr 2012 03:42:53 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.3) Gecko/20120329 Icedove/10.0.3
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [PATCH] Files left by the rpm package manager should be considered
	garbage
References: <4F7CEB4F.5040307@kiilerich.com>
In-Reply-To: <4F7CEB4F.5040307@kiilerich.com>
X-Enigmail-Version: 1.4
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig26EA2B39B9EDCC63CB5592CB"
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
X-List-Received-Date: Thu, 05 Apr 2012 01:43:10 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig26EA2B39B9EDCC63CB5592CB
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 05.04.2012 02:46, Mads Kiilerich wrote:
> Files left by the rpm package manager should be considered garbage too.=

>
> Especially *.rpmnew and *.rpmsave could cause unexpected behaviour in
> /etc/grub.d .
>
Could you restrict to those as it's not uncommon to have ".rpm" in
extra_version
>
> 2012-04-05  Mads Kiilerich <mads@kiilerich.com>
>
>         * grub-mkconfig_lib.in: ignore *.rpm*.
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig26EA2B39B9EDCC63CB5592CB
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk98+J0ACgkQNak7dOguQgn/twD+IrHHUyJYF5o8J3k82Hxd43o8
Y9aZe1Kw7BIV0MIWMJYBALYFXkYtQK7l2sWK33pjbtjFL+SJ8Pbi0wQnvkt+tIE+
=+JuX
-----END PGP SIGNATURE-----

--------------enig26EA2B39B9EDCC63CB5592CB--

