Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EbNJy-0004Lr-HG
	for mharc-grub-devel@gnu.org; Sun, 13 Nov 2005 14:15:22 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EbNJw-0004He-5S
	for grub-devel@gnu.org; Sun, 13 Nov 2005 14:15:20 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EbNJv-0004Gj-EQ
	for grub-devel@gnu.org; Sun, 13 Nov 2005 14:15:19 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EbNJv-0004GZ-6L
	for grub-devel@gnu.org; Sun, 13 Nov 2005 14:15:19 -0500
Received: from [194.106.33.237] (helo=outmail.freedom2surf.net)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1EbNJu-0008Il-Fp
	for grub-devel@gnu.org; Sun, 13 Nov 2005 14:15:18 -0500
Received: from bfg.majoroak.f2s.com (i-195-137-1-136.freedom2surf.net
	[195.137.1.136])
	by outmail.freedom2surf.net (8.12.10/8.12.10) with ESMTP id
	jADJFEci022271
	(version=TLSv1/SSLv3 cipher=AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Sun, 13 Nov 2005 19:15:16 GMT
Received: from tim by bfg.majoroak.f2s.com with local (Exim 4.54)
	id 1EbNJp-0006Gl-NC
	for grub-devel@gnu.org; Sun, 13 Nov 2005 19:15:13 +0000
Received: by bfg.majoroak.f2s.com (tmda-sendmail, from uid 8897);
	Sun, 13 Nov 2005 19:15:13 +0000 (GMT)
To: grub-devel@gnu.org
Date: Sun, 13 Nov 2005 19:15:11 +0000
User-Agent: KMail/1.8.2
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart19192525.1QhzG29zSW";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200511131915.12348.T.E.Baldwin99@members.leeds.ac.uk>
From: Timothy Baldwin <tim.lists@majoroak.f2s.com>
X-Delivery-Agent: TMDA/1.0.3 (Seattle Slew)
Subject: symbol.h fix for ARM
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
X-List-Received-Date: Sun, 13 Nov 2005 19:15:20 -0000

--nextPart19192525.1QhzG29zSW
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

In ARM GAS syntax "@" marks the start of comment, which breaks symbol.h. I =
choose
double quotes as a replacement as they can't be used to start comments.

2005-11-13  Timothy Baldwin  <T.E.Baldwin99@members.leeds.ac.uk>

        Fix symbol.h for ARM.

        * include/grub/symbol.h: (FUNCTION): Use double quotes
	instead of "@" which marks the start of a comment on ARM.
	(VARIABLE): Likewise.



diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x '*.rej' -x CVS grub2-split1/include/grub/symbol.h grub2-split2/inc=
lude/grub/symbol.h
=2D-- grub2-split1/include/grub/symbol.h	2004-04-04 14:46:00.000000000 +0100
+++ grub2-split2/include/grub/symbol.h	2005-10-22 20:25:44.000000000 +0100
@@ -29,8 +29,8 @@
 # define EXT_C(sym)	sym
 #endif
=20
=2D#define FUNCTION(x)	.globl EXT_C(x) ; .type EXT_C(x), @function ; EXT_C(=
x):
=2D#define VARIABLE(x)	.globl EXT_C(x) ; .type EXT_C(x), @object ; EXT_C(x):
+#define FUNCTION(x)	.globl EXT_C(x) ; .type EXT_C(x), "function" ; EXT_C(x=
):
+#define VARIABLE(x)	.globl EXT_C(x) ; .type EXT_C(x), "object" ; EXT_C(x):
=20
 /* Mark an exported symbol.  */
 #define EXPORT_FUNC(x)	x


=2D-=20
Member AFFS, WYLUG, SWP (UK), UAF, RESPECT, StWC
No to software patents!    Victory to the iraqi resistance!

--nextPart19192525.1QhzG29zSW
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.2 (GNU/Linux)

iD8DBQBDd5DAjXSPyZ9/z+QRAnJhAJ44uxs5mLzwYoXm4+PAID942pCzCwCg0dXm
zPlNVMUUvTpWbTcpgcQHGcs=
=KmCk
-----END PGP SIGNATURE-----

--nextPart19192525.1QhzG29zSW--


