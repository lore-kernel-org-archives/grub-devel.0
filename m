Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jL3D6-0005Mr-4L
	for mharc-grub-devel@gnu.org; Sun, 05 Apr 2020 07:13:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43095)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <eric@metricspace.net>) id 1jL3D3-0005MB-00
 for grub-devel@gnu.org; Sun, 05 Apr 2020 07:13:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <eric@metricspace.net>) id 1jL3D2-0003sA-2M
 for grub-devel@gnu.org; Sun, 05 Apr 2020 07:13:00 -0400
Received: from static-108-31-38-18.washdc.fios.verizon.net
 ([108.31.38.18]:36413 helo=mail.metricspace.net)
 by eggs.gnu.org with esmtp (Exim 4.71)
 (envelope-from <eric@metricspace.net>) id 1jL3D1-0003qA-UR
 for grub-devel@gnu.org; Sun, 05 Apr 2020 07:13:00 -0400
Received: from [IPv6:2001:470:1f11:617:3210:b3ff:fe77:ca3f] (unknown
 [IPv6:2001:470:1f11:617:3210:b3ff:fe77:ca3f])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (Client did not present a certificate)
 (Authenticated sender: eric)
 by mail.metricspace.net (Postfix) with ESMTPSA id 35B655376;
 Sun,  5 Apr 2020 11:12:59 +0000 (UTC)
Subject: Re: Patch to add newer i386 modinfo types
To: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
References: <aa7e0e75-6730-1644-1075-2eaf5f855970@metricspace.net>
 <4047acb6-6e51-be88-4eed-ecda4ab4aa25@metricspace.net>
 <2cafc4ba-f983-b90e-04fb-6da6656d0c23@molgen.mpg.de>
From: Eric McCorkle <eric@metricspace.net>
Autocrypt: addr=eric@metricspace.net; prefer-encrypt=mutual; keydata=
 mDMEXMXabRYJKwYBBAHaRw8BAQdAJ2yzSUUR7u7H/bLAFOzhPII7vvJ45zQeB60TxyCoio20
 JEVyaWMgTWNDb3JrbGUgPGVyaWNAbWV0cmljc3BhY2UubmV0PoiWBBMWCAA+FiEEG/v8wt9b
 D9+AxsV/6Y4m2LfgVbIFAlzF2m0CGwMFCQHhM4AFCwkIBwIGFQoJCAsCBBYCAwECHgECF4AA
 CgkQ6Y4m2LfgVbJ9mwD/YpSeQ5F9gpvKFS5Bs5w1Bw7zTOfO7zJQrh9NzDbWtd0BAOSGr/i5
 zJer2pAjwambsyU0bhgHNy9IDQ7AGnidIyMHuDgEXMXabRIKKwYBBAGXVQEFAQEHQEBwYuBK
 iJPJEDtS6hbLgcDSUSbfUNA2rGp3TJ1G+7EqAwEIB4h+BBgWCAAmFiEEG/v8wt9bD9+AxsV/
 6Y4m2LfgVbIFAlzF2m0CGwwFCQHhM4AACgkQ6Y4m2LfgVbJ2kwEAlJj1z3zRJm3mmi6N81by
 nuwAxk3qcKa67WX2/F3C4soA/iwVuPMnx5RWaoX3i2eKXVNzNwzvTFfeGKxfQBOzMocM
Message-ID: <41684227-da35-d694-ad3e-e73ae78e017a@metricspace.net>
Date: Sun, 5 Apr 2020 07:12:54 -0400
User-Agent: Mozilla/5.0 (X11; FreeBSD amd64; rv:68.0) Gecko/20100101
 Thunderbird/68.5.0
MIME-Version: 1.0
In-Reply-To: <2cafc4ba-f983-b90e-04fb-6da6656d0c23@molgen.mpg.de>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="Vfwc10oBUnL9fue4xBrkDr0KjKItpwj3d"
X-detected-operating-system: by eggs.gnu.org: FreeBSD 9.x [fuzzy]
X-Received-From: 108.31.38.18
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
X-List-Received-Date: Sun, 05 Apr 2020 11:13:02 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--Vfwc10oBUnL9fue4xBrkDr0KjKItpwj3d
Content-Type: multipart/mixed; boundary="SjeGuRekOYzg1Sabo1GQPVk7fj1jPOznR";
 protected-headers="v1"
From: Eric McCorkle <eric@metricspace.net>
To: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <41684227-da35-d694-ad3e-e73ae78e017a@metricspace.net>
Subject: Re: Patch to add newer i386 modinfo types
References: <aa7e0e75-6730-1644-1075-2eaf5f855970@metricspace.net>
 <4047acb6-6e51-be88-4eed-ecda4ab4aa25@metricspace.net>
 <2cafc4ba-f983-b90e-04fb-6da6656d0c23@molgen.mpg.de>
In-Reply-To: <2cafc4ba-f983-b90e-04fb-6da6656d0c23@molgen.mpg.de>

--SjeGuRekOYzg1Sabo1GQPVk7fj1jPOznR
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable

Will do.  I want to try and get the TODOs in the code taken care of
first, though.

Also, FYI, I just tested the FreeBSD port with clang, and it worked.

I'm boot-testing on a Librem 15 (amd64) with the original AMI BIOS (not
coreboot).  I'd have to look up the exact version.

On 4/5/20 4:42 AM, Paul Menzel wrote:
> Dear Eric,
>=20
>=20
> Am 05.04.20 um 03:54 schrieb Eric McCorkle:
>> Here's a first attempt at a patch that adds the code necessary to pass=

>> the EFI framebuffer info into the FreeBSD kernel.=C2=A0 I have tested =
this
>> successfully on real hardware.
>=20
> Nice. Great work. What hardware (also firmware version) did you test wi=
th?
>=20
> Could you please send the changes as git formatted patches. That way
> they can be easily applied, and there is a commit message. `git
> format-patch` and `git send-email` should do that for you.
>=20
>=20
> Kind regards,
>=20
> Paul


--SjeGuRekOYzg1Sabo1GQPVk7fj1jPOznR--

--Vfwc10oBUnL9fue4xBrkDr0KjKItpwj3d
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEARYIAB0WIQQb+/zC31sP34DGxX/pjibYt+BVsgUCXom9OgAKCRDpjibYt+BV
spMXAQDM5zcbKuCJsWjvvDzug2k8veq2og9IC9jXfeU38irszgEAi4rwlEePDLfl
i0FD/L0sS939z0KuAmjF81TQ+KvJKQo=
=nKky
-----END PGP SIGNATURE-----

--Vfwc10oBUnL9fue4xBrkDr0KjKItpwj3d--

