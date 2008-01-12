Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JDoCH-00016U-Tm
	for mharc-grub-devel@gnu.org; Sat, 12 Jan 2008 16:47:21 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JDoCF-00011m-Hx
	for grub-devel@gnu.org; Sat, 12 Jan 2008 16:47:19 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JDoCD-0000y3-LQ
	for grub-devel@gnu.org; Sat, 12 Jan 2008 16:47:18 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JDoCD-0000xv-G1
	for grub-devel@gnu.org; Sat, 12 Jan 2008 16:47:17 -0500
Received: from mx1.apinc.org ([88.191.250.15] helo=smtp.apinc.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <jean-christophe.haessig@dianosis.org>)
	id 1JDoCD-0007PB-2A
	for grub-devel@gnu.org; Sat, 12 Jan 2008 16:47:17 -0500
Received: from astrasbourg-251-1-54-106.w82-126.abo.wanadoo.fr
	([82.126.140.106] helo=[192.168.1.10])
	by smtp.apinc.org with esmtpsa (TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <jean-christophe.haessig@dianosis.org>)
	id 1JDnu0-0002cl-3P
	for grub-devel@gnu.org; Sat, 12 Jan 2008 22:28:28 +0100
From: Jean-Christophe Haessig <jean-christophe.haessig@dianosis.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080112151203.GA751@thorin>
References: <1200146498.2903.13.camel@sycorax> <20080112150447.GA412@thorin>
	<20080112151203.GA751@thorin>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-3aTv5pzV6DeYb9IIeeYd"
Date: Sat, 12 Jan 2008 22:29:43 +0100
Message-Id: <1200173383.2930.14.camel@sycorax>
Mime-Version: 1.0
X-Mailer: Evolution 2.10.3 
X-Scan-Signature: 5163c3fe6d6fce19d9e680985d70f6fe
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
X-List-Received-Date: Sat, 12 Jan 2008 21:47:19 -0000


--=-3aTv5pzV6DeYb9IIeeYd
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Le samedi 12 janvier 2008 =C3=A0 16:12 +0100, Robert Millan a =C3=A9crit :

> Try latest CVS.

Done, but no success.

> You'll still have to add "pc" (or "gpt") module manually (--modules param=
eter).

These modules are for grub itself, right ? My problems seem to be
caused by the installer. I can boot my system from a GRUB floppy
by issuing the correct commands.
When I try to install GRUB on the hard disk, the installer writes in the
MBR (first block), the second block, and a number of subsequent blocks
(this seems to be the grub image). The LVM metadata is overwritten by=20
this. Isn't the installer supposed to detect where it can safely write ?

Thanks,
JC

--=20
AVIS : Falsifier le contenu et usurper l'identit=C3=A9 des auteurs des cour=
riers
=C3=A9lectroniques =C3=A9tant simplissime, j'exhorte mes correspondants =C3=
=A0 utiliser un
logiciel de signature =C3=A9lectronique. Lire : http://openpgp.vie-privee.o=
rg/

--=-3aTv5pzV6DeYb9IIeeYd
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Ceci est une partie de message
	=?ISO-8859-1?Q?num=E9riquement?= =?ISO-8859-1?Q?_sign=E9e?=

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQBHiTFHv04Nz8dVki8RAlVAAJsGnDhdjLy1RABEKWfWjrBVj9zyagCggBuq
MdbAGOf6FW/r/lCiTb4wwzs=
=XXs6
-----END PGP SIGNATURE-----

--=-3aTv5pzV6DeYb9IIeeYd--



