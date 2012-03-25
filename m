Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SBnnZ-00015s-Kv
	for mharc-grub-devel@gnu.org; Sun, 25 Mar 2012 09:47:57 -0400
Received: from eggs.gnu.org ([208.118.235.92]:43647)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SBnnX-00015E-5P
	for grub-devel@gnu.org; Sun, 25 Mar 2012 09:47:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SBnnV-0007QO-Je
	for grub-devel@gnu.org; Sun, 25 Mar 2012 09:47:54 -0400
Received: from mail-we0-f169.google.com ([74.125.82.169]:41467)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SBnnV-0007Q9-Af
	for grub-devel@gnu.org; Sun, 25 Mar 2012 09:47:53 -0400
Received: by werj55 with SMTP id j55so4677069wer.0
	for <grub-devel@gnu.org>; Sun, 25 Mar 2012 06:47:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=c86+Zi3iu0t0Fz9+0gBWtiq6GOFJZsyrIlenQnOvNGw=;
	b=HNZbn/r1yRr9bgJObhVIIvGy6YfpWVDCeOXBRzwKk5+hft9GiyM4xATNO9eP2WD0Ik
	tIgU7/McTBa9CNn+/8v/3v7aMe0r0EOkgxKZ+f/OvdMYgyNBj+1UQFEUPjftZOw2EC2X
	31ckPVGBugNxjISt7ltSy5SDv+nQlOaAeSRYqejHcTUWXwA/ijN3ZhYC8nXTZAuW5pe1
	Jo84OSDAizJ2mzK/I/+8BqAF9/u0VA5fO8RCSAV763zwZkE4WR9vrEXZHj78+hu4Bll9
	z1kNde0omRgAHv+hRAw4i1bx56XKCs9rMYSvBCi+iLRu7tNXxRgmARgkBXboARLRi2Yc
	ZQKA==
Received: by 10.216.136.100 with SMTP id v78mr10633196wei.88.1332683270063;
	Sun, 25 Mar 2012 06:47:50 -0700 (PDT)
Received: from debian.x201.phnet (138-39.203-62.cust.bluewin.ch.
	[62.203.39.138])
	by mx.google.com with ESMTPS id j3sm52810663wiw.1.2012.03.25.06.47.48
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sun, 25 Mar 2012 06:47:49 -0700 (PDT)
Message-ID: <4F6F21F7.90409@gmail.com>
Date: Sun, 25 Mar 2012 15:47:35 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:8.0) Gecko/20120216 Icedove/8.0
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [PATCH] Big endian fixes for btrfs
References: <20120326003636.38c4fdd5@kryten>
In-Reply-To: <20120326003636.38c4fdd5@kryten>
X-Enigmail-Version: 1.3.4
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigA56EB6AC13DAA72E0879096B"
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
X-List-Received-Date: Sun, 25 Mar 2012 13:47:56 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigA56EB6AC13DAA72E0879096B
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

object_id is left unconverted on purpose and is converted only on
comparisons.


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigA56EB6AC13DAA72E0879096B
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk9vIgMACgkQNak7dOguQglfrQD9H4nWxtrwtpw5pN4SGzuyM4t5
3igJVXcMYDCNGCFpm20A/2vZXilAHVpToPw2Oob2BY/VhSS2MmY43FG/8yRcPng9
=Ynz/
-----END PGP SIGNATURE-----

--------------enigA56EB6AC13DAA72E0879096B--

