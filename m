Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hZaqm-00009u-GV
	for mharc-grub-devel@gnu.org; Sat, 08 Jun 2019 08:53:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50491)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <eric@metricspace.net>) id 1hZaqj-000092-H5
 for grub-devel@gnu.org; Sat, 08 Jun 2019 08:53:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <eric@metricspace.net>) id 1hZaqi-0002Xk-FE
 for grub-devel@gnu.org; Sat, 08 Jun 2019 08:53:33 -0400
Received: from mail.metricspace.net ([2001:470:1f11:617::107]:31533)
 by eggs.gnu.org with esmtp (Exim 4.71)
 (envelope-from <eric@metricspace.net>) id 1hZaqi-0002Wp-7i
 for grub-devel@gnu.org; Sat, 08 Jun 2019 08:53:32 -0400
Received: from [IPv6:2001:470:1f11:617:3210:b3ff:fe77:ca3f] (unknown
 [IPv6:2001:470:1f11:617:3210:b3ff:fe77:ca3f])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (Client did not present a certificate) (Authenticated sender: eric)
 by mail.metricspace.net (Postfix) with ESMTPSA id 46AC51D1C
 for <grub-devel@gnu.org>; Sat,  8 Jun 2019 12:53:31 +0000 (UTC)
To: grub-devel@gnu.org
References: <da0b5dcc-8365-6698-3024-eaec4e794e5f@metricspace.net>
 <20190603100504.arsbmwrwiofoy5mk@bivouac.eciton.net>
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
Subject: Re: FreeBSD port work
Message-ID: <2393a5a6-5452-c82e-c0dd-5ba97e76d9c3@metricspace.net>
Date: Sat, 8 Jun 2019 08:53:28 -0400
User-Agent: Mozilla/5.0 (X11; FreeBSD amd64; rv:60.0) Gecko/20100101
 Thunderbird/60.7.0
MIME-Version: 1.0
In-Reply-To: <20190603100504.arsbmwrwiofoy5mk@bivouac.eciton.net>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="Cq6TICbC6ClTYQyc7X6ISMdENUTlf3C3h"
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
X-List-Received-Date: Sat, 08 Jun 2019 12:53:34 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--Cq6TICbC6ClTYQyc7X6ISMdENUTlf3C3h
Content-Type: multipart/mixed; boundary="Ew3c5G9ZDEu052F2JQSTxpsPGdK6hTlcq";
 protected-headers="v1"
From: Eric McCorkle <eric@metricspace.net>
To: grub-devel@gnu.org
Message-ID: <2393a5a6-5452-c82e-c0dd-5ba97e76d9c3@metricspace.net>
Subject: Re: FreeBSD port work
References: <da0b5dcc-8365-6698-3024-eaec4e794e5f@metricspace.net>
 <20190603100504.arsbmwrwiofoy5mk@bivouac.eciton.net>
In-Reply-To: <20190603100504.arsbmwrwiofoy5mk@bivouac.eciton.net>

--Ew3c5G9ZDEu052F2JQSTxpsPGdK6hTlcq
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable

On 6/3/19 6:05 AM, Leif Lindholm wrote:
> Hi Eric,
>=20
> Well, feels a bit silly to deal with the other main BSDs and not
> FreeBSD... (especially as it looks like it was supported at some point
> in the past).

A bit of info here: the way the FreeBSD ports system works, we have a
bunch of patch files which get applied to a standard distribution to fix
up any issues.  The port system unpacks the distribution archive,
applies the patches, and builds.  We actually have scripts to create
these patches as part of a porting effort.  That's what these files are.

I also had to do a bit more work to get GRUB to a point where
grub-install works.  Basically, you have to treat R_X86_64_PLT32 linker
symbols as R_X86_64_32.  The reason for this is that binutils is
creating a single R_X86_64_PLT32 symbol for the main, which gets
referenced from _start.  I'll repost that, plus any other work I end up
doing once I get it booting.

Unfortunately, I'm getting a boot hang when it boots the FreeBSD kernel.
 This might be a regression of some kind, so I'm going back to the
FreeBSD port to see if the same behavior happens.  If that fails, I'll
try log messages to figure out what's going on.

> Most of the below is out of my area of knowledge, but the patch seems
> to have some whitespace-only changes (pointed out individually below)
> that should probably be filtered out separately, or dropped.

That's an artifact of my emacs setup, I think.  It auto-deletes trailing
whitespace.  I can undo it.

>> +#include <stdint.h>
>> +
>> +typedef unsigned int uint_t;
>> +typedef uint64_t hrtime_t;
>> +typedef unsigned char uchar_t;
>> +typedef int boolean_t;
>=20
> I see these four lines repeated a couple of times below as well, but I
> don't see any code in the tree making use of them. What are they
> needed for? Is there some common header (i.e. grub/cpu/freebsd.h)
> where they could go?
>=20

I think this is an artifact of OS differences, so it would make sense
for it to go there.

I will apply these to the git repo and send them as a git-generated
patch once I get a boot working on 2.02.  Not sure how long that'll be;
I don't have a great deal of time to work on this at present.


--Ew3c5G9ZDEu052F2JQSTxpsPGdK6hTlcq--

--Cq6TICbC6ClTYQyc7X6ISMdENUTlf3C3h
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEARYIAB0WIQQb+/zC31sP34DGxX/pjibYt+BVsgUCXPuvywAKCRDpjibYt+BV
srrIAP9ZvT6pSFfzVOUiuSiBN7OnhgklsD5U+zuwgH/rytx4pAD/Tg8NRJ12CZK0
j2Nqmuxh2UkjR58KkeZe7VBjzQ1Mlw4=
=q1kx
-----END PGP SIGNATURE-----

--Cq6TICbC6ClTYQyc7X6ISMdENUTlf3C3h--

