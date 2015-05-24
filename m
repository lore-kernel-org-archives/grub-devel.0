Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YwV3D-0007hH-FX
	for mharc-grub-devel@gnu.org; Sun, 24 May 2015 08:30:43 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41156)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <paulepanter@users.sourceforge.net>)
	id 1YwV3B-0007gh-OE
	for grub-devel@gnu.org; Sun, 24 May 2015 08:30:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <paulepanter@users.sourceforge.net>)
	id 1YwV38-0006XS-Ic
	for grub-devel@gnu.org; Sun, 24 May 2015 08:30:41 -0400
Received: from mail.gw90.de ([2a01:4f8:100:7463::3]:43836)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <paulepanter@users.sourceforge.net>)
	id 1YwV37-0006XM-VX
	for grub-devel@gnu.org; Sun, 24 May 2015 08:30:38 -0400
Received: from p5de4181c.dip0.t-ipconnect.de ([93.228.24.28] helo=mattotaupa)
	by mail.gw90.de with esmtpsa (TLS1.2:RSA_AES_128_CBC_SHA1:128)
	(Exim 4.80) (envelope-from <paulepanter@users.sourceforge.net>)
	id 1YwV37-0003Qt-Hk
	for grub-devel@gnu.org; Sun, 24 May 2015 12:30:37 +0000
Message-ID: <1432470628.2492.1.camel@users.sourceforge.net>
Subject: Re: disk/ahci: Unaligned pointer with old commit as coreboot payload
From: Paul Menzel <paulepanter@users.sourceforge.net>
To: grub-devel@gnu.org
Date: Sun, 24 May 2015 14:30:28 +0200
In-Reply-To: <20150524131559.5cd2fe94@opensuse.site>
References: <1432451020.3711.13.camel@users.sourceforge.net>
	<20150524131559.5cd2fe94@opensuse.site>
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature"; 
	boundary="=-Mj2+/yUCYMAInAUbKGul"
X-Mailer: Evolution 3.12.12-1 
Mime-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a01:4f8:100:7463::3
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 24 May 2015 12:30:42 -0000


--=-Mj2+/yUCYMAInAUbKGul
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Dear Andrei,


Am Sonntag, den 24.05.2015, 13:15 +0300 schrieb Andrei Borzenkov:
> =D0=92 Sun, 24 May 2015 09:03:40 +0200 Paul Menzel =D0=BF=D0=B8=D1=88=D0=
=B5=D1=82:
>
> > further trying to bisect the AHCI regression on, that the GRUB payload
> > does not detect the AHCI drive [1], I tried to build GRUB from commits
> > changing `grub-core/disk/ahci.c`, I built commit dc2a6c8b (Improve AHCI
> > detection and command issuing.), but it it fails to boot with
> >=20
> >         Unaligned pointer =E2=80=A6
> >         Aborted.
> >=20
> > The same happens, when I just checkout that revision for `ahci.c` and
> > leave the rest as is.
> >=20
> >         $ git checkout dc2a6c8b0e3dfe3bce78dbe0febcd9d4d9038411 -- grub=
-core/disk/ahci.c
> >         $ ./autogen.sh
> >         $ ./configure --with-plattform=3Dcoreboot
> >         $ make -j
> >         $ make default_payload.elf
> >=20
> > I=E2=80=99ll attach that version of `ahci.c` to this message. Do you se=
e what
> > could be causing that unaligned pointer?
> >=20
>=20
> It is not clear - do you mean that this specific revision has this
> problem and others not? Or that this problem happens since this
> revision?

It=E2=80=99s happening whenever `ahci.c` from commit dc2a6c8b is used (with
commit dc2a6c8b and master).


Thanks,

Paul


> > [1] https://lists.gnu.org/archive/html/grub-devel/2014-11/msg00026.html

--=-Mj2+/yUCYMAInAUbKGul
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iEYEABECAAYFAlVhxGsACgkQPX1aK2wOHVi89gCfSKhSy9AnG1j6XdpTIBFoXYIp
8SsAn2FlHlo1j6TBJxO17SIkpHXJm3bZ
=JkQG
-----END PGP SIGNATURE-----

--=-Mj2+/yUCYMAInAUbKGul--


