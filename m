Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fxybh-0004kN-Ju
	for mharc-grub-devel@gnu.org; Thu, 06 Sep 2018 14:02:17 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46211)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ionic@ionic.de>) id 1fxybb-0004Pk-TP
	for grub-devel@gnu.org; Thu, 06 Sep 2018 14:02:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ionic@ionic.de>) id 1fxybY-0000O1-K8
	for grub-devel@gnu.org; Thu, 06 Sep 2018 14:02:11 -0400
Received: from ionic.de ([87.98.244.45]:48343 helo=mail.ionic.de)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ionic@ionic.de>) id 1fxybY-0000GB-61
	for grub-devel@gnu.org; Thu, 06 Sep 2018 14:02:08 -0400
Received: from [10.30.40.8] (178.162.222.41.adsl.inet-telecom.org
	[178.162.222.41])
	by mail.ionic.de (Postfix) with ESMTPSA id 4BFF04F00611;
	Thu,  6 Sep 2018 18:02:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=ionic.de; s=default;
	t=1536256926; bh=BZCP9LHeMa2IuA7D9ytSFVrvRXIckP81e3PzJ4QMuLE=;
	h=To:References:From:Subject:Date:In-Reply-To:From;
	b=MdkBP1B39wLl52+VWMz20kDMoDr+cD84hIg3fACi84IVmXG8X1Ot0OGcEb3UrEvNO
	EyLlzQ6pn/Buy7miHQ1O6YYt4/3QzEDnNDgXSO1Rn5kyZwiScrh2CGUQYXLOb2M9y5
	3AzG8jBrZM0b4ZY02XB44hGAWOhrg/9iPpfqtJas=
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
	The development of GNU GRUB <grub-devel@gnu.org>
References: <20180723065250.8879-1-ionic@ionic.de>
	<CAEaD8JO7HtZWDdhe+0G-k1pPjY9e8eS4OgvJoyAKddPdeAgk0Q@mail.gmail.com>
From: Mihai Moldovan <ionic@ionic.de>
Openpgp: preference=signencrypt
Autocrypt: addr=ionic@ionic.de; prefer-encrypt=mutual; keydata=
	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
	aN4g9wnF
Subject: Re: [PATCH] osdep/linux: convert partition start to disk sector
	length.
Message-ID: <f2bdc746-138e-7e1e-e5b0-106d8f9b5c2f@ionic.de>
Date: Thu, 6 Sep 2018 20:02:02 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.5.2
MIME-Version: 1.0
In-Reply-To: <CAEaD8JO7HtZWDdhe+0G-k1pPjY9e8eS4OgvJoyAKddPdeAgk0Q@mail.gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="xpIDj2JmxxmBakClkiRWGVo8XTYGYBER9"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 87.98.244.45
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
X-List-Received-Date: Thu, 06 Sep 2018 18:02:16 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--xpIDj2JmxxmBakClkiRWGVo8XTYGYBER9
Content-Type: multipart/mixed; boundary="RS0LMtZmvP27LMMME2YrZm6b9rYuMY44Q";
 protected-headers="v1"
From: Mihai Moldovan <ionic@ionic.de>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <f2bdc746-138e-7e1e-e5b0-106d8f9b5c2f@ionic.de>
Subject: Re: [PATCH] osdep/linux: convert partition start to disk sector
 length.
References: <20180723065250.8879-1-ionic@ionic.de>
 <CAEaD8JO7HtZWDdhe+0G-k1pPjY9e8eS4OgvJoyAKddPdeAgk0Q@mail.gmail.com>
In-Reply-To: <CAEaD8JO7HtZWDdhe+0G-k1pPjY9e8eS4OgvJoyAKddPdeAgk0Q@mail.gmail.com>

--RS0LMtZmvP27LMMME2YrZm6b9rYuMY44Q
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable

* On 09/06/2018 07:36 PM, Vladimir 'phcoder' Serbinenko wrote:
> Grub partition get start returns in 512B blocks. Can I have more detail=
s like
> which partmap you use?

Yes, but this is a low-level function that expects sector sizes in HW sec=
tor
addressing mode.


Note that the whole sector conversion magic was already done by grub_disk=
_read()
and friends which then calls the fd_open() function.

Encountered the issue with a GPT-partitioned, 4096-bytes-sector-size disk=
=2E



Mihai


--RS0LMtZmvP27LMMME2YrZm6b9rYuMY44Q--

--xpIDj2JmxxmBakClkiRWGVo8XTYGYBER9
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Comment: Using GnuPG with Thunderbird - http://www.enigmail.net/

iQIzBAEBCgAdFiEEbhHQj3UzgcdE8cg8H9Yu2W4lOocFAluRa5oACgkQH9Yu2W4l
Ooc+5BAA2UYtq45mmZxHL1CsozaHMegIceUx0X9B+ttsX9XqoHdjtcE2rRWxteMW
wyIZ6dfWr4SKFSqdPMQjy4Rt8NSQduFX90IZ0Is3EN0ooALebRjDRbDjekOUngQb
o/4aEAKx5Pw6tx1IccvNnbV1OSiSFyaMi7YRcwEIuJXq+rigkg+AbtQjQ2efSnqb
XuckRsS2NATLeCICg8i75dZtv1fSmIbVwNiP8xETTnCkK4NMh2AFipoDlQFXROhb
WA6aSaB1+PRvVGfVD6TXHGbYA2H1wMXdGz8aliFVGmm0FzF9s53GD/LESKHa+jt4
TFjH4nlWHiCF3NAxX9/7PQnNmReMIK6ZnthGOvd0MwbM+RitrxQyWENnoVnOq8Sc
rFhhpPMqARIAHEYNDiTdcN4L/y7+FrHO3YP3Y45ufPBO91jzIwy7//ew7eQP0UwG
ElPf7B3mLgaBUmbjuFctnlGR/PO7H9a6VWJCOqvTneQjB2Kb4ezCcFNRqx/VgteI
Un/d/L6r5iqIjwpYONofOL+uoPCNcMWS/Fue44VrL10S3GyeHKVYV3rARSopky4p
Zk77MM6bL2I8LXIfGWFsob6UtnSdEcU/KdUKBRucoNeOHAw+pxIe38LAN6/34Yry
L1NF6W2p1w4z5fa4s8+t3Mor4RlIEDW1GQkH2Yuhyy67ewUf5dM=
=LJPu
-----END PGP SIGNATURE-----

--xpIDj2JmxxmBakClkiRWGVo8XTYGYBER9--

