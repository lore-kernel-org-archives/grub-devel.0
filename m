Received: from list by monty-python.gnu.org with archive (Exim 4.34)
	id 1BRqfz-0002Z2-Dg
	for mharc-grub-devel@gnu.org; Sun, 23 May 2004 06:57:55 -0400
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.34)
	id 1BRqfw-0002YM-8O
	for grub-devel@gnu.org; Sun, 23 May 2004 06:57:52 -0400
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.34)
	id 1BRqWi-0001LW-CO
	for grub-devel@gnu.org; Sun, 23 May 2004 06:48:52 -0400
Received: from [199.232.41.8] (helo=mx20.gnu.org)
	by monty-python.gnu.org with esmtp (TLSv1:DES-CBC3-SHA:168)
	(Exim 4.34) id 1BRium-0003lL-4c
	for grub-devel@gnu.org; Sat, 22 May 2004 22:40:40 -0400
Received: from [129.11.144.2] (helo=csunb0.leeds.ac.uk)
	by mx20.gnu.org with esmtp (Exim 4.34) id 1BRYqt-0000Qv-8X
	for grub-devel@gnu.org; Sat, 22 May 2004 11:56:03 -0400
Received: from csunix.leeds.ac.uk (cserv1.leeds.ac.uk [129.11.144.20]) by
	csunb0.leeds.ac.uk (8.9.3/8.6.12) with ESMTP id QAA20315 for
	<grub-devel@gnu.org>; Sat, 22 May 2004 16:22:16 +0100 (BST)
Received: from cslin-gps.csunix.comp.leeds.ac.uk (cslin-gps.csunix.comp
	[129.11.144.9]) by csunix.leeds.ac.uk (8.12.2/) with ESMTP id
	i4MFMGX4026032 for <grub-devel@gnu.org>;
	Sat, 22 May 2004 16:22:16 +0100 (BST)
Received: from localhost (localhost [[UNIX: localhost]])
	by cslin-gps.csunix.comp.leeds.ac.uk (8.12.8/8.11.2) id i4MFMFXE032645
	for grub-devel@gnu.org; Sat, 22 May 2004 16:22:15 +0100
From: Timothy Baldwin <T.E.Baldwin99@members.leeds.ac.uk>
To: grub-devel@gnu.org
Date: Sat, 22 May 2004 16:22:12 +0100
User-Agent: KMail/1.6.2
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature";
	micalg=pgp-sha1; boundary="Boundary-02=_kA3rAHqBG3SbQMh";
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
Message-Id: <200405221622.12594.T.E.Baldwin99@members.leeds.ac.uk>
Subject: Fix for rescue mode crashes
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://mail.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 23 May 2004 10:57:53 -0000


--Boundary-02=_kA3rAHqBG3SbQMh
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline


Rescue mode crashes when a null string is entered (only sometimes on bochs)=
=2E=20
Here is a patch to fix it:

Index: kern/rescue.c
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
RCS file: /cvsroot/grub/grub2/kern/rescue.c,v
retrieving revision 1.8
diff -u -r1.8 rescue.c
=2D-- kern/rescue.c       4 Apr 2004 13:46:02 -0000       1.8
+++ kern/rescue.c       21 May 2004 09:28:32 -0000
@@ -676,12 +676,12 @@
       /* Get a command line.  */
       grub_rescue_get_command_line ("grub rescue> ");

=2D      if (grub_split_cmdline (line, getline, &n, &args))
+      if (grub_split_cmdline (line, getline, &n, &args) || n < 0)
        continue;


=2D-=20
Member AFFS, WYLUG, SWP (UK), ANL, RESPECT, Leeds SA, Leeds Anti-war coalit=
ion
No to software patents!    No to DRM/EUCD - hands off our computers!











--Boundary-02=_kA3rAHqBG3SbQMh
Content-Type: application/pgp-signature
Content-Description: signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.4 (GNU/Linux)

iD8DBQBAr3AkjXSPyZ9/z+QRAkCiAJ0SyUHviQkosOBbYUouknavFK+GcQCeJ1zU
ZpBhiZEBLay6NtXqUXy46oU=
=N4RM
-----END PGP SIGNATURE-----

--Boundary-02=_kA3rAHqBG3SbQMh--


