Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JE1wt-0006Bs-UN
	for mharc-grub-devel@gnu.org; Sun, 13 Jan 2008 07:28:24 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JE1wr-0006Bn-OC
	for grub-devel@gnu.org; Sun, 13 Jan 2008 07:28:21 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JE1wq-0006BY-6e
	for grub-devel@gnu.org; Sun, 13 Jan 2008 07:28:21 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JE1wq-0006BV-1o
	for grub-devel@gnu.org; Sun, 13 Jan 2008 07:28:20 -0500
Received: from mx1.apinc.org ([88.191.250.15] helo=smtp.apinc.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <jean-christophe.haessig@dianosis.org>)
	id 1JE1wp-0005MQ-Ms
	for grub-devel@gnu.org; Sun, 13 Jan 2008 07:28:19 -0500
Received: from astrasbourg-251-1-109-191.w90-26.abo.wanadoo.fr
	([90.26.218.191] helo=[192.168.1.11])
	by smtp.apinc.org with esmtpsa (TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <jean-christophe.haessig@dianosis.org>)
	id 1JE1qm-00016q-SL
	for grub-devel@gnu.org; Sun, 13 Jan 2008 13:22:05 +0100
From: Jean-Christophe Haessig <jean-christophe.haessig@dianosis.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080113105746.GB22839@thorin>
References: <1200146498.2903.13.camel@sycorax> <20080112150447.GA412@thorin>
	<20080112151203.GA751@thorin> <1200173383.2930.14.camel@sycorax>
	<20080112232628.GA21256@thorin> <1200183163.2930.21.camel@sycorax>
	<20080113105746.GB22839@thorin>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-u36Qny/+VNgzPFtVtC6z"
Date: Sun, 13 Jan 2008 13:12:44 +0100
Message-Id: <1200226364.2893.15.camel@sycorax>
Mime-Version: 1.0
X-Mailer: Evolution 2.10.3 
X-Scan-Signature: c4ce8f7f57e5ffbef1d2084edd18e93a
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
X-List-Received-Date: Sun, 13 Jan 2008 12:28:22 -0000


--=-u36Qny/+VNgzPFtVtC6z
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Le dimanche 13 janvier 2008 =C3=A0 11:57 +0100, Robert Millan a =C3=A9crit =
:

> LVM doesn't reserve any space at the beginning of its partitions?  Most
> filesystems do.

I created a new empty volume group with an empty disk to do some=20
testing. The lvm label identifying physical disks can be put in
sector 0, 1, 2 or 3 (default 1). Grub needs the MBR and one sector
for its "boot image", so that's okay.
However, LVM metadata starts at block 5 and apparently spans all
the way down to the first logical volume, so there's no room
for the core image. Would it be possible to create a small LV at
the beginning of the disk and put the image there ?

--=20
AVIS : Falsifier le contenu et usurper l'identit=C3=A9 des auteurs des cour=
riers
=C3=A9lectroniques =C3=A9tant simplissime, j'exhorte mes correspondants =C3=
=A0 utiliser un
logiciel de signature =C3=A9lectronique. Lire : http://openpgp.vie-privee.o=
rg/

--=-u36Qny/+VNgzPFtVtC6z
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Ceci est une partie de message
	=?ISO-8859-1?Q?num=E9riquement?= =?ISO-8859-1?Q?_sign=E9e?=

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQBHigA8v04Nz8dVki8RAi6aAJ4tGEYlbazcdAP0U1Lj2wM8w9m+owCcCuC7
00BbvgjDD/We6fRa8zhnhNI=
=xAmr
-----END PGP SIGNATURE-----

--=-u36Qny/+VNgzPFtVtC6z--



