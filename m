Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KLbLi-0001Vt-4P
	for mharc-grub-devel@gnu.org; Wed, 23 Jul 2008 06:13:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KLbLb-0001UW-Q7
	for grub-devel@gnu.org; Wed, 23 Jul 2008 06:13:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KLbLX-0001Tn-E9
	for grub-devel@gnu.org; Wed, 23 Jul 2008 06:13:26 -0400
Received: from [199.232.76.173] (port=38380 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KLbLU-0001Tb-Nn
	for grub-devel@gnu.org; Wed, 23 Jul 2008 06:13:21 -0400
Received: from mx1.apinc.org ([88.191.250.15]:35059 helo=smtp.apinc.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <jean-christophe.haessig@dianosis.org>)
	id 1KLbLT-0005qC-MC
	for grub-devel@gnu.org; Wed, 23 Jul 2008 06:13:20 -0400
Received: from mei67-1-81-56-34-227.fbx.proxad.net ([81.56.34.227]
	helo=[192.168.0.19])
	by smtp.apinc.org with esmtpsa (TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <jean-christophe.haessig@dianosis.org>)
	id 1KLanJ-0004M5-W9
	for grub-devel@gnu.org; Wed, 23 Jul 2008 11:38:02 +0200
From: Jean-Christophe Haessig <jean-christophe.haessig@dianosis.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080722214749.GE15111@thorin>
References: <1216488291.23098.37.camel@sycorax>
	<1216566394.8334.10.camel@localhost>
	<1216631588.10092.20.camel@sycorax> <20080722214749.GE15111@thorin>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-emngSOxSfxg7ZL8i0ANt"
Date: Wed, 23 Jul 2008 11:40:27 +0200
Message-Id: <1216806027.3133.23.camel@sycorax>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
X-Scan-Signature: 15e453e5bdc9aade4c72e626fb3019ee
X-auth-smtp-user: jean-christophe.haessig@dianosis.org 
X-abuse-contact: apinc-admins@apinc.org
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: Putting core.img anywhere
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 23 Jul 2008 10:13:28 -0000


--=-emngSOxSfxg7ZL8i0ANt
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Le mardi 22 juillet 2008 =C3=A0 23:47 +0200, Robert Millan a =C3=A9crit :
> =20
> > As I stated earlier my disks are not DOS-partitioned (e.g.
> > pvcreate /dev/hda). I didn't want to have one useless level
>=20
> Turns out it wasn't as useless as you thought :-)

heh :)

> > since LVM already does the job (better).
>=20
> LVM does the job of managing storage partitions, but not the "job" of res=
erving
> a gap for GRUB to use.

LVM leaves some sectors at the beginning of the disk. This can be chosen
at pvcreate time, AFAIK one can leave between 1 and 4 sectors before the
LVM header. Which is sufficient since LILO does fine with such a setup,
after all.=20

> Furthermore, the scheme you propose looks overly complicated [1]

Complicated ?? You must be kidding me ! A ten-year old would understand
it. It is way more complicated to include filesystem support in a
bootloader.
In fact I thought about this scheme because one of the features of GRUB
(compared to LILO) was to work without having to reinstall each time a
kernel is altered. I included the random number chain scheme to keep the
thing woking even if the core.img file was moved by accident. Random
numbers were just here to minimize the risk of using a wrong block that
just happens to have the correct value.=20
But using a simple blocklist (just as LILO does) to locate the core.img
would also work (and is quite less complicated), just a little less
robust. I wonder why this isn't alredady possible, BTW.

> maybe [=E2=80=A6] switching to Coreboot [3]?

Coreboot is, indeed, interesting.

JC

--=-emngSOxSfxg7ZL8i0ANt
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Ceci est une partie de message
	=?ISO-8859-1?Q?num=E9riquement?= =?ISO-8859-1?Q?_sign=E9e?=

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iEYEABECAAYFAkiG/IcACgkQv04Nz8dVki+B6wCcCoHI0sQFb+c1BJXxBSmBNeTy
UuwAn3f7/78Wiryk8j/jToN+jBwcPy6y
=fbaL
-----END PGP SIGNATURE-----

--=-emngSOxSfxg7ZL8i0ANt--



