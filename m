Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jKVy9-0004Nr-6L
	for mharc-grub-devel@gnu.org; Fri, 03 Apr 2020 19:43:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:38097)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <GNUtoo@cyberdimension.org>) id 1jKVy6-0004NJ-Jt
 for grub-devel@gnu.org; Fri, 03 Apr 2020 19:43:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <GNUtoo@cyberdimension.org>) id 1jKVy5-0002W5-FT
 for grub-devel@gnu.org; Fri, 03 Apr 2020 19:43:22 -0400
Received: from cyberdimension.org ([80.67.179.20]:54340
 helo=gnutoo.cyberdimension.org)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <GNUtoo@cyberdimension.org>)
 id 1jKVy5-0002VF-43
 for grub-devel@gnu.org; Fri, 03 Apr 2020 19:43:21 -0400
Received: from gnutoo.cyberdimension.org (localhost [127.0.0.1])
 by cyberdimension.org (OpenSMTPD) with ESMTP id 392880f0;
 Fri, 3 Apr 2020 23:38:15 +0000 (UTC)
Received: from primarylaptop.localdomain (localhost.localdomain [::1])
 by gnutoo.cyberdimension.org (OpenSMTPD) with ESMTP id ed277c36;
 Fri, 3 Apr 2020 23:38:15 +0000 (UTC)
Date: Sat, 4 Apr 2020 01:44:01 +0200
From: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Patrick Steinhardt <ps@pks.im>, Daniel Kiper <daniel.kiper@oracle.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCHv2][ 1/6] cryptodisk: luks: unify grub_cryptodisk_dev
 function names
Message-ID: <20200404014401.2306ea43@primarylaptop.localdomain>
In-Reply-To: <20200403160241.k7y363dgnsecjb74@tomti.i.net-space.pl>
References: <20200317075740.5430-1-GNUtoo@cyberdimension.org>
 <20200317091002.58d716a1@primarylaptop.localdomain>
 <20200403160241.k7y363dgnsecjb74@tomti.i.net-space.pl>
X-Mailer: Claws Mail 3.17.5 (GTK+ 2.24.32; i686-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="Sig_/fAAXRJmk7xlVZtYePzvwOaI";
 protocol="application/pgp-signature"; micalg=pgp-sha256
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 80.67.179.20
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
X-List-Received-Date: Fri, 03 Apr 2020 23:43:23 -0000

--Sig_/fAAXRJmk7xlVZtYePzvwOaI
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

On Fri, 3 Apr 2020 18:02:41 +0200
Daniel Kiper <dkiper@net-space.pl> wrote:

> Sorry, this is not 2.06 material for me.
It's not a big issue for my use cases. In the worst case I can just
backport the patches in the 2.06 packages and/or rely on -git packages
until the next release.=20

In the other hand, I want to avoid having to maintain out of tree
patches, and having such features in GRUB at some point would probably
be very useful for many other people as well.

> However, I am happy to take it after the release.
Thanks a lot.

Denis.

--Sig_/fAAXRJmk7xlVZtYePzvwOaI
Content-Type: application/pgp-signature
Content-Description: OpenPGP digital signature

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEEeC+d2+Nrp/PU3kkGX138wUF34mMFAl6HykEACgkQX138wUF3
4mPs5w/8DavZ4GOU+QKplbmOeM+VtN7a32WxDnBTyP8ILBM+e3RI8IrgWlsUvaaD
+fFU0Dg1AbISXYEMr2SmIVnjtee6To05SZOBmfu5MK6EDWMjSwaT5+34zI3NGiIb
+sdi6Q8CeFaOYdDmmTp1h6HAHScWKcVcgw3v5sWQU7uZA30/c4FOIPsP8tosX5Eh
tTq7L2VXG2DTdZiwq5hyfjrI0maCjdrY6R0vxblHepR1ylutm2sZ+YMTLyEhitpa
qJ2leCX8aajboC2iA49ySYTBn7ffQw3AWYUdTyiiM/bD/UPJiKyajNcLzb8gqWr1
+Fy1rhi/yfY64QCQHJDCMpCD2twiNTNy5jZu+emr+EspxnsTrmKqlQDwCD6IDNRE
AkunDkrTL6h77Y7xHF2ckBrVe5M1vugXYKA5MHQhOVMRTSVENHJDJr7RcUfzPjmf
aQHv/7yIfBMsJe03PU+sCHgF9LP+KkknjO1MMW9R8CpNkJWtWrcPWul2T1TUlO5k
6KD4DyIyIS/vMLxWFDmd2BmMXTzrYjw7iZfdnTlD/ybdKGRuvYxu+Kmm+NBvf+0L
RE2OqsK2132Fl7MDlae+9lS3GuLqQhmJIdLHhQy+bksWe0HiCyhPVlkzchbceMsQ
nE0y5/2mEDOEH0PyQoLTbdcjviIplnbhERRzbqnl6Na6AmRKbbU=
=lRcG
-----END PGP SIGNATURE-----

--Sig_/fAAXRJmk7xlVZtYePzvwOaI--

