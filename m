Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EdErZ-0004Ex-Uz
	for mharc-grub-devel@gnu.org; Fri, 18 Nov 2005 17:37:46 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EdErY-0004ET-7G
	for grub-devel@gnu.org; Fri, 18 Nov 2005 17:37:44 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EdErW-0004Dw-KY
	for grub-devel@gnu.org; Fri, 18 Nov 2005 17:37:43 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EdErW-0004Dt-Hp
	for grub-devel@gnu.org; Fri, 18 Nov 2005 17:37:42 -0500
Received: from [194.106.33.237] (helo=outmail.freedom2surf.net)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1EdErW-00022H-I5
	for grub-devel@gnu.org; Fri, 18 Nov 2005 17:37:42 -0500
Received: from bfg.majoroak.f2s.com (i-195-137-1-136.freedom2surf.net
	[195.137.1.136])
	by outmail.freedom2surf.net (8.12.10/8.12.10) with ESMTP id
	jAIMbcci013406
	(version=TLSv1/SSLv3 cipher=AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Fri, 18 Nov 2005 22:37:40 GMT
Received: from tim by bfg.majoroak.f2s.com with local (Exim 4.54)
	id 1EdErR-0008Ka-Dd
	for grub-devel@gnu.org; Fri, 18 Nov 2005 22:37:37 +0000
Received: by bfg.majoroak.f2s.com (tmda-sendmail, from uid 8897);
	Fri, 18 Nov 2005 22:37:37 +0000 (GMT)
To: grub-devel@gnu.org
Date: Fri, 18 Nov 2005 22:37:17 +0000
User-Agent: KMail/1.8.2
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart5200904.ycZhteE7Ff";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200511182237.33441.T.E.Baldwin99@members.leeds.ac.uk>
From: Timothy Baldwin <tim.lists@majoroak.f2s.com>
X-Delivery-Agent: TMDA/1.0.3 (Seattle Slew)
Subject: RISC OS rescue mode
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
X-List-Received-Date: Fri, 18 Nov 2005 22:37:44 -0000

--nextPart5200904.ycZhteE7Ff
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Here is the first patch for the RISC OS port.

2005-08-29  Timothy Baldwin <T.E.Baldwin99@members.leeds.ac.uk>
	* boot/arm/RISC_OS/!Run,feb: New file.
	* kern/arm/aif_header.lds: Likewise.
	* kern/arm/aif_header.S: Likewise.
	* kern/arm/dl.c: Likewise.
	* kern/arm/RISC_OS/init.c: Likewise.
	* kern/arm/RISC_OS/misc.c: Likewise.
	* kern/arm/RISC_OS/startup.S: Likewise.
	* normal/arm/setjmp.S: Likewise.
	* include/grub/arm/libgcc.h: Likewise.
	* include/grub/arm/RISC_OS/console.h: Likewise.
	* include/grub/arm/RISC_OS/misc.h: Likewise.
	* include/grub/arm/RISC_OS/swis.h: Likewise.
	* include/grub/arm/RISC_OS/time.h: Likewise.
	* include/grub/arm/setjmp.h: Likewise.
	* conf/arm-RISC_OS.rmk: Likewise.

	* include/grub/misc.h (grub_align): New macro.
	(memset): New prototype.

	* Makefile.in (RMKFILES): Add arm-RISC_OS.rmk and common.rmk to list.

	* configure.ac: Add tests for ARM and -std=3Dgnu99 gcc option.


=2D-=20
Member AFFS, WYLUG, SWP (UK), UAF, RESPECT, StWC
No to software patents!    Victory to the iraqi resistance!

--nextPart5200904.ycZhteE7Ff
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.2 (GNU/Linux)

iD8DBQBDfletjXSPyZ9/z+QRAkrRAJ93//yQwYosEoCbK+rASNXtSYbQ2QCgwEpj
0qR6eyPtdixgisB4BFzZKMA=
=T0kE
-----END PGP SIGNATURE-----

--nextPart5200904.ycZhteE7Ff--


