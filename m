Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jK3Pg-0005vV-4w
	for mharc-grub-devel@gnu.org; Thu, 02 Apr 2020 13:13:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44291)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <eschwartz@archlinux.org>) id 1jK3Pd-0005vH-EV
 for grub-devel@gnu.org; Thu, 02 Apr 2020 13:13:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <eschwartz@archlinux.org>) id 1jK3Pc-00035a-0f
 for grub-devel@gnu.org; Thu, 02 Apr 2020 13:13:52 -0400
Received: from orion.archlinux.org ([88.198.91.70]:43560)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <eschwartz@archlinux.org>)
 id 1jK3Pb-00034K-H5
 for grub-devel@gnu.org; Thu, 02 Apr 2020 13:13:51 -0400
Received: from orion.archlinux.org (localhost [127.0.0.1])
 by orion.archlinux.org (Postfix) with ESMTP id 6615F1AAEE0A78
 for <grub-devel@gnu.org>; Thu,  2 Apr 2020 17:13:47 +0000 (UTC)
Received: from [IPv6:2600:1700:57f0:ca20:763a:c795:fcf6:91ea] (unknown
 [IPv6:2600:1700:57f0:ca20:763a:c795:fcf6:91ea])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: eschwartz)
 by orion.archlinux.org (Postfix) with ESMTPSA id B3FD01AAEE0A74
 for <grub-devel@gnu.org>; Thu,  2 Apr 2020 17:13:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=archlinux.org;
 s=orion; t=1585847625;
 bh=YcnHlMmWwN0VQILXb3sWYDGhiR6BHVxCgcIRvUzf9mM=;
 h=Subject:To:References:From:Date:In-Reply-To;
 b=KzY9JH32KmsWLuv1p+vIPf2anc9WLY5J7Q9o6kS4ih0kvVqWgisoLgLuWBcn/KA1d
 In6t9EV0Tb0WUn3ytcPZ5CKyf1xiC73YG3JZusbiPCLhvimlfrkCRQwUitrCiqPH6b
 z5mAA/BoOJk1ZWUwq1R5mU6VFNO1qRd0ZbdizZ8dbd7U1fO0JjDEdAw18snkLz0Of2
 b6rp2w1Aqn+fj7O7I/j5SS6Tco6eF1JeV1eRg10+VdYvSIE+Fbuf7VUP4cSxl/mqik
 RerUekiqt8W7SgfkWKsMzDqyWi8Hhm7VchwrcrE+UBheWnm6ZPMPtUvOF5AmQZ3ssU
 vOD8EFGQ+k8Cn7GCqQScWp/sk8v+/7HbmdKCYNSLGi1GSrNQiyDqOS7l2CVekGf4v+
 yxmW2tTX+eUUCNCbHGOQ0+Jn8dcUYjTavOZ2yvoQ0GsyE3i+dU8sffaREQHGWvM+AR
 IUt+DxRHIvIUpiL92uNarvOs+/mfMzSmYshOfCDSFmC9IA9unAn6UjvDqvn2GzDa8X
 +4e2JxYwax2ZBRu8h+RcMU0JSHdmYwPKZyZ7BGbiN0xKbhWFkftsEvd9FWxxGIagTA
 2rViYW2csgFqT1sbZef8w4X92XEuoem47IWZL9F8jRZsOlXu7tNmMgXQf042ZCni/X
 59fAaAlDK+lYQvjmezuvyKsg=
Subject: Re: [PATCH 1/3] configure: Enforce gnu99 C language standard
To: grub-devel@gnu.org
References: <20200402150750.6665-1-daniel.kiper@oracle.com>
 <20200402150750.6665-2-daniel.kiper@oracle.com> <20200402162833.GQ7468@vanye>
 <20200402170821.zxs3cl43g6tsxcy2@tomti.i.net-space.pl>
From: Eli Schwartz <eschwartz@archlinux.org>
X-Clacks-Overhead: GNU Terry Pratchett
Message-ID: <e8f36141-86cc-1be6-f9aa-03abe4e9ca9b@archlinux.org>
Date: Thu, 2 Apr 2020 13:13:42 -0400
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.6.0
MIME-Version: 1.0
In-Reply-To: <20200402170821.zxs3cl43g6tsxcy2@tomti.i.net-space.pl>
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature";
 boundary="Yd1BPiiEJBzX6MUjaz8ZIRWZphpxmFe9l"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 88.198.91.70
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
X-List-Received-Date: Thu, 02 Apr 2020 17:13:54 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--Yd1BPiiEJBzX6MUjaz8ZIRWZphpxmFe9l
Content-Type: multipart/mixed; boundary="5kZiupgZ1g0ZFLbDR0GLOrfubZmk2TdQW"

--5kZiupgZ1g0ZFLbDR0GLOrfubZmk2TdQW
Content-Type: text/plain; charset=utf-8
Content-Language: en-US-large
Content-Transfer-Encoding: quoted-printable

On 4/2/20 1:08 PM, Daniel Kiper wrote:
>> Would we not want to override these always?
>>
>> For example, Debian/Ubuntu override HOST_CFLAGS when building grub.
>=20
> I was not sure about it. So, after some thinking I decided to give
> a user a chance to override C language type using *_CFLAGS. However,
> I am not so strongly tied to that. If you think we should add
> "-std=3Dgnu99" unconditionally I am OK with that.
Under which situations would it be valid to avoid passing -std=3Dgnu99? I=
f
these features are used in the source, then compilers which don't
support gnu99 will fail to compile grub, wouldn't they?

--=20
Eli Schwartz
Arch Linux Bug Wrangler and Trusted User


--5kZiupgZ1g0ZFLbDR0GLOrfubZmk2TdQW--

--Yd1BPiiEJBzX6MUjaz8ZIRWZphpxmFe9l
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEvSewel70XCra9w4EhIGKaBmvSpsFAl6GHUcACgkQhIGKaBmv
SptbgBAAtDfW0mSm6OeTz5MndPNp2ory7eFSJIdwHf7Qjrv9oCuW/mSSkpA19TcP
HzvQxxGtKQgGfsGO6Hsp+aj/mDvBDu2DcGt0hUlpQAifh6S8FQ0lLH3dFVywH5kT
I9H8sEDba1MjDJABitnmZ/hp2pX395OdZ9kSDJvYYJjyhvxdqMeZjICPOiV3emd2
cn5LNme2y/5jqjS5rO4uWuq93GQBJlTj36PNcHIHw0vqAgR51m0C2+rZ1Q7JTfdP
7lYwtAeuDJ6O4E5E6eQ+9Vk1ws/cFHDiCOiQBzIYoZ8K/3YS4nDYaXaLWwC9UK4O
kf0EdhCECf+aEdsOAjpFvI4oFvRtKaYCcdQVoXGyAFqCs7o48IkPYWy97OJJns+F
DT9QCpua2BPvIa4LqdZioalu7Esbl0/uqkn/GfnNPak41+WHeXyDyJ+szXs96Ea4
2CTph9iH0lN7lVPF4zcWa+NMo3O8kVhKZmlzMrgg4QhoPps3FX23YjjHxkoyYrV7
HZg914n0fY4qqBzTibF7yf09O5RGiZk0ftSdd0AQO2W7FhxRLAMqnaZLVAbdvQdS
LN61kcYMHoykh7IzXFsSCNFp6aQ96T8vwVagLM7kmKLa2QLvT+bVIjbJxsyQFD9V
1n1482uOFU6QvexqvvXt9QEa6Sa561wRyDkyv44qlxSkzvQ9qDeJAjMEAQEKAB0W
IQRgQRMEwJ02YoNA7v/OsWfvtXIr1gUCXoYdRwAKCRDOsWfvtXIr1h5vD/9gicBv
leM4KBpZnbRA3aGbLpdUswSF2Z132laW1Pc8jPMey53VuoMzXxZWoI/19l5GyZft
R13IlZPXcnrrjknZuwJyKC+p8xVh42KWQaYRZfPowpgbQMxa2NFFR/tU0Oh0G8SB
pv9E07qopSkW1v9JF9wlSGJ/2gd3Hozs6iLNfhGfkiKwquGF4nNhAaowxG+NPmJI
y8j+m11Mv4U9SI+cSLnI4fxpFZLuo0WIoK1PRw18crfpzai00uIzh2t8/4dBN27h
9ZIcoKZSTfcuPs45IqN6MQcr2WdProHC2LtmwlMiaCJlrYL4sbl/0LLKIhRLV4E0
JideaxobZ5Rv8cXupJ31A3ZpE1DMcClmb6iao5/vptPEYUx5VMCiRLGW+BHZ/y6E
NpvnNSyknBib++8TwOvjzRcfAztvn5jNX044UQ52surRLWhLKJiOGdUbQHmowC0G
odKbSJ89LmGf+5ehInEoD+ia9AC72yVctS751zI4G0LOqLghqzJSGj7FDI93MK1c
IiMPVbc5jn2G9rILheHrId0/YScBofhh+gEMJ2BAkVV8bKiDXM0+PGYsRlrHdS/E
ZQAdzrX/6W5oInEdNntCEyYg+govX72svUrIVnUwaJNeO3kxzMVtONAM7mY3IczK
0KEKkMLHAtCSnrMPkNfbXuWlY849lQipi5mvXQ==
=vKKj
-----END PGP SIGNATURE-----

--Yd1BPiiEJBzX6MUjaz8ZIRWZphpxmFe9l--

