Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iN4kk-0004D7-Hm
	for mharc-grub-devel@gnu.org; Tue, 22 Oct 2019 20:43:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39058)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <eschwartz@archlinux.org>) id 1iN4kh-0004Cs-UF
 for grub-devel@gnu.org; Tue, 22 Oct 2019 20:43:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <eschwartz@archlinux.org>) id 1iN4kg-0000vk-FD
 for grub-devel@gnu.org; Tue, 22 Oct 2019 20:43:51 -0400
Received: from orion.archlinux.org ([2a01:4f8:160:6087::1]:53274)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <eschwartz@archlinux.org>)
 id 1iN4kf-0000rg-Sa
 for grub-devel@gnu.org; Tue, 22 Oct 2019 20:43:50 -0400
Received: from orion.archlinux.org (localhost [127.0.0.1])
 by orion.archlinux.org (Postfix) with ESMTP id E4EA2160962D2B
 for <grub-devel@gnu.org>; Wed, 23 Oct 2019 00:43:33 +0000 (UTC)
Received: from [IPv6:2600:1700:57f0:ca20:763a:c795:fcf6:91ea] (unknown
 [IPv6:2600:1700:57f0:ca20:763a:c795:fcf6:91ea])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: eschwartz)
 by orion.archlinux.org (Postfix) with ESMTPSA id 8E31C160962D2A
 for <grub-devel@gnu.org>; Wed, 23 Oct 2019 00:43:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=archlinux.org;
 s=orion; t=1571791413;
 bh=HHvHeJkWP1YLuagQmcLLEDHsVcCsqHhq+/zpZzxdK8o=;
 h=Subject:To:References:From:Date:In-Reply-To;
 b=NYvXg8OHMaupBaXrZ64QvKQU008BFdhKiO9PSVP8Win/abmet66aQA80ec+GsXuvH
 GQ+S9QVNbrkeqf8E2Np58f+3nT+PLsMOTMEB3s/LaU7pUktfq6NmsBkCcDoVW6KXEP
 K61QgZwpbS5tUELF8cBanojUtZR0YzZ0GJ55UdfBEGsll/RuEL6V5X/tfDC9M6grmD
 +S648mIF/FZcD3Ffr5vPh6it/wXlflc5RbsxMlreO6BSIbd/iHVG2PBn3gTvLf1rvm
 QNnQjbHe04t49CqZ0+B5msWTBlxjmAKSKV0GGti+1b1c/jIEbopeLYlS6QEfittfDy
 ajapJYoAiXRGcISDWwtBiPyWuSmGpTxMB/g/zUnlfzqgRDiSMDksjsg4082G4Tjj8V
 Q05s3i3caE3Q9JWrSrYN+0JeOdb1jyktb2kiODPM/t5g8fd5rzYEMVsYu80KSGM5N9
 4zZKP2YlUt4/W6GGYwkiK46Mki2ri7S/cF8eT47sH8oOnMWDvctskHvdFXrD5K8HqA
 0u6y2LvTiVgKv6u7H4tM7dqjAjqf5TmUyCBndLW+po5C+BUMm/0x7hw7mgO4Y3Thr+
 gmLYkZ94jhRFhXA9eN/EfQGT5lb5BqcH9yC1xHWdmL0r6B4/sLo2gD4IcxKh6FA+MR
 DfCIgCdVzh4OoxlCTfEbB+uQ=
Subject: Re: [PATCH] grub-mkconfig: use portable 'command -v' to detect
 installed programs
To: grub-devel@gnu.org
References: <20191017030306.369509-1-eschwartz@archlinux.org>
 <20191021150915.f4zqxv6uqrjfj3hs@tomti.i.net-space.pl>
From: Eli Schwartz <eschwartz@archlinux.org>
X-Clacks-Overhead: GNU Terry Pratchett
Message-ID: <f438aeb4-147a-7d47-b064-9299f8f69985@archlinux.org>
Date: Tue, 22 Oct 2019 20:43:29 -0400
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.1.1
MIME-Version: 1.0
In-Reply-To: <20191021150915.f4zqxv6uqrjfj3hs@tomti.i.net-space.pl>
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature";
 boundary="HcJ0o2bg7a2U7Gg0yVXedNtnFUhSErOPN"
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
X-List-Received-Date: Wed, 23 Oct 2019 00:43:53 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--HcJ0o2bg7a2U7Gg0yVXedNtnFUhSErOPN
Content-Type: multipart/mixed; boundary="lQVOd1x3yPJsvQjyGaEc63u9gctrbgK3b"

--lQVOd1x3yPJsvQjyGaEc63u9gctrbgK3b
Content-Type: text/plain; charset=utf-8
Content-Language: en-US-large
Content-Transfer-Encoding: quoted-printable

On 10/21/19 11:09 AM, Daniel Kiper wrote:
> On Wed, Oct 16, 2019 at 11:03:06PM -0400, Eli Schwartz wrote:
>> The 'which' utility is not guaranteed to be installed either, and if i=
t
>> is, its behavior is not portable either.
>>
>> Conversely, the 'command -v' shell builtin is required to exist in all=

>> POSIX 2008 compliant shells, and is thus guaranteed to work everywhere=
=2E
>>
>> Examples of open-source shells likely to be installed as /bin/sh on
>> linux, which implement the 11-year-old standard:
>> bash, dash, busybox ash, ksh, mksh, zsh
>>
>> A side benefit of using the POSIX portable option is that it requires
>> neither an external disk executable, nor (because unlike 'which', the
>> exit code is reliable) a subshell fork. This therefore represents a mi=
ld
>> speedup.
>=20
> Missing SOB. I can add it in your behalf if this not a problem for you.=

> Otherwise Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
My apologies for the missing Signed-off-by, I did not realize that this
project expects to see them and I usually configure that per-repository.

You are more than welcome to add it on my behalf, and I hereby confirm
my Developer Certificate of Origin

--=20
Eli Schwartz
Arch Linux Bug Wrangler and Trusted User


--lQVOd1x3yPJsvQjyGaEc63u9gctrbgK3b--

--HcJ0o2bg7a2U7Gg0yVXedNtnFUhSErOPN
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEvSewel70XCra9w4EhIGKaBmvSpsFAl2vojEACgkQhIGKaBmv
SpsVQw/+IgwgsT93Ox6LOdvVNB39XmnLCqAN07yKJd1bD/6kCqroEG6v0cSbu5TR
lQWev+UJA+90MEuS3vQ/CIZa7kUJPLgCdpPA5yd4f1da0G2FEmhfsfJv1ZjLeuUm
xvTUAewN75j1EFrvPFqqzaOtjC1y6s2+HwsnT4mWQOEKuwy1fpsdxbLF7snlqThp
KuZNzjcoZ8I2qXyUjeFKQF1sZiVG6djOfmLqQUdgguttQqsMkhj8osv+2t2MljKA
cVN+VnLPekab7erduiWkEqhCHW9PYh30Q+UK9dZ2VzumIUgG9/J0eOAue3RtL8UC
GXg4XcgyN3yajzeFBuImqmxUKspLQA1JkYoaGN5izucXykAv5AXzvEqHTLpF/a0J
oXasb0e7+fulASOiKLoLvQNmlQ8CEIslZfi6DkcG+69kO5uJcDWp7TIZ8Xd+0MxI
aZPqtwqZbFnaR+zCRHBjlQw6Fi8ZJfAPIJyHVOIHup5wUxM89hxgmawS3toQpzXN
m4mEytfNXZADHcBMSoB2nHz/15X6thLe8q+hgV3ZSHm45E3QS4sDOkAu3Hq/Kaa7
adUu5U+3FYlPaKNy2vP6Cxx0wRTbgF/ySRNAX4f8Fia/JJkc9TuXYGEg7voLAIGa
gbZD0jcXd4xObp/d0m6vN/TpWAlasQvJaPlVZ0jmFtO3G1CKj4KJAjMEAQEKAB0W
IQRgQRMEwJ02YoNA7v/OsWfvtXIr1gUCXa+iMQAKCRDOsWfvtXIr1hbtEADfbyhy
FPvdpvhel/ZbwRVba+JH9IR3KU9D3ToMo45GjUkLdKmo4SCdP4+UwPR6Np+QcGIS
rFlq/VBeo/ikPU/DD9uqmZ3KeBasN2UPYCiNtu2k5WhKVruIHtl8Hgw/T7P4JTmP
dhP0HgB/3I/yzFnsTb7AHVpccYjnTmkfWq9bm22N2afO8M4o1FJ4hLBcRf2a32DR
q5iyAV1ccYVOTPoQ5oPMbLFvjPhfK3sE0BqL/AW0WsjcXArB1dW+iqBYQNPN2LhB
+ggwjGOZQDgpK/OwwbY2FwAss2yA2C8GtFL/WrdiyumOyIW0dk1e2vdgiBBnRj0y
cXDANt5rc6VYH2JB9A0NMxyl4XcqqdyHDT0mr/6XzJS0t2uOYcNzoxnlcL9r0X/3
NAKxR28EvyHyG5Efec/rJXcADr1zriURWQKGcB2xRgccAyhPrxumMw7enk3SO/hv
a1FhsLbbc8geS0Wdi8bmqQC/QSaqTI3K7/3NMZutsveVWez56hGbYQ7pLxVJySc0
FkD8KZPR2kt+yDb5BtH7VTSL04fIzz7n8pOShVJFoyj0v4+mbfJ/63rlWgo750tA
CQUtSC6SBA8J80w3Zzho/g5UEdNUOnsuK7uycqhVNPZ1xnORjhL0QuOEcJecsXd1
Bf9MGZmDCBZHMVPDG011g/JK9MQCLI7LwAE2EQ==
=GTE/
-----END PGP SIGNATURE-----

--HcJ0o2bg7a2U7Gg0yVXedNtnFUhSErOPN--

