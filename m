Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JEAf6-0002Go-OK
	for mharc-grub-devel@gnu.org; Sun, 13 Jan 2008 16:46:36 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JEAf4-0002GV-FI
	for grub-devel@gnu.org; Sun, 13 Jan 2008 16:46:34 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JEAf2-0002GF-It
	for grub-devel@gnu.org; Sun, 13 Jan 2008 16:46:33 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JEAf2-0002GC-Du
	for grub-devel@gnu.org; Sun, 13 Jan 2008 16:46:32 -0500
Received: from mx1.apinc.org ([88.191.250.15] helo=smtp.apinc.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <jean-christophe.haessig@dianosis.org>)
	id 1JEAf1-0002DQ-UC
	for grub-devel@gnu.org; Sun, 13 Jan 2008 16:46:32 -0500
Received: from m14.net195-132-198.noos.fr ([195.132.198.14]
	helo=[192.168.0.13])
	by smtp.apinc.org with esmtpsa (TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <jean-christophe.haessig@dianosis.org>)
	id 1JEAO0-0000S3-Ri
	for grub-devel@gnu.org; Sun, 13 Jan 2008 22:28:57 +0100
From: Jean-Christophe Haessig <jean-christophe.haessig@dianosis.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1200254989.4717.1.camel@sycorax>
References: <1200146498.2903.13.camel@sycorax> <20080112150447.GA412@thorin>
	<20080112151203.GA751@thorin> <1200173383.2930.14.camel@sycorax>
	<20080112232628.GA21256@thorin> <1200183163.2930.21.camel@sycorax>
	<20080113105746.GB22839@thorin> <1200226364.2893.15.camel@sycorax>
	<20080113135259.GA28120@thorin>  <1200254989.4717.1.camel@sycorax>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-/AQtYdbh/wBSf2AYl17N"
Date: Sun, 13 Jan 2008 22:29:52 +0100
Message-Id: <1200259792.4717.11.camel@sycorax>
Mime-Version: 1.0
X-Mailer: Evolution 2.10.3 
X-Scan-Signature: 9c071ed4f7a757796800ae9e0536c796
X-auth-smtp-user: jean-christophe.haessig@dianosis.org 
X-abuse-contact: apinc-admins@apinc.org
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: (still ?) root on LVM problems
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
X-List-Received-Date: Sun, 13 Jan 2008 21:46:34 -0000


--=-/AQtYdbh/wBSf2AYl17N
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Le dimanche 13 janvier 2008 =C3=A0 21:09 +0100, Jean-Christophe Haessig a
=C3=A9crit :
> Le dimanche 13 janvier 2008 =C3=A0 14:52 +0100, Robert Millan a =C3=A9cri=
t :
>=20
> > What happens if you comment out the "must_embed =3D 1" line?
>=20
> orion:/test/grub2# /usr/local/sbin/grub-setup --verbose '(hd1)'
[=E2=80=A6]
> grub-setup: error: unknown device

I looked for where the error came from (kern/device.c) and
printf'ed the device name : vgT-boot, which is the name
of the logical volume containing /boot for my tests.
Of course, this is no physical device Grub can make use of=E2=80=A6

JC

--=20
AVIS : Falsifier le contenu et usurper l'identit=C3=A9 des auteurs des cour=
riers
=C3=A9lectroniques =C3=A9tant simplissime, j'exhorte mes correspondants =C3=
=A0 utiliser un
logiciel de signature =C3=A9lectronique. Lire : http://openpgp.vie-privee.o=
rg/

--=-/AQtYdbh/wBSf2AYl17N
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Ceci est une partie de message
	=?ISO-8859-1?Q?num=E9riquement?= =?ISO-8859-1?Q?_sign=E9e?=

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQBHioLQv04Nz8dVki8RAh0IAJ9SKkm3ovtZwhALXWAxeONBaTCv5QCeK1Vr
vaD0HWOpSjy+2b+kNMkPgdY=
=Da/l
-----END PGP SIGNATURE-----

--=-/AQtYdbh/wBSf2AYl17N--



