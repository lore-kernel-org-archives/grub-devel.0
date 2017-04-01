Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cuLxM-0000h2-Uf
	for mharc-grub-devel@gnu.org; Sat, 01 Apr 2017 12:32:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55018)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric@metricspace.net>) id 1cuLxK-0000gu-ST
	for grub-devel@gnu.org; Sat, 01 Apr 2017 12:32:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric@metricspace.net>) id 1cuLxK-00038f-5c
	for grub-devel@gnu.org; Sat, 01 Apr 2017 12:32:50 -0400
Received: from mail.metricspace.net ([2001:470:1f11:617::107]:15274)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric@metricspace.net>) id 1cuLxK-000389-0f
	for grub-devel@gnu.org; Sat, 01 Apr 2017 12:32:50 -0400
Received: from [IPv6:2001:470:1f11:617:3210:b3ff:fe77:becd] (unknown
	[IPv6:2001:470:1f11:617:3210:b3ff:fe77:becd])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(Client did not present a certificate) (Authenticated sender: eric)
	by mail.metricspace.net (Postfix) with ESMTPSA id 2553710DA
	for <grub-devel@gnu.org>; Sat,  1 Apr 2017 16:32:49 +0000 (UTC)
Subject: Re: Integrating a FreeBSD/GELI change
To: grub-devel@gnu.org
References: <5098c6fc-7ab5-6386-4ae2-a3fe2a343de4@metricspace.net>
	<8da05611-54db-25c9-31c0-ca91a96252b6@gmail.com>
From: Eric McCorkle <eric@metricspace.net>
Message-ID: <e642d10d-802d-0b7c-08e5-6eaf63c01028@metricspace.net>
Date: Sat, 1 Apr 2017 12:32:43 -0400
User-Agent: Mozilla/5.0 (X11; FreeBSD amd64; rv:45.0) Gecko/20100101
	Thunderbird/45.8.0
MIME-Version: 1.0
In-Reply-To: <8da05611-54db-25c9-31c0-ca91a96252b6@gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature";
	boundary="xldqgWuBCCcPQE4GhU7s69IEBPtvPr2Ib"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2001:470:1f11:617::107
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 01 Apr 2017 16:32:51 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--xldqgWuBCCcPQE4GhU7s69IEBPtvPr2Ib
Content-Type: multipart/mixed; boundary="JwwRxiFdr9k7UAkHAQaRpK2x22d5s3x1k";
 protected-headers="v1"
From: Eric McCorkle <eric@metricspace.net>
To: grub-devel@gnu.org
Message-ID: <e642d10d-802d-0b7c-08e5-6eaf63c01028@metricspace.net>
Subject: Re: Integrating a FreeBSD/GELI change
References: <5098c6fc-7ab5-6386-4ae2-a3fe2a343de4@metricspace.net>
 <8da05611-54db-25c9-31c0-ca91a96252b6@gmail.com>
In-Reply-To: <8da05611-54db-25c9-31c0-ca91a96252b6@gmail.com>

--JwwRxiFdr9k7UAkHAQaRpK2x22d5s3x1k
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 04/01/2017 09:57, Andrei Borzenkov wrote:

>=20
> There was proposed patch that stored secret in environment variable tha=
t
> was later used by loader (I think; I am not sure whether loader part wa=
s
> actually implemented). Search this list for subject
>=20
> Patch to support GELI passphrase passthrough=E2=80=8B
>=20
> from Kris Moore (October 2014)

That was the old method, which was replaced by the new key intake
metadata.  The old way is still supported for the time being, but may be
phased out eventually.


--JwwRxiFdr9k7UAkHAQaRpK2x22d5s3x1k--

--xldqgWuBCCcPQE4GhU7s69IEBPtvPr2Ib
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEARYIAB0WIQRELMWN3SgpoYkrmidWwohAqoAEjQUCWN/WLAAKCRBWwohAqoAE
jXahAQCPKwZ/Xm/de3T0VDzvWKGb7NHZ9se4qlb1lnWxrmIfkAD+ONf2d6qQsWhH
1cuPaJwFhKZoJz6+xf4jQ3ZvY2QHTQ8=
=4CJV
-----END PGP SIGNATURE-----

--xldqgWuBCCcPQE4GhU7s69IEBPtvPr2Ib--

