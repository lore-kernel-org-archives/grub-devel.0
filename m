Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VOQXQ-00062c-LH
	for mharc-grub-devel@gnu.org; Tue, 24 Sep 2013 07:12:16 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45318)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VOQXJ-00061Y-Pv
	for grub-devel@gnu.org; Tue, 24 Sep 2013 07:12:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VOQXD-00022R-LB
	for grub-devel@gnu.org; Tue, 24 Sep 2013 07:12:09 -0400
Received: from mail-ee0-x234.google.com ([2a00:1450:4013:c00::234]:48203)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VOQXD-000223-DF
	for grub-devel@gnu.org; Tue, 24 Sep 2013 07:12:03 -0400
Received: by mail-ee0-f52.google.com with SMTP id c41so2345044eek.25
	for <grub-devel@gnu.org>; Tue, 24 Sep 2013 04:12:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=f+5VdjBOH2l5xTd6Oc4sirC7J2yQYLsMOYYDKQ6rPjY=;
	b=ZY3APR14lKm8WixLiREUvB69XVZKXZ5nWpADi7C4xBw56ap73d89+aH3njJ/R9Mft9
	UPOdUKGImVzrWcxLXJskim0ERu2wlwJQdq2qhOGgsm4/JLv4adBDG5aVeWZAKKMF5gdJ
	5GzuzJZdRn5Jd4Yo2Q+TUVoa2uOAin2/htIobIy0H3D+H5jViYY/YbzzqO6MDXdpuK9f
	+EF5ZtivVLe8eNdWcLBz/8jvLrU47kzycprhhOxbQz8qn48EbgNInrTwoxl2/RfjiX94
	dGonSuh+xzMS7kA57mMaR+CrA0oiLlc4ZCpwM7RErGkT0H5gocrRso/xVOk7ZVZ6HTyP
	I1ug==
X-Received: by 10.15.55.133 with SMTP id v5mr204823eew.96.1380021122619;
	Tue, 24 Sep 2013 04:12:02 -0700 (PDT)
Received: from [192.168.1.113] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id b45sm52094823eef.4.1969.12.31.16.00.00
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 24 Sep 2013 04:12:02 -0700 (PDT)
Message-ID: <52417381.3010609@gmail.com>
Date: Tue, 24 Sep 2013 13:12:01 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130821 Icedove/17.0.8
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub2 boot root-on-zfs errors
References: <CAPSTsksxvxjfjRNAKRzuEeb534OxyVE77XjEN1pVAh7Q1Ej4gg@mail.gmail.com>
	<52409669.4020804@gmail.com>
	<20130924075636.3f3d8696@opensuse.site>
	<20130924150158.78bb8798@opensuse.site>
In-Reply-To: <20130924150158.78bb8798@opensuse.site>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2GADCIPFVIICLELCAAJWL"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::234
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
X-List-Received-Date: Tue, 24 Sep 2013 11:12:15 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2GADCIPFVIICLELCAAJWL
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 24.09.2013 13:01, Andrey Borzenkov wrote:
> Like this?
>=20
> From: Andrey Borzenkov <arvidjaar@gmail.com>
> To: grub-devel@gnu.org
> Subject: [PATCH] document ZFS filename syntax.
Go ahead


------enig2GADCIPFVIICLELCAAJWL
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.14 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJBc4EACgkQNak7dOguQgmvSwEAiWF8wa4pPhEIDk42AJ07ZEz0
alLEcDLJNprPkI/ZS7UBALVJLpk5vx4WuTF0mo/Ba/symdlGES4M6BoGkz/B/h4c
=P4PW
-----END PGP SIGNATURE-----

------enig2GADCIPFVIICLELCAAJWL--

