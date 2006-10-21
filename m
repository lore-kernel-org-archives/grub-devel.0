Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GbG8O-0002WS-S4
	for mharc-grub-devel@gnu.org; Sat, 21 Oct 2006 08:39:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GbG8M-0002T7-Ld
	for grub-devel@gnu.org; Sat, 21 Oct 2006 08:39:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GbG8M-0002Rf-16
	for grub-devel@gnu.org; Sat, 21 Oct 2006 08:39:26 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GbG8L-0002RV-QI
	for grub-devel@gnu.org; Sat, 21 Oct 2006 08:39:25 -0400
Received: from [87.230.0.242] (helo=lvps87-230-0-242.dedicated.hosteurope.de)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1GbG8L-0002Gv-K5
	for grub-devel@gnu.org; Sat, 21 Oct 2006 08:39:25 -0400
Received: (qmail 26018 invoked from network); 21 Oct 2006 14:39:23 +0200
Received: from m2826p015.adsl.highway.telekom.at (HELO ?192.168.0.96?)
	(88.117.1.47) by lvps87-230-0-242.dedicated.hosteurope.de with SMTP;
	21 Oct 2006 14:39:23 +0200
Mime-Version: 1.0 (Apple Message framework v752.2)
To: grub-devel@gnu.org
Message-Id: <A1231339-DD89-4B8E-A32D-610AB0085160@it-loops.com>
Content-Type: multipart/signed; protocol="application/pgp-signature";
	micalg=pgp-sha1; boundary="Apple-Mail-3-591052420"
From: Michael Guntsche <mike@it-loops.com>
Date: Sat, 21 Oct 2006 14:39:22 +0200
Content-Transfer-Encoding: 7bit
X-Pgp-Agent: GPGMail 1.1.1 (Tiger)
X-Gpgmail-State: signed
X-Mailer: Apple Mail (2.752.2)
Subject: [Patch] for LVM VL-names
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
X-List-Received-Date: Sat, 21 Oct 2006 12:39:26 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--Apple-Mail-3-591052420
Content-Type: multipart/mixed; boundary=Apple-Mail-2-591052194


--Apple-Mail-2-591052194
Content-Transfer-Encoding: 7bit
Content-Type: text/plain;
	charset=US-ASCII;
	delsp=yes;
	format=flowed

This little patch, fixes the problem of grub-emu not displaying the  
right logical volume names.


cheers,
michael


--Apple-Mail-2-591052194
Content-Transfer-Encoding: 7bit
Content-Type: application/octet-stream;
	x-unix-mode=0644;
	name=lvm.patch
Content-Disposition: attachment;
	filename=lvm.patch

Index: disk/lvm.c
===================================================================
RCS file: /sources/grub/grub2/disk/lvm.c,v
retrieving revision 1.3
diff -u -r1.3 lvm.c
--- disk/lvm.c	18 Oct 2006 21:42:42 -0000	1.3
+++ disk/lvm.c	21 Oct 2006 12:14:46 -0000
@@ -369,7 +369,7 @@
 	  if (*p == '}')
 	    break;
 
-	  lv = grub_malloc (sizeof (lv));
+	  lv = grub_malloc (sizeof (*lv));
 
 	  q = p;
 	  while (*q != ' ')

--Apple-Mail-2-591052194--

--Apple-Mail-3-591052420
content-type: application/pgp-signature; x-mac-type=70674453;
	name=PGP.sig
content-description: This is a digitally signed message part
content-disposition: inline; filename=PGP.sig
content-transfer-encoding: 7bit

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.5 (Darwin)

iD8DBQFFOhT6WMHWxFYTwLURAvIiAJ47BezJsJYwVweKNzCDjFNCEky87QCfZfJB
lzrYLMRIyIeNPr+Tm6NqkCo=
=PQoJ
-----END PGP SIGNATURE-----

--Apple-Mail-3-591052420--


