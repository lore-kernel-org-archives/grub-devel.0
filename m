Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jF7y2-0007ha-Er
	for mharc-grub-devel@gnu.org; Thu, 19 Mar 2020 23:05:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:47343)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <eschwartz@archlinux.org>) id 1jF7xz-0007hO-MY
 for grub-devel@gnu.org; Thu, 19 Mar 2020 23:05:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <eschwartz@archlinux.org>) id 1jF7xy-00046o-2r
 for grub-devel@gnu.org; Thu, 19 Mar 2020 23:04:59 -0400
Received: from orion.archlinux.org ([2a01:4f8:160:6087::1]:39614)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <eschwartz@archlinux.org>)
 id 1jF7xx-00042L-Jq
 for grub-devel@gnu.org; Thu, 19 Mar 2020 23:04:58 -0400
Received: from orion.archlinux.org (localhost [127.0.0.1])
 by orion.archlinux.org (Postfix) with ESMTP id F03631A3E01E58
 for <grub-devel@gnu.org>; Fri, 20 Mar 2020 03:04:42 +0000 (UTC)
Received: from [IPv6:2600:1700:57f0:ca20:763a:c795:fcf6:91ea] (unknown
 [IPv6:2600:1700:57f0:ca20:763a:c795:fcf6:91ea])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: eschwartz)
 by orion.archlinux.org (Postfix) with ESMTPSA id 9E36F1A3E01E57
 for <grub-devel@gnu.org>; Fri, 20 Mar 2020 03:04:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=archlinux.org;
 s=orion; t=1584673482;
 bh=iioj+lgXbo9RGz6UsfSZm1VYmCBgAL2RYboJ9uD9Bh0=;
 h=Subject:To:References:From:Date:In-Reply-To;
 b=vAoOg0yuDswE+Nrook09y6NdQhrVfu6EA1yO8H4yZAo8JRSMYKcUDFVzi21adpb0b
 vS3LiZeqTTL7yduhcmussKj+dpJmYndm/hQtESYClRfsC5/6VCgazANZ+vGjc6VtpP
 z3KvVriIdpOZhY9NSoPYevsXLL63dI/BbI+7vueVfksw6uSQcDts3hML+/pPMWjMiA
 JX1yZZgqVpFkhwFIggr0Ro5PG/QRGbz1wNRFIIi3xShzVsXu1YcRMBOoIrQolYahzV
 4GhOWhMwVxS2NYxVBeIlP6xupDRYKA7Lt6CErRkbn8FCkFiG1iMleV/+9FUEFBfjLR
 +kUnt7kIq7XQj7xoTiGHonmBQTeAhimUV0U8cz0nZm8VvmWGrSYN8Z79an5yN4fC6R
 h0qhjkMarXzLluxf6YzV7AtNY86uFGj+e4QqS3bVbBASylyZwvA7AnnZQ93l/IDh2H
 bOzGdl7BbsjQ5Na6QCEP5q21dcQtTw7rKwjZp0qfjTKM+NNXKHNWThy4TNR6GFMQ3t
 FJNWkDl15zOgcV0SMwpN53KZIbPdAjWinKV5jJrhjvzrRSUaoamP087/Cyjq/Ma8hm
 HiDxGIJH9NFgKY9lIspWw/Lupu64iWbD/49s2k7WFfFOrNP0qj6GnSl6xexPr9SUcM
 lWeU2ESyYoiK4B83YN1uMWz4=
Subject: Re: are posix-shell-compliant continuation lines valid/supported, or
 not, in /etc/default/grub ?
To: grub-devel@gnu.org
References: <e79db980-de26-ddba-0807-f0f9d5b0864a@gmail.com>
 <CANBHLUjgZ90OauaNs+uZS8Ck2kC20SSqjiZR1=xU=tLxZOAMZQ@mail.gmail.com>
 <045c36fa-2574-e2af-00c4-5b77ef59363f@gmail.com>
 <CANBHLUit5LmbiCq9ymX9BS-9ZvcgcPTuFV2br9pqEeBzGVqAFw@mail.gmail.com>
From: Eli Schwartz <eschwartz@archlinux.org>
X-Clacks-Overhead: GNU Terry Pratchett
Message-ID: <39432393-ddb4-cd59-947d-bb4f37abd6ab@archlinux.org>
Date: Thu, 19 Mar 2020 23:04:39 -0400
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.5.0
MIME-Version: 1.0
In-Reply-To: <CANBHLUit5LmbiCq9ymX9BS-9ZvcgcPTuFV2br9pqEeBzGVqAFw@mail.gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature";
 boundary="LUpz5xXRkzzgFc0sXK6jpgvCvitOAFpuO"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a01:4f8:160:6087::1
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
X-List-Received-Date: Fri, 20 Mar 2020 03:05:01 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--LUpz5xXRkzzgFc0sXK6jpgvCvitOAFpuO
Content-Type: multipart/mixed; boundary="wIPvZymxT9IAuJwR7uNyLV8fo3USDjtmb"

--wIPvZymxT9IAuJwR7uNyLV8fo3USDjtmb
Content-Type: text/plain; charset=utf-8
Content-Language: en-US-large
Content-Transfer-Encoding: quoted-printable

On 3/19/20 10:02 PM, Dimitri John Ledkov wrote:
> I am sorry which email are the "quoted" phrases from?
>=20
> Because that's nothing that I have said. I hope you do understand that =
it
> is intended for all of the Ubuntu installer & upgrade integrations to k=
eep
> valid configs compatible. And in general, distros do not intentially br=
eak
> their users for no reason. I simply stated what are the most typical an=
d
> the most tested customisation and integration point for grub configs on=

> Ubuntu, without making any statements about supportability of the confi=
gs
> that you have observed getting malformed.

It is the position of the Ubuntu developer who responded to the OP's
launchpad.net bug which motivated this cross-post to the grub-devel list.=


Direct link to the quoted phrases:
https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/1868138/comments/4

--=20
Eli Schwartz
Arch Linux Bug Wrangler and Trusted User


--wIPvZymxT9IAuJwR7uNyLV8fo3USDjtmb--

--LUpz5xXRkzzgFc0sXK6jpgvCvitOAFpuO
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEvSewel70XCra9w4EhIGKaBmvSpsFAl50MscACgkQhIGKaBmv
SpsBtQ/+Mb3QGckSg4lcaug5Ajtyalzoi7tj1JNcZKu/yBRishDG6dkFIVO5hM0j
+I8JauW1XZpvgJMpxTX1xo+VcJ/FUTmZO5Igz/XEZrE65nuyySyd9oevcFmg3Nqg
QeQFEKV+T/qWMURmwAz60OOr/dYKluyNRS1Xjl3ICGi4WAt2BK2PiETP7iKwRxtr
NgDGjM5Ww/YJQp9o83w1cM9aJsjZC1kLAn0OtkiZuNdeQ/O5p8geXDWlFN8LyPMM
son1nHHLbVAo5NS2b7oV3G1r9ZBadGrhp7f8LcZVgmu7EJwqjyQsK9jjJPMstmCD
ZOJtIG8ueRGjWbIymQxVhSxSdpN5Pu5Hpz3tNtqWNpuQEFa/670jDrOucTNN39IM
bPcLTNNMjPQJrt7odfl9+I71ABTn/LJXicFP1I1u2rvpDggoZ8syXVuFwpjhVFlW
wtvIhZ2c6ndhU2Ku+91SGIc0kaBAGz7X/w9cKKfhpxsQfgooTrPkkfakuxGfF4cI
HX8k11eK4f2SF/Zg4rtMC09mpx+XdY3J8K3NGzG87ZbyyizhFYIA4wszWR8dA7U8
txEZttgMQGoRwizYCZ7eHWDi8LbctS2hVcMTcw3SyR1MA5sGok6d5j3eSfH85Xju
eABqe/NckvV7W2nDcPONS5MhC7w+80VfOMkqg94TR6ZYcbARv7eJAjMEAQEKAB0W
IQRgQRMEwJ02YoNA7v/OsWfvtXIr1gUCXnQyxwAKCRDOsWfvtXIr1iJ0D/97VKkc
7lbjQbN3Su/1Z+hj4K7B2/5CCDXlnjqHc6Ck5dJHF+yAJi2NoQBc5rGQIujubpqT
M7CZDlC6XNZ5B0ZmEiEz1p+5AqrucfpCxgFBQbkRrPyh3uxz7p/qYIWcp9YWDsUA
doxVjUOcpu8iIXnEr+rKceR31dumuQdLZXcwQ+q2Q1V3G16D07zYZSRkEUhPBVy9
rVJJWD+D2hduM18Ov6hber2k1bpMqj+En4OMu6mukj/AsnDHld0azNRF46sCeUDz
K/XKdKvZQg0n/XJf1987js1nt3sdxxtq0vv3oQA088mrtpbgPezKUfFu0IIZLxDG
UjeWjFGYB0E30Y2H51+OINILEJGNdl3rgoLlN4Bp6k/v8L7C19UrB2cij32k+KZ/
1iJ6ikWtlOEi+HF52e3E9fxIkFS3LUcxBlKoAGIjtcSCxjT4+zf23KIsY6OMQ1qD
83zFBRSVuN0emow+H6M7w1vV6r9g5Q/xrFb9wzZxSJQWu2PqiZGXB6Dk1lnIF2Tu
A8ncMW9xMMD7Rd8nRtEUyRj004RPuKhYoxt9TG6eTisAOaOiloP2+tK6wD4I/Tq8
M9EAybN3VaKR0mkRLqUTVsXX/rkTkiwH0IUcC8lmNmkHqkQBg6Pm+YPh1SU31hTu
/QwJRrA6TU/ikX0d6DdAP3DbR2j21FyceqrQ8A==
=wR/s
-----END PGP SIGNATURE-----

--LUpz5xXRkzzgFc0sXK6jpgvCvitOAFpuO--

