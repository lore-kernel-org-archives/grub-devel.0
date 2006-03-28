Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FOAfx-00032A-GY
	for mharc-grub-devel@gnu.org; Tue, 28 Mar 2006 04:39:45 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FOAfv-000318-O2
	for grub-devel@gnu.org; Tue, 28 Mar 2006 04:39:43 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FOAfu-000309-Qt
	for grub-devel@gnu.org; Tue, 28 Mar 2006 04:39:43 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FOAfu-0002zz-HZ
	for grub-devel@gnu.org; Tue, 28 Mar 2006 04:39:42 -0500
Received: from [217.158.120.143] (helo=mail.ukfsn.org)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FOAhb-0000I7-K4
	for grub-devel@gnu.org; Tue, 28 Mar 2006 04:41:27 -0500
Received: from hardknott.home.whinlatter.ukfsn.org
	(84-45-213-194.no-dns-yet.enta.net [84.45.213.194])
	by mail.ukfsn.org (Postfix) with ESMTP id A868DE7168
	for <grub-devel@gnu.org>; Tue, 28 Mar 2006 10:37:49 +0100 (BST)
Received: from rleigh by hardknott.home.whinlatter.ukfsn.org with local (Exim
	4.60) (envelope-from <rleigh@whinlatter.ukfsn.org>)
	id 1FOAfs-0003JR-FG
	for grub-devel@gnu.org; Tue, 28 Mar 2006 10:39:40 +0100
From: Roger Leigh <rleigh@whinlatter.ukfsn.org>
To: grub-devel@gnu.org
Date: Tue, 28 Mar 2006 10:39:38 +0100
Message-ID: <87mzfaucv9.fsf@hardknott.home.whinlatter.ukfsn.org>
User-Agent: Gnus/5.110004 (No Gnus v0.4) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="==-=-=";
	micalg=pgp-sha1; protocol="application/pgp-signature"
Subject: [patch] Distribute grub-install.in for powerpc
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
X-List-Received-Date: Tue, 28 Mar 2006 09:39:44 -0000

--==-=-=
Content-Type: multipart/mixed; boundary="=-=-="

--=-=-=
Content-Transfer-Encoding: quoted-printable

The attached patch distributes grub-install.in for powerpc.

 DISTLIST |    1 +
 1 file changed, 1 insertion(+)


Regards,
Roger

=2D-=20
Roger Leigh
                Printing on GNU/Linux?  http://gutenprint.sourceforge.net/
                Debian GNU/Linux        http://www.debian.org/
                GPG Public Key: 0x25BFB848.  Please sign and encrypt your m=
ail.

--=-=-=
Content-Type: text/x-patch
Content-Disposition: inline; filename=grub-distlist.patch
Content-Description: Distribute grub-install.in

Index: DISTLIST
===================================================================
RCS file: /sources/grub/grub2/DISTLIST,v
retrieving revision 1.24
diff -u -r1.24 DISTLIST
--- DISTLIST	14 Mar 2006 19:08:33 -0000	1.24
+++ DISTLIST	28 Mar 2006 09:38:29 -0000
@@ -231,6 +231,7 @@
 util/i386/pc/grub-probefs.c
 util/i386/pc/grub-setup.c
 util/i386/pc/misc.c
+util/powerpc/ieee1275/grub-install.in
 util/powerpc/ieee1275/grub-mkimage.c
 util/powerpc/ieee1275/misc.c
 video/video.c

--=-=-=--

--==-=-=
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.2.2 (GNU/Linux)

iD8DBQBEKQRcVcFcaSW/uEgRAvHeAJ9v92vcifDYPe6e8ewUL5//J4CgVwCgkkqz
Naun7UCSK1qy6D7NbAyEE60=
=gPbb
-----END PGP SIGNATURE-----
--==-=-=--


