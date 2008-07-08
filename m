Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KG5ba-0003y0-VC
	for mharc-grub-devel@gnu.org; Tue, 08 Jul 2008 01:19:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KG5bY-0003xJ-Aa
	for grub-devel@gnu.org; Tue, 08 Jul 2008 01:19:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KG5bV-0003wN-TD
	for grub-devel@gnu.org; Tue, 08 Jul 2008 01:19:07 -0400
Received: from [199.232.76.173] (port=33486 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KG5bV-0003wK-Pf
	for grub-devel@gnu.org; Tue, 08 Jul 2008 01:19:05 -0400
Received: from mx1.apinc.org ([88.191.250.15]:36556 helo=smtp.apinc.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <jean-christophe.haessig@dianosis.org>)
	id 1KG5bV-0002CN-Gu
	for grub-devel@gnu.org; Tue, 08 Jul 2008 01:19:05 -0400
Received: from mei67-1-81-56-34-227.fbx.proxad.net ([81.56.34.227]
	helo=[192.168.0.17])
	by smtp.apinc.org with esmtpsa (TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <jean-christophe.haessig@dianosis.org>)
	id 1KG5Yu-0000IS-K9
	for grub-devel@gnu.org; Tue, 08 Jul 2008 07:16:25 +0200
From: Jean-Christophe Haessig <jean-christophe.haessig@dianosis.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1215452765.18837.5.camel@dv>
References: <ca0f59980807070805y4230b97eiba833ee330c2cb7@mail.gmail.com>
	<ff9e3a9f234163f2d388c03bf7108457@192.168.3.3>
	<1215452765.18837.5.camel@dv>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-kfsj8KKzAxml1yGIPvwV"
Date: Tue, 08 Jul 2008 07:18:59 +0200
Message-Id: <1215494339.3238.164.camel@sycorax>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.2 
X-Scan-Signature: 9c071ed4f7a757796800ae9e0536c796
X-auth-smtp-user: jean-christophe.haessig@dianosis.org 
X-abuse-contact: apinc-admins@apinc.org
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: Still unable to install grub 2 on my lvm setup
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
X-List-Received-Date: Tue, 08 Jul 2008 05:19:08 -0000


--=-kfsj8KKzAxml1yGIPvwV
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Le lundi 07 juillet 2008 =C3=A0 13:46 -0400, Pavel Roskin a =C3=A9crit :

> If the first partition starts on cylinder 0 (which is the most common),
> it starts on head 1.  All space on head 0, cylinder 0 is available.  The
> maximal number on sectors per track is 63, and that's what is normally
> used (old drives may use less sectors).  The first sector is the MBR.
> That gives 62 sectors available to the bootloader, i.e. 31k.

Er... There are no partitions on my disks. I create them like this :

pvcreate /dev/hda

Since the whole disk is used for LVM and LVM is some kind of
partitioning scheme, I didn't find useful to make one big partition on
each disk.

JC

--=20
AVIS : Falsifier le contenu et usurper l'identit=C3=A9 des auteurs des cour=
riers
=C3=A9lectroniques =C3=A9tant simplissime, j'exhorte mes correspondants =C3=
=A0 utiliser un
logiciel de signature =C3=A9lectronique. Lire : http://openpgp.vie-privee.o=
rg/

--=-kfsj8KKzAxml1yGIPvwV
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Ceci est une partie de message
	=?ISO-8859-1?Q?num=E9riquement?= =?ISO-8859-1?Q?_sign=E9e?=

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQBIcvjCv04Nz8dVki8RAoiWAJ4rzggg7bWIm7Osfx9QrH69CaUKDgCgoCUi
7AQ7SFAFO0yRek/IbiEQxBo=
=QWl9
-----END PGP SIGNATURE-----

--=-kfsj8KKzAxml1yGIPvwV--



