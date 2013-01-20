Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Tx2yJ-00024F-W7
	for mharc-grub-devel@gnu.org; Sun, 20 Jan 2013 17:02:35 -0500
Received: from eggs.gnu.org ([208.118.235.92]:57374)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Tx2yE-0001yJ-8J
	for grub-devel@gnu.org; Sun, 20 Jan 2013 17:02:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Tx2yD-0003wW-3g
	for grub-devel@gnu.org; Sun, 20 Jan 2013 17:02:30 -0500
Received: from mail-ea0-f175.google.com ([209.85.215.175]:55507)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Tx2yC-0003wR-TY
	for grub-devel@gnu.org; Sun, 20 Jan 2013 17:02:29 -0500
Received: by mail-ea0-f175.google.com with SMTP id d1so2180041eab.34
	for <grub-devel@gnu.org>; Sun, 20 Jan 2013 14:02:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=ELiuLrUVGRG6VkxMHfSTUBYqiozFsu6AierltogWSWQ=;
	b=UZ/vgyxNw3W22gP9CrVHuhstDoiaaKKNHZ+6UPl/rtHPqiG+cywS+c957tu6kLhyWX
	UT5WcNFxpIX1ExTYHeoaGH1dhQnG3Y2z9gY3IaYlcw5wED7dZ56qQT/jK1gemClytmEp
	WoDQoquP15CACngEpdKgssUpn+y288Zt4zbyl9EVKL/WpKgziKFIHeVRhuaSh+eADexi
	Xcuc75Sw8FDA7bwbMkiYhpMvNUYKa/zJ2g7WSw/kviXAIZNlwXoo2Yf0OH19klUb/lhq
	/642l78iFH9EBoZz6rdWb+RXh1HFpu+JBgM/vqC6xwA7EEPQUpHRGQjf9EtF1frhHsDM
	ao9w==
X-Received: by 10.14.219.72 with SMTP id l48mr53123004eep.37.1358719348118;
	Sun, 20 Jan 2013 14:02:28 -0800 (PST)
Received: from debian.x201.phnet (90-165.78-83.cust.bluewin.ch. [83.78.165.90])
	by mx.google.com with ESMTPS id a2sm19421391eeo.1.2013.01.20.14.02.26
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 20 Jan 2013 14:02:27 -0800 (PST)
Message-ID: <50FC6971.2080600@gmail.com>
Date: Sun, 20 Jan 2013 23:02:25 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.11) Gecko/20121122 Icedove/10.0.11
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [PATCH] update ARM definitions in elf.h
References: <50853779.5020107@arm.com>
In-Reply-To: <50853779.5020107@arm.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigE3083553C5DF8E23FFEAEBAE"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.215.175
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
X-List-Received-Date: Sun, 20 Jan 2013 22:02:32 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigE3083553C5DF8E23FFEAEBAE
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 22.10.2012 14:09, Leif Lindholm wrote:

> Updated definitions imported from binutils-2.22 include/elf/arm.h.
>=20

Committed, thanks.

>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enigE3083553C5DF8E23FFEAEBAE
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlD8aXEACgkQNak7dOguQglLcgD/SU7RZpPtSYnJHKaqxoyr2phB
pArzadw9PONI7Ng4Xx0A/iwnP3nL+AB22x7KH71zDizU4IVIMZ6m1acDeHXs26eN
=AbXj
-----END PGP SIGNATURE-----

--------------enigE3083553C5DF8E23FFEAEBAE--

