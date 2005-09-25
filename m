Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EJWXu-0001mY-SU
	for mharc-grub-devel@gnu.org; Sun, 25 Sep 2005 09:27:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EJWXr-0001kb-Eb
	for grub-devel@gnu.org; Sun, 25 Sep 2005 09:27:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EJWVW-0000n9-4t
	for grub-devel@gnu.org; Sun, 25 Sep 2005 09:25:32 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EJWU8-0007xR-0d
	for grub-devel@gnu.org; Sun, 25 Sep 2005 09:24:04 -0400
Received: from [194.106.33.237] (helo=outmail.freedom2surf.net)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1EJWU7-0000rg-Je
	for grub-devel@gnu.org; Sun, 25 Sep 2005 09:24:03 -0400
Received: from bfg.majoroak.f2s.com (i-195-137-1-136.freedom2surf.net
	[195.137.1.136])
	by outmail.freedom2surf.net (8.12.10/8.12.10) with ESMTP id
	j8PDO0ci009113
	(version=TLSv1/SSLv3 cipher=AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Sun, 25 Sep 2005 14:24:02 +0100
Received: from tim by bfg.majoroak.f2s.com with local (Exim 4.52)
	id 1EJWU3-00088b-Ge
	for grub-devel@gnu.org; Sun, 25 Sep 2005 14:23:59 +0100
Received: by bfg.majoroak.f2s.com (tmda-sendmail, from uid 8897);
	Sun, 25 Sep 2005 14:23:59 +0100 (BST)
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sun, 25 Sep 2005 14:23:57 +0100
User-Agent: KMail/1.8.2
References: <200509101559.06885.T.E.Baldwin99@members.leeds.ac.uk>
	<87br2mlb09.fsf@student.han.nl>
	<200509242234.26330.T.E.Baldwin99@members.leeds.ac.uk>
In-Reply-To: <200509242234.26330.T.E.Baldwin99@members.leeds.ac.uk>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart3678775.JscOGtdXhz";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200509251423.57877.T.E.Baldwin99@members.leeds.ac.uk>
From: Timothy Baldwin <tim.lists@majoroak.f2s.com>
X-Delivery-Agent: TMDA/1.0.3 (Seattle Slew)
Subject: Re: I'm back (RISC OS port)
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
X-List-Received-Date: Sun, 25 Sep 2005 13:27:56 -0000

--nextPart3678775.JscOGtdXhz
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Another bug fix, this time it wasn't working with old, APCS26 only, version=
s=20
of the C Library, due to checking for the wrong error number.

diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x CVS grub2-submitted/kern/arm/RISC_OS/startup.S grub2-arm/kern/arm/=
RISC_OS/startup.S
=2D-- grub2-submitted/kern/arm/RISC_OS/startup.S	2005-09-24 21:13:31.000000=
000 +0100
+++ grub2-arm/kern/arm/RISC_OS/startup.S	2005-09-25 11:01:22.000000000 +0100
@@ -83,13 +83,13 @@ grub_arm_startup:
 	swi	X(SharedCLibrary_LibInitAPCS_32)
 	bvc	1f @ Branch if no error
 =09
=2D	@ If error was "No Such SWI" and we are in 26-bit PC mode try APCS R,
=2D	@ otherwise raise error.
+	@ If error was "SWI value out of range for module SharedCLibrary"
+	@ and we are in 26-bit PC mode try APCS R, otherwise raise error.
 	teq	pc, pc
 	swieq	OS_GenerateError
 	ldr	r14, [r0]
=2D	eor	r14, r14, #ERROR_NO_SUCH_SWI & 0xff00
=2D	teq	r14, #ERROR_NO_SUCH_SWI & 0x00ff
+	ldr	r13, =3D0x800E85
+	teq	r14, r13
 	swine	OS_GenerateError
 	adr	r0, stubs
 	swi	SharedCLibrary_LibInitAPCS_R


=2D-=20
Member AFFS, WYLUG, SWP (UK), UAF, RESPECT, StWC
No to software patents!    Victory to the iraqi resistance!

--nextPart3678775.JscOGtdXhz
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (GNU/Linux)

iD8DBQBDNqTtjXSPyZ9/z+QRAhuQAJ0djjS4SDzKD6K5I1ijenTb6G2QPwCeIbQZ
gxCoSto7kj9ckBo0UHS7nCY=
=tB8t
-----END PGP SIGNATURE-----

--nextPart3678775.JscOGtdXhz--


