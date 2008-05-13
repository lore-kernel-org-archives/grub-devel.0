Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Jvp4y-0007Ov-N1
	for mharc-grub-devel@gnu.org; Tue, 13 May 2008 03:37:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Jvp4w-0007Md-Bv
	for grub-devel@gnu.org; Tue, 13 May 2008 03:37:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Jvp4u-0007Lg-NJ
	for grub-devel@gnu.org; Tue, 13 May 2008 03:37:41 -0400
Received: from [199.232.76.173] (port=38149 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Jvp4u-0007LZ-0g
	for grub-devel@gnu.org; Tue, 13 May 2008 03:37:40 -0400
Received: from [92.240.234.41] (port=41524 helo=norkia.kexik.net)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <lkundrak@v3.sk>) id 1Jvp4t-0001Hy-87
	for grub-devel@gnu.org; Tue, 13 May 2008 03:37:39 -0400
Received: from [172.31.2.158] (ip-89-103-133-237.karneval.cz [89.103.133.237])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	(Authenticated sender: lkundrak@v3.sk)
	by norkia.kexik.net (Postfix) with ESMTP id 101A970001
	for <grub-devel@gnu.org>; Tue, 13 May 2008 08:45:38 +0200 (CEST)
From: Lubomir Rintel <lkundrak@v3.sk>
To: grub-devel <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="=-I4r/JYnPfYezG2NIpZuN"
Date: Tue, 13 May 2008 08:43:59 +0200
Message-Id: <1210661039.29440.4.camel@localhost.localdomain>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.1 (2.22.1-2.fc9) 
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: [PATCH] Unbreak DISTLIST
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
X-List-Received-Date: Tue, 13 May 2008 07:37:42 -0000


--=-I4r/JYnPfYezG2NIpZuN
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Please run make DISTLIST before commiting, and either commit updated
DISTLIST, or remove it altogether from CVS?

2008-05-13  Lubomir Rintel  <lkundrak@fedoraproject.org>

        * Makefile.in (DISTLIST): Sort the whole DISTLIST.
        (.PHONY) Make DISTLIST a phony target.
        * gendistlist.sh (EXTRA_DISTFILES): Add missing files.
        (DISTDIRS): Add missing directories.
        (top level): Add matches to more suffixes, and remove
        partial sort of results.

-- 
Lubomir Rintel (Was: Kundrak)
http://v3.sk/~lkundrak/

--=-I4r/JYnPfYezG2NIpZuN
Content-Disposition: attachment; filename=grub2-2008-05-13-distlist.patch
Content-Type: text/x-patch; name=grub2-2008-05-13-distlist.patch; charset=utf8
Content-Transfer-Encoding: 7bit

2008-05-13  Lubomir Rintel  <lkundrak@fedoraproject.org>

	* Makefile.in (DISTLIST): Sort the whole DISTLIST.
	(.PHONY) Make DISTLIST a phony target.
	* gendistlist.sh (EXTRA_DISTFILES): Add missing files.
	(DISTDIRS): Add missing directories.
	(top level): Add matches to more suffixes, and remove
	partial sort of results.	

Index: Makefile.in
===================================================================
RCS file: /sources/grub/grub2/Makefile.in,v
retrieving revision 1.35
diff -u -p -r1.35 Makefile.in
--- Makefile.in	25 Apr 2008 19:41:48 -0000	1.35
+++ Makefile.in	13 May 2008 06:37:06 -0000
@@ -259,7 +259,7 @@ dvi:
 distdir=$(PACKAGE_TARNAME)-$(PACKAGE_VERSION)
 
 DISTLIST: gendistlist.sh
-	sh $(srcdir)/gendistlist.sh > $(srcdir)/DISTLIST
+	sh $(srcdir)/gendistlist.sh | sort > $(srcdir)/DISTLIST
 
 distdir: DISTLIST
 	-chmod -R a+w $(distdir) >/dev/null 2>&1; rm -rf $(distdir)
@@ -334,7 +334,7 @@ genkernsyms.sh: genkernsyms.sh.in config
 	./config.status
 
 .PHONY: all install install-strip uninstall clean mostlyclean distclean
-.PHONY: maintainer-clean info dvi dist check
+.PHONY: maintainer-clean info dvi dist check DISTLIST
 
 # Prevent an overflow.
 .NOEXPORT:
Index: gendistlist.sh
===================================================================
RCS file: /sources/grub/grub2/gendistlist.sh,v
retrieving revision 1.3
diff -u -p -r1.3 gendistlist.sh
--- gendistlist.sh	13 Apr 2008 10:55:19 -0000	1.3
+++ gendistlist.sh	13 May 2008 06:37:07 -0000
@@ -16,11 +16,13 @@
 EXTRA_DISTFILES="AUTHORS COPYING ChangeLog DISTLIST INSTALL NEWS README \
 	THANKS TODO Makefile.in aclocal.m4 autogen.sh config.guess \
 	config.h.in config.sub configure configure.ac gencmdlist.sh \
-	gendistlist.sh genfslist.sh genpartmaplist.sh genkernsyms.sh genmk.rb \
-	genmodsrc.sh gensymlist.sh install-sh mkinstalldirs stamp-h.in"
+	gendistlist.sh genfslist.sh genpartmaplist.sh genkernsyms.sh.in genmk.rb \
+	genmodsrc.sh gensymlist.sh.in install-sh mkinstalldirs stamp-h.in \
+	geninitheader.sh geninit.sh genmoddep.awk \
+        docs/grub.cfg docs/mdate-sh docs/texinfo.tex"
 
-DISTDIRS="boot commands conf disk font fs hello include io kern loader \
-	normal partmap term util video"
+DISTDIRS="boot bus commands conf disk docs font fs hello include io kern \
+	loader normal partmap term util video"
 
 for f in $EXTRA_DISTFILES; do
     echo $f
@@ -31,8 +33,7 @@ cd $dir
 
 for dir in $DISTDIRS; do
   for d in `find $dir -type d | sort`; do
-    find $d -maxdepth 1 -name '*.[chS]' -o -name '*.mk' -o -name '*.rmk' \
-      -o -name '*.rb' -o -name '*.in' \
-      | sort
+    find $d -maxdepth 1 -name '*.[chSy]' -o -name '*.mk' -o -name '*.rmk' \
+      -o -name '*.rb' -o -name '*.in' -o -name 'README' -o -name '*.texi'
   done
 done


--=-I4r/JYnPfYezG2NIpZuN--



