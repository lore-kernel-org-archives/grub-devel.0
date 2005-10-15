Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EQv7j-0003Hl-3u
	for mharc-grub-devel@gnu.org; Sat, 15 Oct 2005 19:07:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EQv7a-0003Fc-En
	for grub-devel@gnu.org; Sat, 15 Oct 2005 19:07:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EQv7X-0003F9-QK
	for grub-devel@gnu.org; Sat, 15 Oct 2005 19:07:21 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EQv7X-0003Eu-9c
	for grub-devel@gnu.org; Sat, 15 Oct 2005 19:07:19 -0400
Received: from [194.106.33.237] (helo=outmail.freedom2surf.net)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1EQv7W-0004XQ-VG
	for grub-devel@gnu.org; Sat, 15 Oct 2005 19:07:19 -0400
Received: from bfg.majoroak.f2s.com (i-195-137-1-136.freedom2surf.net
	[195.137.1.136])
	by outmail.freedom2surf.net (8.12.10/8.12.10) with ESMTP id
	j9FN7Gci000475
	(version=TLSv1/SSLv3 cipher=AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Sun, 16 Oct 2005 00:07:17 +0100
Received: from tim by bfg.majoroak.f2s.com with local (Exim 4.54)
	id 1EQv7T-0000h5-9h
	for grub-devel@gnu.org; Sun, 16 Oct 2005 00:07:15 +0100
Received: by bfg.majoroak.f2s.com (tmda-sendmail, from uid 8897);
	Sun, 16 Oct 2005 00:07:15 +0100 (BST)
To: grub-devel@gnu.org
Date: Sun, 16 Oct 2005 00:07:14 +0100
User-Agent: KMail/1.8.2
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart4347368.XMW1GZv5j8";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200510160007.14436.T.E.Baldwin99@members.leeds.ac.uk>
From: Timothy Baldwin <tim.lists@majoroak.f2s.com>
X-Delivery-Agent: TMDA/1.0.3 (Seattle Slew)
Subject: ARM alignment fixes and Linux loader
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
X-List-Received-Date: Sat, 15 Oct 2005 23:07:23 -0000

--nextPart4347368.XMW1GZv5j8
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

=46irst, unlike other ARM assemblers I've seen, GNU AS does not align secti=
ons=20
to a 4 byte boundary by default. IMHO it should.

This is fixed for grub2-patch3.diff (RISC OS core) by:
http://www.majoroak.f2s.com/tim/grub/patches/grub2-patch7.diff.gz

And for grub2-patch6.diff (Address space abstraction) by:
http://www.majoroak.f2s.com/tim/grub/patches/grub2-patch8.diff.gz

Second, I have cleaned up the Linux/ARM loader and added support for 1Kbyte=
=20
pages. I have successfully tested it on ARM610 and StrongARM processors, wi=
th=20
RISC OS 3.7. Stuart Winter confirms the Linux/ARM loader works with RISC OS=
=20
4.02 on a StrongARM. Both systems are RiscPCs. Mininum Linux version:=20
2.4.18-rmk6 or 2.5.17.

http://www.majoroak.f2s.com/tim/grub/patches/grub2-patch10.diff.gz

Please note this contains a Linux kernel header file licensed under GNU GPL=
=20
version 2 only. I suggest we ask Russell King nicely to change the licence.


=2D-=20
Member AFFS, WYLUG, SWP (UK), UAF, RESPECT, StWC
No to software patents!    Victory to the iraqi resistance!

--nextPart4347368.XMW1GZv5j8
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.2 (GNU/Linux)

iD8DBQBDUYuijXSPyZ9/z+QRAlLaAKDee2u3aKFognsJKFgQwr4XX+nDGACePvOM
PKF6bzoNt5q0xb78YTXTrxc=
=0gVq
-----END PGP SIGNATURE-----

--nextPart4347368.XMW1GZv5j8--


