Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kBhtw-0006ZJ-PF
	for mharc-grub-devel@gnu.org; Fri, 28 Aug 2020 13:10:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37994)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eschwartz@archlinux.org>)
 id 1kBhtv-0006WG-7R
 for grub-devel@gnu.org; Fri, 28 Aug 2020 13:10:55 -0400
Received: from orion.archlinux.org ([2a01:4f8:160:6087::1]:40694)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eschwartz@archlinux.org>)
 id 1kBhtt-0003fF-4M
 for grub-devel@gnu.org; Fri, 28 Aug 2020 13:10:54 -0400
Received: from orion.archlinux.org (localhost [127.0.0.1])
 by orion.archlinux.org (Postfix) with ESMTP id EF1121D384CA33
 for <grub-devel@gnu.org>; Fri, 28 Aug 2020 17:10:45 +0000 (UTC)
X-Spam-BL-Results: 
Subject: Re: Can grub-git be used to decrypt a LUKS2 encrypted partition?
 Testing Results
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=archlinux.org;
 s=orion; t=1598634639;
 bh=E7NlKlFUs3KbR8aQrL++6vSA4grtGih9LJJoCof+kJM=;
 h=Subject:To:References:From:Date:In-Reply-To;
 b=xtOEDgtMsBVvXJb9PvZJYMn3o0t4BGmITlaRKlSckU8gKaqgVtpNejkgAq5lhnb+J
 Q2SWBP0GpA8u2om/7b3RNuxRVBk2pGZXwoKhpSsmaIsLvdhxyAbyWfPB8LlEmPVm3v
 9uHIWMtd9Lchl8R/BV68Ad8JlAr+wlSns21wfSQsXggKbqdDJ/z5j28zq3su5ZlnW7
 NIOuamLoBdPv7D0VJPHHC+EAmCkR4nwoC5SnZAvpORgd0jRbWidwwaA+yTDoSqUiIu
 7OlK3F07K33NTuSe7V90M0ClZD/2AKK1MI+SXm5SPEZjGSZ2iiPXQ6hVHNl6ETZsX1
 6cyTYa+Ino/K2OdPph6Av2QimASCuMWmWP3IlMq6vhixedweRKu/r5qdsBvzBJ2JTL
 TtUiSOcDqLh04aqWhgNmWvMbrzNOk8HUWISyuMsPK1V5MN0Oq1zCkiDRSIkQhsRAeg
 /gN1QRZDsS0Lt6OLPNKvcDa5994Q9fyGYadhayTDKe/0quEGyIdcDwCfE2AwQAlC86
 gIWcdECJDEelJeRlb8phPUVEGVwfUsDvJli1YqlNTeedtg7AWxIunbgTt41Q1C0H69
 yxUYxf4W4eZAgUffd4H4NZynCZRVUxfjgdAKQLk/KfOZ1miDafMlKySt0XtwqpVpAm
 ZDDYtTK7ybCx6Rm3Vwqxwqw8=
To: grub-devel@gnu.org
References: <zDhDPWg3Xp_EfG4YK6LDAmvP8w3he6hZTafqybfAhPa_l7Wn4HK_EzopkE_dZuk6o0CXLC1-hxtuqO4vZXxGktXWwXiFOm2HgD-YnG2nk-c=@protonmail.com>
 <aebf92a4-97e3-5245-50a4-57107c98ac4b@archlinux.org>
 <20200828165119.GA1192@tanuki.pks.im>
From: Eli Schwartz <eschwartz@archlinux.org>
X-Clacks-Overhead: GNU Terry Pratchett
Message-ID: <09df85f7-7382-73a4-0ca2-1199339e8f45@archlinux.org>
Date: Fri, 28 Aug 2020 13:10:36 -0400
MIME-Version: 1.0
In-Reply-To: <20200828165119.GA1192@tanuki.pks.im>
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature";
 boundary="W0lqKhVyIy9uDE5YoZcUwHi4isbqKMUjQ"
Received-SPF: pass client-ip=2a01:4f8:160:6087::1;
 envelope-from=eschwartz@archlinux.org; helo=orion.archlinux.org
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -53
X-Spam_score: -5.4
X-Spam_bar: -----
X-Spam_report: (-5.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.959,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Fri, 28 Aug 2020 17:10:55 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--W0lqKhVyIy9uDE5YoZcUwHi4isbqKMUjQ
Content-Type: multipart/mixed; boundary="iaDApjcEpSfa1oZpy0A8gFIG9AHORtsd1"

--iaDApjcEpSfa1oZpy0A8gFIG9AHORtsd1
Content-Type: text/plain; charset=utf-8
Content-Language: en-US-large
Content-Transfer-Encoding: quoted-printable

On 8/28/20 12:51 PM, Patrick Steinhardt wrote:
> If that's the case, then this is entirely expected right now.
> grub-install doesn't yet include the required modules automatically for=

> LUKS2 support. There is ongoing work to enable this, first by
> recognizing LUKS2 devices at all [1,2]. But we're not there yet, and
> it's unlikely to happen for release 2.06.

That is what I'd postulated when discussing things with the OP. But I
was having trouble providing clear guidance since I wasn't sure what the
required modules actually are.

> Until then, you'll have to manually add required GRUB modules for LUKS2=
,
> PBKDF2 and the gcry modules required for your configured cipher/hash
> combination.

This sounds like useful guidance.

--=20
Eli Schwartz
Arch Linux Bug Wrangler and Trusted User


--iaDApjcEpSfa1oZpy0A8gFIG9AHORtsd1--

--W0lqKhVyIy9uDE5YoZcUwHi4isbqKMUjQ
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEvSewel70XCra9w4EhIGKaBmvSpsFAl9JOowACgkQhIGKaBmv
SpuMxQ/+MwRcKuw5mtTYvshfC/hCyqRU+kI9H+MRaTDQ6Zm8bngWb9kB00TkeKIW
2HvHb0FHAAWs6yQpCmZpmm12TvicndxoYXPHnlYATmxuE8CNGn9tFla0/T44SUt5
GkDqXxHPR/n/G+g4SQDORZ7EmZ6YRJdUYaQf1IyYe3CMa3FMdaMalg7XURa7F023
urFumpb0falwvPlcJGwDFC0NFSNcf0VlKNF5zroaA9r6XyWRwDlv/8hkgzUSNJLp
qUY/nEfycroKFoFLEL48YA4CbyLsPSfJrjHqCf3Jak6GJjDV1RTa+MNpdGuhC+FM
8tPI0m6DW6VWj1+4bTC1dObnA9mMiTyIttXHtv5EMF6Stf5IWv1J2PhjWcqGE0+S
Ds4BvWfE6pQxMOcac689fXrtGfd6ZGustiTdoIRv6iBIrW87kFrKnU7/7kP5J8Vb
bTrdxMeEztB76Ckep8NXCF3Uf16Tl9xolecd5HD/Pe+tXy7ChR3CQVM3PlSSM2mx
briYJT9NpsZC9rFkvk5MThMUu8znBcZF2DE1BNoFuFpPbfHMjkKzjvtTfUMrNjOQ
Xrra2fcYtI6z8hx77avH8aqtoaCoQasLzziW4Y2RSFPH37KpIgWm0p6WE6Z8ReWe
Kb5TtjTXb6Fo/POUE8Wpu4pqdpfIyWyohUJnORJ/N0myKxMxqFWJAjMEAQEKAB0W
IQRgQRMEwJ02YoNA7v/OsWfvtXIr1gUCX0k6jAAKCRDOsWfvtXIr1rGjEACx1TSz
iL/EqvyPLC25LyDYIc6F6n6VWCzQGtQn0kNmsES6zX24n8erLHPzCBabdGiDiE7k
DJwxLoT0YoievtSiVMvH7Usol8XgIxo6LSAnBA8wS7TDqV9ZnJ9mYqNYoKmhzHLY
pa9a0RitD4ppFa0rKQ4+Q1PiJltTNU/M7B1+vmGjUsH+6s+qeBIWiex7EesS+vRJ
jMZX8D1C+bToWQE/2KUAUbPp4SBVSHVG5XLWGKskPm3XUmO4UWTyvIISkbgBgmQD
lDMEwrbN7zOG8AWd4Po2o0ZJbe+bBYQc9+bd/vqPj+NUx/HGUQi3hNZHIgNaGJGP
wWW3UH1AsVqvqJ1qP5P+oJSXE7D1//UqKhTVkrRsqLnZbDKp1/C+TGV5zs+GI4HU
O/iOPdAfXsOQlAc/2R41HECayNqw0XJOCJQpi168M9Ra7E+863uDb3gEa6Url8YQ
Dmf90FumIT+srC2bNiNqmnsvjy0djbAAd+py5shmR9+4vjh7yyJqXPHGHmbsFqyD
6yJwgV3LQfugHDfqua3+7DU2hdODUCdpClwWIUnWkWuO5VUDKfql3f92Cn8CA3po
jeMOjZLQjpQ87IsyNtN+9wKchBHq5jSg4Qh1G4umLCLpOBOItgzyIjTeInY5JggK
Qncqc1n2l5QaZ8K9YI8F4MhP26htrl5ueV4znA==
=DbSP
-----END PGP SIGNATURE-----

--W0lqKhVyIy9uDE5YoZcUwHi4isbqKMUjQ--

