Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SPCsI-0006Oz-QE
	for mharc-grub-devel@gnu.org; Tue, 01 May 2012 09:12:14 -0400
Received: from eggs.gnu.org ([208.118.235.92]:58595)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SPCsG-0006ON-DK
	for grub-devel@gnu.org; Tue, 01 May 2012 09:12:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SPCsE-0000dv-Je
	for grub-devel@gnu.org; Tue, 01 May 2012 09:12:11 -0400
Received: from mail-wi0-f171.google.com ([209.85.212.171]:41130)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SPCsE-0000dT-9f
	for grub-devel@gnu.org; Tue, 01 May 2012 09:12:10 -0400
Received: by wibhj13 with SMTP id hj13so2743660wib.12
	for <grub-devel@gnu.org>; Tue, 01 May 2012 06:12:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=cA/hu04p36+Op9IiP50YhwKT8BPhtp0zCENRsQDSSDQ=;
	b=jPaJ1WRB6WGFqy9lV99Pfl0W7VwXNmmylEsnNdJqxtMEKmG6ruLc1PpQtm2NKA0e/o
	Mvxoj+Ljh5vJeUtZMSPtoU6Bag9YEtzyszYULlCfYqmnlp8zbhe+iuDn+4slvv47LofQ
	9B4l+0ou799AO1x+GmiwlZqXyjxCQ04U7ItEqoS8sLIVTaCHAekD+Ih8IMO5DRhpYHjj
	jSLBdBFMwqopijVXPL9fuRcNUJXEGa7h1Qx8QZ8M/uSy3WAaPxnTcTqePdgXk7VM/MYt
	fTYcfmtrymmymMWZvAlL76BXIOKgw3TQnMp3h586u4DomNxmAONhxXcHYB825KSQYt6L
	PQmw==
Received: by 10.180.88.169 with SMTP id bh9mr5245280wib.5.1335877928147;
	Tue, 01 May 2012 06:12:08 -0700 (PDT)
Received: from debian.x201.phnet (dhcp-wlan-eduroam-192-41-134-151.uzh.ch.
	[192.41.134.151])
	by mx.google.com with ESMTPS id fn2sm57564496wib.0.2012.05.01.06.12.05
	(version=TLSv1/SSLv3 cipher=OTHER);
	Tue, 01 May 2012 06:12:06 -0700 (PDT)
Message-ID: <4F9FE124.6010909@gmail.com>
Date: Tue, 01 May 2012 15:12:04 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.3) Gecko/20120329 Icedove/10.0.3
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [PATCH,HURD] Fix grub-probe with userland partition support
References: <20120424171358.GT4433@type.famille.thibault.fr>
	<4F9709A9.6090707@gmail.com>
	<20120424222110.GD29782@type.famille.thibault.fr>
	<4F9729BE.1060105@gmail.com>
	<20120424235202.GX29782@type.famille.thibault.fr>
	<4F973E02.9020700@gmail.com>
	<20120425002736.GB29782@type.famille.thibault.fr>
	<4F97B7AB.90400@gmail.com>
	<20120425093721.GX29782@type.famille.thibault.fr>
	<4F9AE957.1050209@gmail.com>
	<20120430185846.GA11980@type.famille.thibault.fr>
In-Reply-To: <20120430185846.GA11980@type.famille.thibault.fr>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig2E6FE927A13ED1FD544F3025"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.212.171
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
X-List-Received-Date: Tue, 01 May 2012 13:12:13 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig2E6FE927A13ED1FD544F3025
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 30.04.2012 20:58, Samuel Thibault wrote:
> Here is an updated patch.
Looks good go ahead.
> Samuel
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig2E6FE927A13ED1FD544F3025
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk+f4SQACgkQNak7dOguQgkwqAEAs6YCiYKGURrPjzDv0at8MpKz
7KPXDnO/lmnnXdYwDNAA/R3lj+txXCitVnJymjmRaegVuEO7LC5Rnf6LjsnKOkio
=SC4W
-----END PGP SIGNATURE-----

--------------enig2E6FE927A13ED1FD544F3025--

