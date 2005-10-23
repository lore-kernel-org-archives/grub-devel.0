Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ETdgw-0008A5-Qo
	for mharc-grub-devel@gnu.org; Sun, 23 Oct 2005 07:07:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ETdgv-00089G-6a
	for grub-devel@gnu.org; Sun, 23 Oct 2005 07:07:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ETdgf-00082X-43
	for grub-devel@gnu.org; Sun, 23 Oct 2005 07:07:04 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ETdge-00082A-Ib
	for grub-devel@gnu.org; Sun, 23 Oct 2005 07:06:48 -0400
Received: from [194.106.33.237] (helo=outmail.freedom2surf.net)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1ETdgd-0001bn-3a
	for grub-devel@gnu.org; Sun, 23 Oct 2005 07:06:47 -0400
Received: from bfg.majoroak.f2s.com (i-195-137-1-136.freedom2surf.net
	[195.137.1.136])
	by outmail.freedom2surf.net (8.12.10/8.12.10) with ESMTP id
	j9NB6aci005212
	(version=TLSv1/SSLv3 cipher=AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Sun, 23 Oct 2005 12:06:38 +0100
Received: from tim by bfg.majoroak.f2s.com with local (Exim 4.54)
	id 1ETdgR-0004HA-59
	for grub-devel@gnu.org; Sun, 23 Oct 2005 12:06:35 +0100
Received: by bfg.majoroak.f2s.com (tmda-sendmail, from uid 8897);
	Sun, 23 Oct 2005 12:06:34 +0100 (BST)
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sun, 23 Oct 2005 12:06:24 +0100
User-Agent: KMail/1.8.2
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart1960973.ZxbpYZpSx0";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200510231206.32374.T.E.Baldwin99@members.leeds.ac.uk>
From: Timothy Baldwin <tim.lists@majoroak.f2s.com>
X-Delivery-Agent: TMDA/1.0.3 (Seattle Slew)
Subject: Partitioned software RAID support (for testing grub-setup)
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
X-List-Received-Date: Sun, 23 Oct 2005 11:07:05 -0000

--nextPart1960973.ZxbpYZpSx0
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Here is support for partitioned software RAID devices for util/i386/pc/bios=
disk.c.
You can now try grub-setup/grub-install on a partitioned RAID array, then b=
oot
the result in an emulator.

A RAID array could consist of a single loop device.

Also linux_find_partition does not allocate enough memory to add the partit=
ion
number onto the end of real_dev.


2005-10-23  Timothy Baldwin  <T.E.Baldwin99@members.leeds.ac.uk>

        * util/i386/pc/biosdisk.c (util/i386/pc/biosdisk.c):
	Allocate enough memory for REAL_DEV.  Support partitioned software RAID.
	(get_os_disk): Support partitioned software RAID.


diff -purN -x '*.mk' -x '*~' -x autom4te.cache -x configure -x '.#*' -x '*.=
orig' -x '*.rej' -x CVS grub2-submitted/util/i386/pc/biosdisk.c grub2-arm/u=
til/i386/pc/biosdisk.c
=2D-- grub2-submitted/util/i386/pc/biosdisk.c	2005-10-22 21:18:37.000000000=
 +0100
+++ grub2-arm/util/i386/pc/biosdisk.c	2005-10-23 11:29:51.000000000 +0100
@@ -217,7 +217,8 @@ linux_find_partition (char *dev, unsigne
   int i;
   char *real_dev;
=20
=2D  real_dev =3D xstrdup (dev);
+  real_dev =3D xmalloc (len + 10);
+  strcpy (real_dev, dev);
  =20
   if (have_devfs () && strcmp (real_dev + len - 5, "/disc") =3D=3D 0)
     {
@@ -243,6 +244,14 @@ linux_find_partition (char *dev, unsigne
=20
       format =3D "p%d";
     }
+  else if (strncmp (real_dev + 5, "md_d", 4) =3D=3D 0)
+    {
+      p =3D real_dev + 9;
+      while (*p && isdigit (*p))
+	p++;
+
+      format =3D "p%d";
+    }
   else
     {
       free (real_dev);
@@ -657,6 +666,17 @@ get_os_disk (const char *os_dev)
 	  p[3] =3D '\0';
 	  return path;
 	}
+
+      /* If this is a partitioned software RAID array.  */
+      if (strncmp ("md_d", p, 4) =3D=3D 0)
+	{
+	  /* /dev/md_d[0-9]p[0-9]* */
+	  p =3D strchr (p, 'p');
+	  if (p)
+	    *p =3D '\0';
+
+	  return path;
+	}
     }
=20
   return path;


=2D-=20
Member AFFS, WYLUG, SWP (UK), UAF, RESPECT, StWC
No to software patents!    Victory to the iraqi resistance!

--nextPart1960973.ZxbpYZpSx0
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.2 (GNU/Linux)

iD8DBQBDW264jXSPyZ9/z+QRArL6AKCsE31YVOYriyvMD0+2AIvbs9qC2wCfczW0
nLECTVqfVS4rGBgOacRn6U8=
=IXLv
-----END PGP SIGNATURE-----

--nextPart1960973.ZxbpYZpSx0--


