Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1czQrO-0007Tl-L2
	for mharc-grub-devel@gnu.org; Sat, 15 Apr 2017 12:47:42 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33190)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <paulepanter@users.sourceforge.net>)
	id 1czQrL-0007TP-Sq
	for grub-devel@gnu.org; Sat, 15 Apr 2017 12:47:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <paulepanter@users.sourceforge.net>)
	id 1czQrK-0006Da-St
	for grub-devel@gnu.org; Sat, 15 Apr 2017 12:47:39 -0400
Received: from mail.gw90.de ([2a01:4f8:100:7463::3]:46942)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <paulepanter@users.sourceforge.net>)
	id 1czQrK-0006CU-Ly
	for grub-devel@gnu.org; Sat, 15 Apr 2017 12:47:38 -0400
Received: from [2a02:8109:8ac0:1c7f:5e33:e478:c88b:8ec4] (helo=mattotaupa)
	by mail.gw90.de with esmtpsa (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.84_2) (envelope-from <paulepanter@users.sourceforge.net>)
	id 1czQrH-0003VF-NH
	for grub-devel@gnu.org; Sat, 15 Apr 2017 16:47:35 +0000
Message-ID: <1492274848.2222.118.camel@users.sourceforge.net>
Subject: How to deal with `multiboot` and compressed files
From: Paul Menzel <paulepanter@users.sourceforge.net>
To: grub-devel@gnu.org
Date: Sat, 15 Apr 2017 18:47:28 +0200
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature"; 
	boundary="=-oxkD6aPNinklWSadyWK8"
X-Mailer: Evolution 3.22.6-1 
Mime-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a01:4f8:100:7463::3
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 15 Apr 2017 16:47:41 -0000


--=-oxkD6aPNinklWSadyWK8
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Dear GRUB folks,


The payloads for coreboot are normally LZMA compressed, as there is
only little room on a flash ROM chip. Vladimir adapted SeaBIOS so it=E2=80=
=99s
Multiboot compatible, so that SeaBIOS and the VGA Option can be easily
loaded from the hard disk, and not the flash ROM chip.

Trying to load such a compressed with the multiboot command=C2=B9, it does
abort with the message, that the Multiboot header cannot be found.

Is the the multiboot command supposed to be able to deal with
compressed files?

If not, could you please tell me, if there is a way to load such a
compressed file, and how?


Thanks,

Paul


=C2=B9 By the way, the command `multiboot` and `multiboot2` are not listed
in the overview of the GRUB manual [1].


[1] https://www.gnu.org/software/grub/manual/html_node/Command_002dline-and=
-menu-entry-commands.html#Command_002dline-and-menu-entry-commands
--=-oxkD6aPNinklWSadyWK8
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQQ8+w9d414FAVARIpk9fVorbA4dWAUCWPJOoQAKCRA9fVorbA4d
WHeSAJ9J0J3GR8MTr9Gjvn58kLcEJPcn0wCfdlLRJaNWtVC8yrNvYjih3lRC/mY=
=5Tr8
-----END PGP SIGNATURE-----

--=-oxkD6aPNinklWSadyWK8--


