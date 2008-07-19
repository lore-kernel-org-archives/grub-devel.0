Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KKWbu-0001jf-C2
	for mharc-grub-devel@gnu.org; Sun, 20 Jul 2008 06:57:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KKWbr-0001gq-FU
	for grub-devel@gnu.org; Sun, 20 Jul 2008 06:57:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KKWbp-0001eZ-Lt
	for grub-devel@gnu.org; Sun, 20 Jul 2008 06:57:46 -0400
Received: from [199.232.76.173] (port=55967 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KKWbp-0001eP-Iv
	for grub-devel@gnu.org; Sun, 20 Jul 2008 06:57:45 -0400
Received: from mx1.apinc.org ([88.191.250.15]:38989 helo=smtp.apinc.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <jean-christophe.haessig@dianosis.org>)
	id 1KKWbp-0000VU-6j
	for grub-devel@gnu.org; Sun, 20 Jul 2008 06:57:45 -0400
Received: from mei67-1-81-56-34-227.fbx.proxad.net ([81.56.34.227]
	helo=[192.168.0.19])
	by smtp.apinc.org with esmtpsa (TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <jean-christophe.haessig@dianosis.org>)
	id 1KKWaL-0006I2-1f
	for grub-devel@gnu.org; Sun, 20 Jul 2008 12:56:13 +0200
From: Jean-Christophe Haessig <jean-christophe.haessig@dianosis.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-KvjUe0fPrqwhHZvoHR5f"
Date: Sat, 19 Jul 2008 19:24:51 +0200
Message-Id: <1216488291.23098.37.camel@sycorax>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
X-Scan-Signature: 404b506617e5f4e23003b7ee32396490
X-auth-smtp-user: jean-christophe.haessig@dianosis.org 
X-abuse-contact: apinc-admins@apinc.org
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Putting core.img anywhere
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
X-List-Received-Date: Sun, 20 Jul 2008 10:57:48 -0000


--=-KvjUe0fPrqwhHZvoHR5f
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable

Hi,

I have an unusual LVM setup where GRUB cannot be installed (see last
Threads on LVM) because there is no room for core.img.

The only place where boot data can be put is on a logical volume, but
the bootsector (one of diskboot.S or boot.S, I assume) isn't smart
enough to understand LVM or filesystems.

However, I can ensure that my /boot logical volume is not too far from
the beginning of the disk, and I thought about the following algorithm :

Every 512-byte chunk of core.img contains :
496 bytes  data
  2 bytes  magic value
  2 bytes  chunk number
  4 bytes  random integer
  4 bytes  random integer in next chunk
  4 bytes  on-disk sector where this chunk is located (serves as hint)

The boot sector is patched with the random integer found in the first
chunk, and the on-disk sector where it is located. On boot, this disk
sector is loaded and the boot sector code checks if the random integer
matches.
If yes, the disk sector and the expected random integer are updated with
the values found in the newly read block and the program proceeds with
the next block.
If the number doesn't match, the boot code scans the disk from sector 1
until it finds the sector having the correct random integer, expected
magic value and chunk number.

This algorithm should work, regardless from where core.img is stored. It
can even be on a filesystem, as long as file chunks match disk blocks
(which is the case for ext2, I think). Filesystems doing strange things
with files may not work, but usually they aren't used for /boot anyway.

I'm not used to assembly programming, but I'll give it a try. Which file
contains the bootcode I should edit ? boot.S or diskboot.S ? Any
comments ?

JC


--=-KvjUe0fPrqwhHZvoHR5f
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Ceci est une partie de message
	=?ISO-8859-1?Q?num=E9riquement?= =?ISO-8859-1?Q?_sign=E9e?=

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iEYEABECAAYFAkiCI14ACgkQv04Nz8dVki+pLwCghDXwwuRNbtXkkSzPTNlXrhpw
rPUAnjUqag/yI3lwuoVggX+jcP6KNBgJ
=YSak
-----END PGP SIGNATURE-----

--=-KvjUe0fPrqwhHZvoHR5f--



