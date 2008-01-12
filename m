Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JDhDn-0001fj-Tf
	for mharc-grub-devel@gnu.org; Sat, 12 Jan 2008 09:20:27 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JDhDl-0001cs-NE
	for grub-devel@gnu.org; Sat, 12 Jan 2008 09:20:25 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JDhDk-0001bE-Hd
	for grub-devel@gnu.org; Sat, 12 Jan 2008 09:20:25 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JDhDk-0001av-Bi
	for grub-devel@gnu.org; Sat, 12 Jan 2008 09:20:24 -0500
Received: from mx1.apinc.org ([88.191.250.15] helo=smtp.apinc.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <jean-christophe.haessig@dianosis.org>)
	id 1JDhDk-00047Y-3J
	for grub-devel@gnu.org; Sat, 12 Jan 2008 09:20:24 -0500
Received: from astrasbourg-251-1-54-106.w82-126.abo.wanadoo.fr
	([82.126.140.106] helo=[192.168.1.10])
	by smtp.apinc.org with esmtpsa (TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <jean-christophe.haessig@dianosis.org>)
	id 1JDguP-0002Ow-It
	for grub-devel@gnu.org; Sat, 12 Jan 2008 15:00:26 +0100
From: Jean-Christophe Haessig <jean-christophe.haessig@dianosis.org>
To: grub-devel@gnu.org
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-kbI4uxMrK9N8xaWXUhR5"
Date: Sat, 12 Jan 2008 15:01:38 +0100
Message-Id: <1200146498.2903.13.camel@sycorax>
Mime-Version: 1.0
X-Mailer: Evolution 2.10.3 
X-Scan-Signature: b87486e180888174078fd53573918075
X-auth-smtp-user: jean-christophe.haessig@dianosis.org 
X-abuse-contact: apinc-admins@apinc.org
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: (still ?) root on LVM problems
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
X-List-Received-Date: Sat, 12 Jan 2008 14:20:26 -0000


--=-kbI4uxMrK9N8xaWXUhR5
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi,

I had a peek at the ML lately and saw a few messages reporting some
success in using GRUB2 as a bootloader in a root-on-lvm setup.

I decided to give it a try, so I grabbed it from CVS, but unfortunately
it didn't work, just as in my previous tries :(

I can't get why but grub-setup insists on overwriting some important
blocks at the beginning of the disk, thus destroying the lvm metadata.
Hopefully, there was no harm, I'm used to it so I had backups.

Still, I'd like to understand why it doesn't work on my setup=E2=80=A6 Does
(as I understand) root-on-lvm mean everything-on-lvm including /boot ?
Could someone help me find what I do wrong ?

Thanks,
JC

--=20
AVIS : Falsifier le contenu et usurper l'identit=C3=A9 des auteurs des cour=
riers
=C3=A9lectroniques =C3=A9tant simplissime, j'exhorte mes correspondants =C3=
=A0 utiliser un
logiciel de signature =C3=A9lectronique. Lire : http://openpgp.vie-privee.o=
rg/

--=-kbI4uxMrK9N8xaWXUhR5
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Ceci est une partie de message
	=?ISO-8859-1?Q?num=E9riquement?= =?ISO-8859-1?Q?_sign=E9e?=

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQBHiMhCv04Nz8dVki8RAo1ZAJ9BMiKvHuvNhYDb/fo/GIQrf64ImACg5WZq
7/h9b0EJXbz5XUBTQa1Ij9g=
=1S3k
-----END PGP SIGNATURE-----

--=-kbI4uxMrK9N8xaWXUhR5--



