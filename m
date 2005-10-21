Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ET5Fm-0003U0-BZ
	for mharc-grub-devel@gnu.org; Fri, 21 Oct 2005 18:20:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ET5Fk-0003TT-6v
	for grub-devel@gnu.org; Fri, 21 Oct 2005 18:20:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ET5Fi-0003Sq-9k
	for grub-devel@gnu.org; Fri, 21 Oct 2005 18:20:43 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ET5Fi-0003Sl-4o
	for grub-devel@gnu.org; Fri, 21 Oct 2005 18:20:42 -0400
Received: from [194.106.33.237] (helo=outmail.freedom2surf.net)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1ET5Fg-0005fh-Tt
	for grub-devel@gnu.org; Fri, 21 Oct 2005 18:20:41 -0400
Received: from bfg.majoroak.f2s.com (i-195-137-1-136.freedom2surf.net
	[195.137.1.136])
	by outmail.freedom2surf.net (8.12.10/8.12.10) with ESMTP id
	j9LMKaci014969
	(version=TLSv1/SSLv3 cipher=AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Fri, 21 Oct 2005 23:20:37 +0100
Received: from tim by bfg.majoroak.f2s.com with local (Exim 4.54)
	id 1ET5Fa-0000H1-Ke
	for grub-devel@gnu.org; Fri, 21 Oct 2005 23:20:34 +0100
Received: by bfg.majoroak.f2s.com (tmda-sendmail, from uid 8897);
	Fri, 21 Oct 2005 23:20:34 +0100 (BST)
To: grub-devel@gnu.org
Date: Fri, 21 Oct 2005 23:20:24 +0100
User-Agent: KMail/1.8.2
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart3242496.tevtWfdNtG";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200510212320.31578.T.E.Baldwin99@members.leeds.ac.uk>
From: Timothy Baldwin <tim.lists@majoroak.f2s.com>
X-Delivery-Agent: TMDA/1.0.3 (Seattle Slew)
Subject: ls and grub_vsprintf bug fixes.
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
X-List-Received-Date: Fri, 21 Oct 2005 22:20:44 -0000

--nextPart3242496.tevtWfdNtG
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline


Normal mode ls leaks disk handles because it doesn't close files properly.
grub_vsprintf doesn't terminate a string it passes to grub_strtoul.

=46ixes below:

2005-10-21  Timothy Baldwin  <T.E.Baldwin99@members.leeds.ac.uk>

	* commands/ls.c (grub_ls_list_files) <long format>:
	Close file with grub_file_close.

	* kern/misc.c (grub_vsprintf) <Read formatting parameters>:
	Terminate S.


diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x=20
'*.orig' -x CVS grub2-submitted/commands/ls.c grub2-arm/commands/ls.c
=2D-- grub2-submitted/commands/ls.c	2005-08-20 08:27:40.000000000 +0100
+++ grub2-arm/commands/ls.c	2005-10-21 22:14:35.000000000 +0100
@@ -130,7 +130,7 @@ grub_ls_list_files (char *dirname, int l
 		grub_printf ("%-12d", file->size);
 	     =20
 	    }
=2D	  (fs->close) (file);
+	  grub_file_close (file);
       	}
       else
 	grub_printf ("%-12s", "DIR");
diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x=20
'*.orig' -x CVS grub2-submitted/kern/misc.c grub2-arm/kern/misc.c
=2D-- grub2-submitted/kern/misc.c	2005-08-21 07:46:28.000000000 +0100
+++ grub2-arm/kern/misc.c	2005-10-21 19:21:46.000000000 +0100
@@ -577,8 +577,9 @@ grub_vsprintf (char *str, const char *fm
=20
 	  if (p > fmt)
 	    {
=2D	      char s[p - fmt];
+	      char s[p - fmt + 1];
 	      grub_strncpy (s, fmt, p - fmt);
+	      s[p - fmt] =3D 0;
 	      if (s[0] =3D=3D '0')
 		zerofill =3D '0';
 	      format1 =3D grub_strtoul (s, 0, 10);


=2D-=20
Member AFFS, WYLUG, SWP (UK), UAF, RESPECT, StWC
No to software patents!    Victory to the iraqi resistance!

--nextPart3242496.tevtWfdNtG
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.2 (GNU/Linux)

iD8DBQBDWWmvjXSPyZ9/z+QRAgU/AJ0ckKRa7Y5lddKGxjkiq44WYnQmbQCg4FxL
ZvdGRCToFNPLIUt+0xENa3w=
=1yIW
-----END PGP SIGNATURE-----

--nextPart3242496.tevtWfdNtG--


