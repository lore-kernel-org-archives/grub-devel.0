Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FTyQO-0004hi-K4
	for mharc-grub-devel@gnu.org; Thu, 13 Apr 2006 05:47:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FTyQM-0004e6-64
	for grub-devel@gnu.org; Thu, 13 Apr 2006 05:47:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FTyQL-0004cJ-4A
	for grub-devel@gnu.org; Thu, 13 Apr 2006 05:47:37 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FTyQK-0004c5-Qm
	for grub-devel@gnu.org; Thu, 13 Apr 2006 05:47:36 -0400
Received: from [217.158.120.143] (helo=mail.ukfsn.org)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FTyVc-0002Ur-GM
	for grub-devel@gnu.org; Thu, 13 Apr 2006 05:53:04 -0400
Received: from hardknott.home.whinlatter.ukfsn.org
	(84-45-213-194.no-dns-yet.enta.net [84.45.213.194])
	by mail.ukfsn.org (Postfix) with ESMTP id 2685EE6FCE
	for <grub-devel@gnu.org>; Thu, 13 Apr 2006 10:44:05 +0100 (BST)
Received: from rleigh by hardknott.home.whinlatter.ukfsn.org with local (Exim
	4.61) (envelope-from <rleigh@whinlatter.ukfsn.org>)
	id 1FTyQI-0001tj-Ta
	for grub-devel@gnu.org; Thu, 13 Apr 2006 10:47:34 +0100
From: Roger Leigh <rleigh@whinlatter.ukfsn.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87mzfaucv9.fsf@hardknott.home.whinlatter.ukfsn.org>
Date: Thu, 13 Apr 2006 10:47:32 +0100
In-Reply-To: <87mzfaucv9.fsf@hardknott.home.whinlatter.ukfsn.org> (Roger
	Leigh's message of "Tue, 28 Mar 2006 10:39:38 +0100")
Message-ID: <87lku9bydn.fsf@hardknott.home.whinlatter.ukfsn.org>
User-Agent: Gnus/5.110004 (No Gnus v0.4) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="==-=-=";
	micalg=pgp-sha1; protocol="application/pgp-signature"
Subject: Re: [patch] Distribute grub-install.in for powerpc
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
X-List-Received-Date: Thu, 13 Apr 2006 09:47:38 -0000

--==-=-=
Content-Type: multipart/mixed; boundary="=-=-="

--=-=-=
Content-Transfer-Encoding: quoted-printable

Roger Leigh <rleigh@whinlatter.ukfsn.org> writes:

> The attached patch distributes grub-install.in for powerpc.

The same patch plus a changelog entry is attached.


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
Content-Disposition: inline; filename=grub-distlist2.patch
Content-Transfer-Encoding: quoted-printable
Content-Description: Distribute grub-install for powerpc

? build
Index: ChangeLog
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
RCS file: /sources/grub/grub2/ChangeLog,v
retrieving revision 1.231
diff -u -r1.231 ChangeLog
=2D-- ChangeLog	2 Apr 2006 08:53:31 -0000	1.231
+++ ChangeLog	13 Apr 2006 09:46:34 -0000
@@ -1,3 +1,7 @@
+2006-04-13  Roger Leigh  <rleigh@whinlatter.ukfsn.org>
+
+	* DISTLIST: Distribute util/powerpc/ieee1275/grub-install.in.
+
 2006-04-02  Yoshinori K. Okuji  <okuji@enbug.org>
=20
 	* configure.ac: Add support for EFI. Fix the typo
Index: DISTLIST
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
RCS file: /sources/grub/grub2/DISTLIST,v
retrieving revision 1.25
diff -u -r1.25 DISTLIST
=2D-- DISTLIST	31 Mar 2006 14:26:33 -0000	1.25
+++ DISTLIST	13 Apr 2006 09:46:34 -0000
@@ -233,6 +233,7 @@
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
Version: GnuPG v1.4.3 (GNU/Linux)

iD8DBQBEPh42VcFcaSW/uEgRAselAJ4lbG29Y2EKcajzRd8QuPB29hjMRwCfbOz3
SpjFYvDCriLRnBsWfRsO0AY=
=V3S7
-----END PGP SIGNATURE-----
--==-=-=--


