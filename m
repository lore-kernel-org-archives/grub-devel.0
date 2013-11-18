Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ViRPI-0005a6-CL
	for mharc-grub-devel@gnu.org; Mon, 18 Nov 2013 11:10:36 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34291)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ViRP8-0005Zo-5r
	for grub-devel@gnu.org; Mon, 18 Nov 2013 11:10:34 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ViROz-0007xX-PW
	for grub-devel@gnu.org; Mon, 18 Nov 2013 11:10:26 -0500
Received: from mail-ee0-x22c.google.com ([2a00:1450:4013:c00::22c]:56537)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ViROz-0007xQ-Ir
	for grub-devel@gnu.org; Mon, 18 Nov 2013 11:10:17 -0500
Received: by mail-ee0-f44.google.com with SMTP id d51so2657548eek.17
	for <grub-devel@gnu.org>; Mon, 18 Nov 2013 08:10:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=ePcIs8J/ddFrRp7pUihZSzQsm66yzzB48HcpD0tGkoo=;
	b=YHnYRVn/nouFPHX6hGnYy87qCW58Yv+3rx9hQUTStLvUa58f1n7Bp7Irjnygoex5fD
	Uq8KyO9lkxrnOWZH0WjivHsibYtU4KTGOR84mFfNaHdnatQkFEZGO135XMqYMv5n17ox
	pjJj9cvZcYfxA87WRWsCupYt4J9aWV4Xq/eT+Mf33CKtTLE8YvJ0Kxt0FktrPeNuZo5A
	Se3jcO8ySUMEEf2zZ8iFjo9IreONiFyvF5I2+JPX57VJLjMCO68+yePq2SNDdZcMVkbI
	+f+U6AfliOKxFE1kLkaJaDEnj+s8Ae5D3qj4IdMuhPFk83roD/wPjSE1C7VcHsQ51HFq
	BKDw==
X-Received: by 10.14.5.12 with SMTP id 12mr14013838eek.9.1384791016225;
	Mon, 18 Nov 2013 08:10:16 -0800 (PST)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id s3sm39273981eeo.3.2013.11.18.08.10.15
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 18 Nov 2013 08:10:15 -0800 (PST)
Message-ID: <528A3BE5.1010507@gmail.com>
Date: Mon, 18 Nov 2013 17:10:13 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Broken gfxterm_menu tests
References: <20131118152359.GA22921@riva.ucam.org>
In-Reply-To: <20131118152359.GA22921@riva.ucam.org>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2HQKGQQJCGELTRVVHIWVV"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::22c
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
X-List-Received-Date: Mon, 18 Nov 2013 16:10:34 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2HQKGQQJCGELTRVVHIWVV
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable


> Is this specific to my environment, or is it happening for everyone?  I=
n
> the latter case I guess the checksums ought to be updated.
>=20
Judging by your other commits you don't have locales installed. The
tests you point check for gettext among other things.


------enig2HQKGQQJCGELTRVVHIWVV
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKKO+UACgkQmBXlbbo5nOvNXAD+MOARVhiLA/B4ux8g0AWCWrOU
BxGHP3XOgBMYLIbVqiAA/2t5vYb2uK8y3WeHLFks9W6hy160H3g+DYGR2RMHwvQl
=TaHl
-----END PGP SIGNATURE-----

------enig2HQKGQQJCGELTRVVHIWVV--

