Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JE9ES-0001Vq-GG
	for mharc-grub-devel@gnu.org; Sun, 13 Jan 2008 15:15:00 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JE9EP-0001Ut-Qe
	for grub-devel@gnu.org; Sun, 13 Jan 2008 15:14:57 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JE9EO-0001U3-5I
	for grub-devel@gnu.org; Sun, 13 Jan 2008 15:14:57 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JE9EO-0001Ty-0g
	for grub-devel@gnu.org; Sun, 13 Jan 2008 15:14:56 -0500
Received: from mx1.apinc.org ([88.191.250.15] helo=smtp.apinc.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <jean-christophe.haessig@dianosis.org>)
	id 1JE9EN-0002mi-LZ
	for grub-devel@gnu.org; Sun, 13 Jan 2008 15:14:55 -0500
Received: from m14.net195-132-198.noos.fr ([195.132.198.14]
	helo=[192.168.0.13])
	by smtp.apinc.org with esmtpsa (TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <jean-christophe.haessig@dianosis.org>)
	id 1JE98e-00031g-5U
	for grub-devel@gnu.org; Sun, 13 Jan 2008 21:09:10 +0100
From: Jean-Christophe Haessig <jean-christophe.haessig@dianosis.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080113135259.GA28120@thorin>
References: <1200146498.2903.13.camel@sycorax> <20080112150447.GA412@thorin>
	<20080112151203.GA751@thorin> <1200173383.2930.14.camel@sycorax>
	<20080112232628.GA21256@thorin> <1200183163.2930.21.camel@sycorax>
	<20080113105746.GB22839@thorin> <1200226364.2893.15.camel@sycorax>
	<20080113135259.GA28120@thorin>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-IlFZaL2ZkNItxe0dNuSv"
Date: Sun, 13 Jan 2008 21:09:49 +0100
Message-Id: <1200254989.4717.1.camel@sycorax>
Mime-Version: 1.0
X-Mailer: Evolution 2.10.3 
X-Scan-Signature: d3f9ad9ec17a9eaaccb49e33f7719b0e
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
X-List-Received-Date: Sun, 13 Jan 2008 20:14:58 -0000


--=-IlFZaL2ZkNItxe0dNuSv
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Le dimanche 13 janvier 2008 =C3=A0 14:52 +0100, Robert Millan a =C3=A9crit =
:

> What happens if you comment out the "must_embed =3D 1" line?

orion:/test/grub2# /usr/local/sbin/grub-setup --verbose '(hd1)'
grub-setup: info: prefix =3D /grub
grub-setup: info: changing current directory to /dev/mapper
grub-setup: info: getting the size of /boot/grub/boot.img
grub-setup: info: reading /boot/grub/boot.img
grub-setup: info: getting the size of /boot/grub/boot.img
grub-setup: info: getting the size of /boot/grub/core.img
grub-setup: info: reading /boot/grub/core.img
grub-setup: info: getting the size of /boot/grub/core.img
grub-setup: error: unknown device

--=20
AVIS : Falsifier le contenu et usurper l'identit=C3=A9 des auteurs des cour=
riers
=C3=A9lectroniques =C3=A9tant simplissime, j'exhorte mes correspondants =C3=
=A0 utiliser un
logiciel de signature =C3=A9lectronique. Lire : http://openpgp.vie-privee.o=
rg/

--=-IlFZaL2ZkNItxe0dNuSv
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Ceci est une partie de message
	=?ISO-8859-1?Q?num=E9riquement?= =?ISO-8859-1?Q?_sign=E9e?=

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQBHinANv04Nz8dVki8RApNAAJ4qnCxa4DCQU/8i22yA0pEfu7Jr5ACfU4a8
i+7v5/slNopVA8xFn4hpyIY=
=2+IO
-----END PGP SIGNATURE-----

--=-IlFZaL2ZkNItxe0dNuSv--



