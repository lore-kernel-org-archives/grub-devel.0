Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VPD4p-0001MI-Vp
	for mharc-grub-devel@gnu.org; Thu, 26 Sep 2013 11:01:59 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33126)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VPD4g-0001L1-1n
	for grub-devel@gnu.org; Thu, 26 Sep 2013 11:01:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VPD4X-0005ou-MA
	for grub-devel@gnu.org; Thu, 26 Sep 2013 11:01:50 -0400
Received: from mail-ea0-x231.google.com ([2a00:1450:4013:c01::231]:62722)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VPD4X-0005nB-Dg
	for grub-devel@gnu.org; Thu, 26 Sep 2013 11:01:41 -0400
Received: by mail-ea0-f177.google.com with SMTP id f15so600194eak.8
	for <grub-devel@gnu.org>; Thu, 26 Sep 2013 08:01:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=FhljbRtpoS5BwzxcvMa7LcKFCfoZ3Bq6voDL7V/kOzE=;
	b=cM2lb6RdoRalJe3J0uVHMGaUKR/9i80g0DlhXCJ89u9oJ/jYxONOSrmVzpsJZxW3hK
	ScJjk9txaeq5LCUgkkX4Kcx5gH0vakEy86Hm/3wE4bsXqKW2MHQ/vXw2yu9lH2pA0EXl
	3m4vOrdKD1OrkCJI/fMo1dbheogMLx89/YKoTiQTMhOIJsbzQ+e4OjoDvyw/BOZ+hjTb
	lJav2AfjURy7WKC5QUPhI4vAcDDGx6WUMLfJ8AMmCxZPG65B8HJjm6zl16rDEvInQobB
	LL/W6XZw8hGwske/CH7UbCt/f/Hf+j8gZBo8BUDApW3V0Qzyu73HAlrcztCRvyS90aTd
	Ny9Q==
X-Received: by 10.14.45.70 with SMTP id o46mr1927888eeb.19.1380207700383;
	Thu, 26 Sep 2013 08:01:40 -0700 (PDT)
Received: from [192.168.1.113] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id k7sm4903114eeg.13.1969.12.31.16.00.00
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Thu, 26 Sep 2013 08:01:39 -0700 (PDT)
Message-ID: <52444C52.2050607@gmail.com>
Date: Thu, 26 Sep 2013 17:01:38 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130821 Icedove/17.0.8
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [RFC] grub-install C rewrite
References: <524431E6.60807@gmail.com> <20130926184944.4f180e58@opensuse.site>
In-Reply-To: <20130926184944.4f180e58@opensuse.site>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2EGIEPWVRLBKALGKTMSRS"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::231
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
X-List-Received-Date: Thu, 26 Sep 2013 15:01:58 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2EGIEPWVRLBKALGKTMSRS
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable


> If we agree on bash as common denominator, bash has arrays which
> make this straightforward. Unless we want to continue support for bash
> 1.x.
>=20
This would step up the requirements. BSDs commonly have no bash
installed. AROS probably has no bash available at all.
AROS uses GRUB as its bootloader but currently use their own code in C
to install.



------enig2EGIEPWVRLBKALGKTMSRS
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.14 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJETFMACgkQNak7dOguQgmPlgD+L19VvmPRcDJvTNzHF+xF5i0Y
hVOmemYbctiDMXdIiB8A/1uz3iTTUP/BiTXO//Ro16FDhBc1QpaMGSE7PpKWjDY2
=dnQC
-----END PGP SIGNATURE-----

------enig2EGIEPWVRLBKALGKTMSRS--

