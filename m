Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JDqYF-0002hB-EM
	for mharc-grub-devel@gnu.org; Sat, 12 Jan 2008 19:18:11 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JDqYD-0002fd-JY
	for grub-devel@gnu.org; Sat, 12 Jan 2008 19:18:09 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JDqYC-0002dW-5W
	for grub-devel@gnu.org; Sat, 12 Jan 2008 19:18:09 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JDqYB-0002dD-UI
	for grub-devel@gnu.org; Sat, 12 Jan 2008 19:18:07 -0500
Received: from mx1.apinc.org ([88.191.250.15] helo=smtp.apinc.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <jean-christophe.haessig@dianosis.org>)
	id 1JDqYB-0001tD-IC
	for grub-devel@gnu.org; Sat, 12 Jan 2008 19:18:08 -0500
Received: from astrasbourg-251-1-54-106.w82-126.abo.wanadoo.fr
	([82.126.140.106] helo=[192.168.1.10])
	by smtp.apinc.org with esmtpsa (TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <jean-christophe.haessig@dianosis.org>)
	id 1JDqRe-0004pq-Eo
	for grub-devel@gnu.org; Sun, 13 Jan 2008 01:11:25 +0100
From: Jean-Christophe Haessig <jean-christophe.haessig@dianosis.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080112232628.GA21256@thorin>
References: <1200146498.2903.13.camel@sycorax> <20080112150447.GA412@thorin>
	<20080112151203.GA751@thorin> <1200173383.2930.14.camel@sycorax>
	<20080112232628.GA21256@thorin>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-ma4V43pVVRUNQiMjHSk7"
Date: Sun, 13 Jan 2008 01:12:42 +0100
Message-Id: <1200183163.2930.21.camel@sycorax>
Mime-Version: 1.0
X-Mailer: Evolution 2.10.3 
X-Scan-Signature: 15e453e5bdc9aade4c72e626fb3019ee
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
X-List-Received-Date: Sun, 13 Jan 2008 00:18:10 -0000


--=-ma4V43pVVRUNQiMjHSk7
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Le dimanche 13 janvier 2008 =C3=A0 00:26 +0100, Robert Millan a =C3=A9crit =
:

> Try re-running grub-setup with verbose flag on, and see what it prints.

orion:/test/grub2# /usr/local/sbin/grub-setup --verbose '(hd1)'
grub-setup: info: prefix =3D /grub
grub-setup: info: changing current directory to /dev/mapper
grub-setup: info: getting the size of /boot/grub/boot.img
grub-setup: info: reading /boot/grub/boot.img
grub-setup: info: getting the size of /boot/grub/boot.img
grub-setup: info: getting the size of /boot/grub/core.img
grub-setup: info: reading /boot/grub/core.img
grub-setup: info: getting the size of /boot/grub/core.img
grub-setup: info: the size of hd1 is 40088160
grub-setup: info: setting the root device to `vg0-boot'
grub-setup: info: opening the device `/dev/hdc'
grub-setup: info: will embed the core image into after the MBR
grub-setup: info: dos partition is -2, bsd partition is -2, prefix is
(vg0-boot)/grub
grub-setup: info: opening the device `/dev/hdc'
grub-setup: info: opening the device `/dev/hdc'
grub-setup: info: opening the device `/dev/hdc'
grub-setup: info: opening the device `/dev/hdc'

What is this stuff about dos and bsd partitions ? There are no dos nor
bsd partitions on that disk.
Grub-setup states that it "will embed the core image into after the
MBR", which I believe is bad, since the lvm data is here.

Thanks,
JC

--=20
AVIS : Falsifier le contenu et usurper l'identit=C3=A9 des auteurs des cour=
riers
=C3=A9lectroniques =C3=A9tant simplissime, j'exhorte mes correspondants =C3=
=A0 utiliser un
logiciel de signature =C3=A9lectronique. Lire : http://openpgp.vie-privee.o=
rg/

--=-ma4V43pVVRUNQiMjHSk7
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Ceci est une partie de message
	=?ISO-8859-1?Q?num=E9riquement?= =?ISO-8859-1?Q?_sign=E9e?=

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQBHiVd6v04Nz8dVki8RAnrkAKDZIjAcFsOruq2waxU4zkotGyxMxgCgxaGr
ls7bLfyOjkN7+NsOCKqrIfM=
=ZCkJ
-----END PGP SIGNATURE-----

--=-ma4V43pVVRUNQiMjHSk7--



