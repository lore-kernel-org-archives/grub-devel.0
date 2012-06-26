Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SjdZu-0005so-ML
	for mharc-grub-devel@gnu.org; Tue, 26 Jun 2012 17:45:42 -0400
Received: from eggs.gnu.org ([208.118.235.92]:43046)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SjdZr-0005sP-Uh
	for grub-devel@gnu.org; Tue, 26 Jun 2012 17:45:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SjdZq-0003xA-1w
	for grub-devel@gnu.org; Tue, 26 Jun 2012 17:45:39 -0400
Received: from mail-we0-f169.google.com ([74.125.82.169]:36253)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SjdZp-0003wL-PD
	for grub-devel@gnu.org; Tue, 26 Jun 2012 17:45:37 -0400
Received: by wefh52 with SMTP id h52so335941wef.0
	for <grub-devel@gnu.org>; Tue, 26 Jun 2012 14:45:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=kQOV1eXxhqEViDn3KA/5nKMnd1I9m49ntj7bYXBSXD4=;
	b=lc5HEPxB95EJu1f0e+K8wj6sXyDC/CpyHlrOf7CbBiblmvBEei9gFY6atjqUutKBLF
	AiuehK6IxdEfizZtxg/YuQwPiIsrnYhrmb8YQtSOJyGkIN6zgjhzPSZ1xZ0jh0K5cbSx
	jbKV3HJsIsBfQ+PEpc2+eSXdXMN0mkq+ZqcJUdGeJf2gPK0SJZkmnGHxFeOhsjI2xw0q
	TtzwyBtNdVcUAi6QxX/GblhyCAR81Ntifds5eKfEJZQ62D0eZi80ulk+4uq2+8sjK6Zz
	BBvfkvEl1QJCrcwfQiyiIaAJdb/vWvdjNDjNdv2wFgSfmqASZ1CrWKBAlvwtBfaMVz3f
	o2kA==
Received: by 10.216.208.80 with SMTP id p58mr8572530weo.139.1340747135589;
	Tue, 26 Jun 2012 14:45:35 -0700 (PDT)
Received: from debian.x201.phnet (140-33.203-62.cust.bluewin.ch.
	[62.203.33.140])
	by mx.google.com with ESMTPS id gb9sm6480933wib.8.2012.06.26.14.45.34
	(version=TLSv1/SSLv3 cipher=OTHER);
	Tue, 26 Jun 2012 14:45:35 -0700 (PDT)
Message-ID: <4FEA2D7C.9020903@gmail.com>
Date: Tue, 26 Jun 2012 23:45:32 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.5) Gecko/20120624 Icedove/10.0.5
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [PATCH] Fix print messages
References: <EA1CD4FA-6DC5-4D6D-B27C-DFC2AF5E1791@zetam.org>
In-Reply-To: <EA1CD4FA-6DC5-4D6D-B27C-DFC2AF5E1791@zetam.org>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig1974FB96069DEE047D261EAC"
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
X-List-Received-Date: Tue, 26 Jun 2012 21:45:41 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig1974FB96069DEE047D261EAC
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 26.06.2012 20:04, Yves Blusseau wrote:

> -	  echo -n " "
> +      printf "%s" " "

No need for extra indirection here
printf " " should be fine.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enig1974FB96069DEE047D261EAC
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk/qLX0ACgkQNak7dOguQgnssQEAimF/vZtkBUwby4jUPjcQE8w4
vYLCFwawNPLla/8CENQA/iifT7rgqnu7h2xo2i8J69SX/pltRdYWbFdjkNuGgL9l
=22D7
-----END PGP SIGNATURE-----

--------------enig1974FB96069DEE047D261EAC--

