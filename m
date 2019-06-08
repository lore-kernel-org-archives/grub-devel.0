Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hZkcX-0007Y3-6V
	for mharc-grub-devel@gnu.org; Sat, 08 Jun 2019 19:19:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56703)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <eric@metricspace.net>) id 1hZkcU-0007VW-Va
 for grub-devel@gnu.org; Sat, 08 Jun 2019 19:19:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <eric@metricspace.net>) id 1hZkcU-0005LS-5m
 for grub-devel@gnu.org; Sat, 08 Jun 2019 19:19:30 -0400
Received: from mail.metricspace.net ([2001:470:1f11:617::107]:55236)
 by eggs.gnu.org with esmtp (Exim 4.71)
 (envelope-from <eric@metricspace.net>) id 1hZkcU-0005LJ-14
 for grub-devel@gnu.org; Sat, 08 Jun 2019 19:19:30 -0400
Received: from [IPv6:2001:470:1f11:617:3210:b3ff:fe77:ca3f] (unknown
 [IPv6:2001:470:1f11:617:3210:b3ff:fe77:ca3f])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (Client did not present a certificate) (Authenticated sender: eric)
 by mail.metricspace.net (Postfix) with ESMTPSA id 97A151D76
 for <grub-devel@gnu.org>; Sat,  8 Jun 2019 23:19:29 +0000 (UTC)
Subject: Re: FreeBSD port work
To: grub-devel@gnu.org
References: <da0b5dcc-8365-6698-3024-eaec4e794e5f@metricspace.net>
 <20190603100504.arsbmwrwiofoy5mk@bivouac.eciton.net>
 <2393a5a6-5452-c82e-c0dd-5ba97e76d9c3@metricspace.net>
From: Eric McCorkle <eric@metricspace.net>
Openpgp: preference=signencrypt
Autocrypt: addr=eric@metricspace.net; prefer-encrypt=mutual; keydata=
 mDMEXMXabRYJKwYBBAHaRw8BAQdAJ2yzSUUR7u7H/bLAFOzhPII7vvJ45zQeB60TxyCoio20
 JEVyaWMgTWNDb3JrbGUgPGVyaWNAbWV0cmljc3BhY2UubmV0PoiWBBMWCAA+FiEEG/v8wt9b
 D9+AxsV/6Y4m2LfgVbIFAlzF2m0CGwMFCQHhM4AFCwkIBwIGFQoJCAsCBBYCAwECHgECF4AA
 CgkQ6Y4m2LfgVbJ9mwD/YpSeQ5F9gpvKFS5Bs5w1Bw7zTOfO7zJQrh9NzDbWtd0BAOSGr/i5
 zJer2pAjwambsyU0bhgHNy9IDQ7AGnidIyMHuDgEXMXabRIKKwYBBAGXVQEFAQEHQEBwYuBK
 iJPJEDtS6hbLgcDSUSbfUNA2rGp3TJ1G+7EqAwEIB4h+BBgWCAAmFiEEG/v8wt9bD9+AxsV/
 6Y4m2LfgVbIFAlzF2m0CGwwFCQHhM4AACgkQ6Y4m2LfgVbJ2kwEAlJj1z3zRJm3mmi6N81by
 nuwAxk3qcKa67WX2/F3C4soA/iwVuPMnx5RWaoX3i2eKXVNzNwzvTFfeGKxfQBOzMocM
Message-ID: <80e2d001-eee2-3a61-9090-c4fe87c2b01a@metricspace.net>
Date: Sat, 8 Jun 2019 19:19:26 -0400
User-Agent: Mozilla/5.0 (X11; FreeBSD amd64; rv:60.0) Gecko/20100101
 Thunderbird/60.7.0
MIME-Version: 1.0
In-Reply-To: <2393a5a6-5452-c82e-c0dd-5ba97e76d9c3@metricspace.net>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="AjL6CCjEAihxLdJmQP7naDbmK5BsyVnQA"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2001:470:1f11:617::107
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 08 Jun 2019 23:19:31 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--AjL6CCjEAihxLdJmQP7naDbmK5BsyVnQA
Content-Type: multipart/mixed; boundary="MWsVRooq0endRf1LqsLfaRUogmJ9PuH5i";
 protected-headers="v1"
From: Eric McCorkle <eric@metricspace.net>
To: grub-devel@gnu.org
Message-ID: <80e2d001-eee2-3a61-9090-c4fe87c2b01a@metricspace.net>
Subject: Re: FreeBSD port work
References: <da0b5dcc-8365-6698-3024-eaec4e794e5f@metricspace.net>
 <20190603100504.arsbmwrwiofoy5mk@bivouac.eciton.net>
 <2393a5a6-5452-c82e-c0dd-5ba97e76d9c3@metricspace.net>
In-Reply-To: <2393a5a6-5452-c82e-c0dd-5ba97e76d9c3@metricspace.net>

--MWsVRooq0endRf1LqsLfaRUogmJ9PuH5i
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable

On 6/8/19 8:53 AM, Eric McCorkle wrote:

> Basically, you have to treat R_X86_64_PLT32 linker symbols as R_X86_64_=
32.

I'm sorry, I meant R_X86_64_PC32.


--MWsVRooq0endRf1LqsLfaRUogmJ9PuH5i--

--AjL6CCjEAihxLdJmQP7naDbmK5BsyVnQA
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEARYIAB0WIQQb+/zC31sP34DGxX/pjibYt+BVsgUCXPxCfgAKCRDpjibYt+BV
stDkAP99z7hyBDYlDIH2PEJxGLR8b6ElzGczTfSeI6Vvip7AtwD+Mm4TYDiQQNgQ
H+9KWAUkbxI+ocgYNqhDQk5E0CLI0AU=
=25CD
-----END PGP SIGNATURE-----

--AjL6CCjEAihxLdJmQP7naDbmK5BsyVnQA--

