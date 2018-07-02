Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fZxAw-00067H-J1
	for mharc-grub-devel@gnu.org; Mon, 02 Jul 2018 07:39:22 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48096)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <GNUtoo@no-log.org>) id 1fZxAu-00066z-DT
	for grub-devel@gnu.org; Mon, 02 Jul 2018 07:39:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <GNUtoo@no-log.org>) id 1fZxAt-0005oO-J0
	for grub-devel@gnu.org; Mon, 02 Jul 2018 07:39:20 -0400
Received: from cyberdimension.org ([2001:910:1314:ffff::1]:48790
	helo=gnutoo.cyberdimension.org)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <GNUtoo@no-log.org>) id 1fZxAt-0005nP-78
	for grub-devel@gnu.org; Mon, 02 Jul 2018 07:39:19 -0400
Received: from second-laptop.localdomain (localhost.localdomain [IPv6:::1])
	by gnutoo.cyberdimension.org (OpenSMTPD) with ESMTP id 2da65f1f;
	Mon, 2 Jul 2018 11:38:59 +0000 (UTC)
Date: Mon, 2 Jul 2018 13:39:32 +0200
From: Denis 'GNUtoo' Carikli <GNUtoo@no-log.org>
To: yanvasilij yan <yanvasilij@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: GRUB multiboot_elfxx.c issue
Message-ID: <20180702133932.332897a8@second-laptop.localdomain>
In-Reply-To: <CAATv5WbNhYWf6kGLwBOfo1QD9ifqttCAN1y0drn_EUURGb4Z+w@mail.gmail.com>
References: <CAATv5WbNhYWf6kGLwBOfo1QD9ifqttCAN1y0drn_EUURGb4Z+w@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
	boundary="Sig_/Jfn1sjLMJtNcA1R5m+ZFa9J";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2001:910:1314:ffff::1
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
X-List-Received-Date: Mon, 02 Jul 2018 11:39:21 -0000

--Sig_/Jfn1sjLMJtNcA1R5m+ZFa9J
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Mon, 2 Jul 2018 15:21:05 +0500
yanvasilij yan <yanvasilij@gmail.com> wrote:

> Hello!
Hi,

> I suppose there is error
> in ./grub-core/loader/multiboot_elfxx.c in 130 line. Becose of it I
> get a error:
>=20
> loader/multiboot_elfxx.c: In function =E2=80=98grub_multiboot_load_elf64=
=E2=80=99:
> loader/multiboot_elfxx.c:130:28: error: =E2=80=98relocatable=E2=80=99 und=
eclared
> (first use in this function)
>    "load_base_addr=3D0x%x\n", relocatable,
You the patch I just sent for fixing that:
https://lists.gnu.org/archive/html/grub-devel/2018-06/msg00102.html

As I didn't have any comments on it yet, I don't know if it's the
proper way to fix it though.

Denis.

--Sig_/Jfn1sjLMJtNcA1R5m+ZFa9J
Content-Type: application/pgp-signature
Content-Description: OpenPGP digital signature

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEEeC+d2+Nrp/PU3kkGX138wUF34mMFAls6DvQACgkQX138wUF3
4mPhnBAAgsoTuPpbspLrLPZrbpRdDNruN1M8F7gGy+3CnDqKikqGQv1UENZmXlSW
YJij3l2Gldr67XnryCsqQei4zygMdcIUniPF4UC0PHb1Lzsi7kjtA0ebxujcZCaD
cW/uw89raiiRg6gNTOPJisfugfur5nC16lCl45MmwaW4KUP9XJhJtHc4FaUPa2v2
T+i0eVzkp+PiUc0Snm23ygRowxpHRIYmDA8Etnyc/cL4pLgPRKnilKlRbqdoKEVJ
/tw8N1StI7EhhjVkFq1zCrOO0dI87U1fifVf30mgJEzEaSILDzYuudXlWgw/USEA
Z0GwxbJyTvDNah6LgsNwRH/fm4uSCikimfRj+hK98dhn3evFc8ymxCB4rD7bJuLL
eC3gapUfRtanyfdk0zaJTW9lZ2YMd5rEk8wdHBffxEniX93xtgMI42/Z6hErn5xf
Cwpf1ASYHNcdj1ErrI45qnU3+SyDz+SHO6up+MIpVTqpcAZ6jzue3TdxNz6BgfgZ
1BmGb1Dp/gp0DOdYiDSpfi5Qu/0ztdZ9xWxat64Juvx1rot+0O0+KwL+1UJ2ZTC+
0pqZLLlvZ1MkGTmJjBKRTMOnHke8LhhJbz7aX0j2Db/eL4TrHC+RZzj1nfzE6WIa
Wg2iPa3O4wPEnX6XhuYPyqPs0tuchmHXsi1jUcuTKxIazKHi+eA=
=rUNx
-----END PGP SIGNATURE-----

--Sig_/Jfn1sjLMJtNcA1R5m+ZFa9J--

