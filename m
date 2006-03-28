Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FOAdz-0001jd-6A
	for mharc-grub-devel@gnu.org; Tue, 28 Mar 2006 04:37:43 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FOAdx-0001i6-In
	for grub-devel@gnu.org; Tue, 28 Mar 2006 04:37:41 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FOAdu-0001e5-W3
	for grub-devel@gnu.org; Tue, 28 Mar 2006 04:37:40 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FOAdu-0001dk-NS
	for grub-devel@gnu.org; Tue, 28 Mar 2006 04:37:38 -0500
Received: from [217.158.120.143] (helo=mail.ukfsn.org)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FOAfb-0000AB-G8
	for grub-devel@gnu.org; Tue, 28 Mar 2006 04:39:24 -0500
Received: from hardknott.home.whinlatter.ukfsn.org
	(84-45-213-194.no-dns-yet.enta.net [84.45.213.194])
	by mail.ukfsn.org (Postfix) with ESMTP id 3604DE7164
	for <grub-devel@gnu.org>; Tue, 28 Mar 2006 10:35:45 +0100 (BST)
Received: from rleigh by hardknott.home.whinlatter.ukfsn.org with local (Exim
	4.60) (envelope-from <rleigh@whinlatter.ukfsn.org>)
	id 1FOAds-0003J5-6b
	for grub-devel@gnu.org; Tue, 28 Mar 2006 10:37:36 +0100
From: Roger Leigh <rleigh@whinlatter.ukfsn.org>
To: grub-devel@gnu.org
Date: Tue, 28 Mar 2006 10:37:32 +0100
Message-ID: <87r74mucyr.fsf@hardknott.home.whinlatter.ukfsn.org>
User-Agent: Gnus/5.110004 (No Gnus v0.4) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="==-=-=";
	micalg=pgp-sha1; protocol="application/pgp-signature"
Subject: [patch] Install modules into correct location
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
X-List-Received-Date: Tue, 28 Mar 2006 09:37:41 -0000

--==-=-=
Content-Type: multipart/mixed; boundary="=-=-="

--=-=-=
Content-Transfer-Encoding: quoted-printable

The modules are currently installed into "pkgdatadir".  This is wrong,
because datadir is for "read-only architecture-independent data", and
the modules are object code, which belongs in libdir.

The attached patch (against grub2 CVS HEAD) installs the modules into
pkglibdir instead, which is in compliance with the GNU Coding
Standards and the Linux FHS.

 Makefile.in                           |   12 ++++++------
 util/i386/pc/grub-install.in          |    6 ++++--
 util/i386/pc/grub-mkimage.c           |    4 ++--
 util/powerpc/ieee1275/grub-install.in |    8 +++++---
 util/powerpc/ieee1275/grub-mkimage.c  |    4 ++--
 5 files changed, 19 insertions(+), 15 deletions(-)

If this requires copyright assignment, I'll be happy to assign
copyright for this and all future work to the FSF.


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
Content-Disposition: inline; filename=grub-libdir.patch
Content-Transfer-Encoding: quoted-printable
Content-Description: Use correct module location

Index: Makefile.in
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
RCS file: /sources/grub/grub2/Makefile.in,v
retrieving revision 1.17
diff -u -r1.17 Makefile.in
=2D-- Makefile.in	3 Jan 2006 17:58:02 -0000	1.17
+++ Makefile.in	28 Mar 2006 09:25:31 -0000
@@ -34,8 +34,8 @@
 infodir =3D @infodir@
 mandir =3D @mandir@
 includedir =3D @includedir@
=2Dpkgdatadir =3D $(datadir)/@PACKAGE_TARNAME@/$(host_cpu)-$(host_vendor)
=2Dpkglibdir =3D $(libdir)/@PACKAGE_TARNAME@
+pkgdatadir =3D $(datadir)/@PACKAGE_TARNAME@
+pkglibdir =3D $(libdir)/@PACKAGE_TARNAME@/$(host_cpu)-$(host_vendor)
=20
 PACKAGE_NAME =3D @PACKAGE_NAME@
 PACKAGE_TARNAME =3D @PACKAGE_TARNAME@
@@ -60,7 +60,7 @@
 BUILD_CC =3D @BUILD_CC@
 BUILD_CFLAGS =3D -g -O2
 BUILD_CPPFLAGS =3D -I. -Iinclude -I$(srcdir)/include -Wall -W \
=2D	-DGRUB_DATADIR=3D\"$(pkgdatadir)\"
+	-DGRUB_LIBDIR=3D\"$(pkglibdir)\"
 OBJCOPY =3D @OBJCOPY@
 STRIP =3D @STRIP@
 NM =3D @NM@
@@ -119,12 +119,12 @@
 install: install-local
=20
 install-local: all
=2D	$(mkinstalldirs) $(DESTDIR)$(pkgdatadir)
+	$(mkinstalldirs) $(DESTDIR)$(pkglibdir)
 	@list=3D'$(DATA)'; \
 	for file in $$list; do \
 	  if test -f "$$file"; then dir=3D; else dir=3D"$(srcdir)"; fi; \
 	  dest=3D"`echo $$file | sed 's,.*/,,'`"; \
=2D	  $(INSTALL_DATA) $$dir$$file $(DESTDIR)$(pkgdatadir)/$$dest; \
+	  $(INSTALL_DATA) $$dir$$file $(DESTDIR)$(pkglibdir)/$$dest; \
 	done
 	$(mkinstalldirs) $(DESTDIR)$(bindir)
 	@list=3D'$(bin_UTILITIES)'; for file in $$list; do \
@@ -151,7 +151,7 @@
 	@list=3D'$(DATA)'; \
 	for file in $$list; do \
 	  dest=3D"`echo $$file | sed 's,.*/,,'`"; \
=2D	  rm -f $(DESTDIR)$(pkgdatadir)/$$dest; \
+	  rm -f $(DESTDIR)$(pkglibdir)/$$dest; \
 	done
 	@list=3D'$(bin_UTILITIES)'; for file in $$list; do \
 	  dest=3D"`echo $$file | sed 's,.*/,,'`"; \
Index: util/i386/pc/grub-install.in
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
RCS file: /sources/grub/grub2/util/i386/pc/grub-install.in,v
retrieving revision 1.5
diff -u -r1.5 grub-install.in
=2D-- util/i386/pc/grub-install.in	25 Jan 2006 00:11:36 -0000	1.5
+++ util/i386/pc/grub-install.in	28 Mar 2006 09:25:32 -0000
@@ -22,13 +22,15 @@
 exec_prefix=3D@exec_prefix@
 sbindir=3D@sbindir@
 datadir=3D@datadir@
+libdir=3D@libdir@
 PACKAGE_NAME=3D@PACKAGE_NAME@
 PACKAGE_TARNAME=3D@PACKAGE_TARNAME@
 PACKAGE_VERSION=3D@PACKAGE_VERSION@
 host_cpu=3D@host_cpu@
 host_os=3D@host_os@
 host_vendor=3D@host_vendor@
=2Dpkgdatadir=3D${datadir}/${PACKAGE_TARNAME}/${host_cpu}-${host_vendor}
+pkgdatadir=3D${datadir}/${PACKAGE_TARNAME}
+pkglibdir=3D${libdir}/${PACKAGE_TARNAME}/${host_cpu}-${host_vendor}
=20
 grub_setup=3D${sbindir}/grub-setup
 grub_mkimage=3D${sbindir}/grub-mkimage
@@ -202,7 +204,7 @@
 	rm -f $file || exit 1
     fi
 done
=2Dfor file in ${pkgdatadir}/*.mod ${pkgdatadir}/*.lst ${pkgdatadir}/*.img;=
 do
+for file in ${pkglibdir}/*.mod ${pkglibdir}/*.lst ${pkglibdir}/*.img; do
     cp -f $file ${grubdir} || exit 1
 done
=20
Index: util/i386/pc/grub-mkimage.c
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
RCS file: /sources/grub/grub2/util/i386/pc/grub-mkimage.c,v
retrieving revision 1.8
diff -u -r1.8 grub-mkimage.c
=2D-- util/i386/pc/grub-mkimage.c	8 Aug 2005 23:15:21 -0000	1.8
+++ util/i386/pc/grub-mkimage.c	28 Mar 2006 09:25:32 -0000
@@ -205,7 +205,7 @@
   -v, --verbose           print verbose messages\n\
 \n\
 Report bugs to <%s>.\n\
=2D", GRUB_DATADIR, PACKAGE_BUGREPORT);
+", GRUB_LIBDIR, PACKAGE_BUGREPORT);
=20
   exit (status);
 }
@@ -267,7 +267,7 @@
 	grub_util_error ("cannot open %s", output);
     }
=20
=2D  generate_image (dir ? : GRUB_DATADIR, fp, argv + optind);
+  generate_image (dir ? : GRUB_LIBDIR, fp, argv + optind);
=20
   fclose (fp);
=20
Index: util/powerpc/ieee1275/grub-install.in
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
RCS file: /sources/grub/grub2/util/powerpc/ieee1275/grub-install.in,v
retrieving revision 1.3
diff -u -r1.3 grub-install.in
=2D-- util/powerpc/ieee1275/grub-install.in	23 Nov 2005 05:25:38 -0000	1.3
+++ util/powerpc/ieee1275/grub-install.in	28 Mar 2006 09:25:33 -0000
@@ -25,13 +25,15 @@
 exec_prefix=3D@exec_prefix@
 sbindir=3D@sbindir@
 datadir=3D@datadir@
+libdir=3D@libdir@
 PACKAGE_NAME=3D@PACKAGE_NAME@
 PACKAGE_TARNAME=3D@PACKAGE_TARNAME@
 PACKAGE_VERSION=3D@PACKAGE_VERSION@
 host_cpu=3D@host_cpu@
 host_os=3D@host_os@
 host_vendor=3D@host_vendor@
=2Dpkgdatadir=3D${datadir}/${PACKAGE_TARNAME}/${host_cpu}-${host_vendor}
+pkgdatadir=3D${datadir}/${PACKAGE_TARNAME}
+pkglibdir=3D${libdir}/${PACKAGE_TARNAME}/${host_cpu}-${host_vendor}
=20
 grub_mkimage=3D${sbindir}/grub-mkimage
 rootdir=3D
@@ -138,14 +140,14 @@
 	rm -f $file || exit 1
     fi
 done
=2Dfor file in ${pkgdatadir}/*.mod ${pkgdatadir}/*.lst ; do
+for file in ${pkglibdir}/*.mod ${pkglibdir}/*.lst ; do
     cp -f $file ${grubdir} || exit 1
 done
=20
 # Create the core image with all modules, unless user specified a subset.
 # XXX probe for partition map and filesystem?
 if test "x$modules" =3D x; then
=2D    modules=3D"$pkgdatadir"/*.mod
+    modules=3D"$pkglibdir"/*.mod
 fi
=20
 # Now perform the installation.
Index: util/powerpc/ieee1275/grub-mkimage.c
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
RCS file: /sources/grub/grub2/util/powerpc/ieee1275/grub-mkimage.c,v
retrieving revision 1.4
diff -u -r1.4 grub-mkimage.c
=2D-- util/powerpc/ieee1275/grub-mkimage.c	3 Nov 2005 05:05:05 -0000	1.4
+++ util/powerpc/ieee1275/grub-mkimage.c	28 Mar 2006 09:25:33 -0000
@@ -278,7 +278,7 @@
 -v, --verbose           print verbose messages\n\
 \n\
 Report bugs to <%s>.\n\
=2D", GRUB_DATADIR, PACKAGE_BUGREPORT);
+", GRUB_LIBDIR, PACKAGE_BUGREPORT);
=20
   exit (status);
 }
@@ -336,7 +336,7 @@
   if (! fp)
     grub_util_error ("cannot open %s", output);
=20
=2D  add_segments (dir ? : GRUB_DATADIR, fp, chrp, argv + optind);
+  add_segments (dir ? : GRUB_LIBDIR, fp, chrp, argv + optind);
=20
   fclose (fp);
=20

--=-=-=--

--==-=-=
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.2.2 (GNU/Linux)

iD8DBQBEKQPgVcFcaSW/uEgRAhlmAJ93SP3YdaUBYcNtwWgiAHepw6pJkQCgujLq
/j9yE9QxqXMM48ZF5yqqoM0=
=K/sU
-----END PGP SIGNATURE-----
--==-=-=--


