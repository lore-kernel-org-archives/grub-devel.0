Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jE7IH-0004Zg-Ck
	for mharc-grub-devel@gnu.org; Tue, 17 Mar 2020 04:09:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35176)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <GNUtoo@cyberdimension.org>) id 1jE7IE-0004VH-Ha
 for grub-devel@gnu.org; Tue, 17 Mar 2020 04:09:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <GNUtoo@cyberdimension.org>) id 1jE7ID-0005c9-Ew
 for grub-devel@gnu.org; Tue, 17 Mar 2020 04:09:42 -0400
Received: from cyberdimension.org ([2001:910:1314:ffff::1]:53700
 helo=gnutoo.cyberdimension.org)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <GNUtoo@cyberdimension.org>)
 id 1jE7ID-0005Pa-4E
 for grub-devel@gnu.org; Tue, 17 Mar 2020 04:09:41 -0400
Received: from gnutoo.cyberdimension.org (localhost [127.0.0.1])
 by cyberdimension.org (OpenSMTPD) with ESMTP id 76feade5;
 Tue, 17 Mar 2020 08:07:34 +0000 (UTC)
Received: from primarylaptop.localdomain (localhost.localdomain [::1])
 by gnutoo.cyberdimension.org (OpenSMTPD) with ESMTP id 17b81573;
 Tue, 17 Mar 2020 08:07:34 +0000 (UTC)
Date: Tue, 17 Mar 2020 09:10:02 +0100
From: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>
To: Patrick Steinhardt <ps@pks.im>, Daniel Kiper <daniel.kiper@oracle.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCHv2][ 1/6] cryptodisk: luks: unify grub_cryptodisk_dev
 function names
Message-ID: <20200317091002.58d716a1@primarylaptop.localdomain>
In-Reply-To: <20200317075740.5430-1-GNUtoo@cyberdimension.org>
References: <20200317075740.5430-1-GNUtoo@cyberdimension.org>
X-Mailer: Claws Mail 3.17.5 (GTK+ 2.24.32; i686-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="Sig_/tfJ7ZAJIZoUV=GEGZN3L+mA";
 protocol="application/pgp-signature"; micalg=pgp-sha256
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2001:910:1314:ffff::1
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
X-List-Received-Date: Tue, 17 Mar 2020 08:09:43 -0000

--Sig_/tfJ7ZAJIZoUV=GEGZN3L+mA
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

I'm sorry to have taken so long.

I ended up being sidetracked with other functionalities I wanted to add
as well along the way, which I'll probably address another time.

I also forgot to use --compose for sending the patches.

As for the changes between the V1 and this one, beside addressing the
comments the main changes are that:
- I've split the patch set between the generic part and the backend
  specific part (like luks1).
- I've renamed the GRUB_FILE_TYPE to match the fact that the file type
  could also be used in geli if it's implemented there.
- I've also added two tiny patches to unify function names as it makes
  the code easier to read afterward.

Denis.

--Sig_/tfJ7ZAJIZoUV=GEGZN3L+mA
Content-Type: application/pgp-signature
Content-Description: OpenPGP digital signature

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEEeC+d2+Nrp/PU3kkGX138wUF34mMFAl5whdoACgkQX138wUF3
4mMhgg//Yd8QgDy9SVKnOc1Wpn/aZjaVs5q2Vi4Gi51W/OqhT0cXXxaNcCb+ubTT
syUxU/ni4NHx0jDji8vM1S5eeSls/HMH5ABZfGspzj9WIyvdQVtswg9P1M5jzkz2
g0ZY8Cy3v5GsKQGxasSyqNDzhiTkUS70SjjutuDgaH2PXJ1JKOXznOhM2td+bXSh
VhEqg65tTEt1jGtFpfRFIhu2aj23j/FoyucYcQ96DB4oJPNQpINToXxicyAx9tqg
QvFp3TzDl8w7tGwgxnnNocqEKPD+qol+xolhXTDhOHU7JLEahSB8OnuDZ5tfz9Wo
bd+u10AIzjVXDbOKe23i+yFBaHR+PfUscJKLZImkfvmPJuGGYkZWQgpvfzumUXHx
axNtlqHbWsxnYnPW91pd0kox1Yy/ZJg3x56UBcKbycsVvkfbSbGVs8yq/tARcIUk
neu0xv37TOxq0+vn0fR4r9FSHCdCChSMB00Baqa0vq6vjPcmwRcPU4SgLwdRiwUx
qDQlJ4GKDJV7+ZTeoCvjjyJs+qI56XRICY+cyNf2vfVhJE6+mf33nIGafFK/HrQY
vkIXQID5yXwl6yUKT+JsUMLANaVNVJ64+DX68ZJS29wAxYoiCfhM2v8XjlskdL6i
/7WniBALxFbUlCcopcQNMN2geyw/cs05+4aVSkM1dyG1isvR5SE=
=r4lF
-----END PGP SIGNATURE-----

--Sig_/tfJ7ZAJIZoUV=GEGZN3L+mA--

