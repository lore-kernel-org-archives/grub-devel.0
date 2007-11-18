Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ItoXm-0005du-3A
	for mharc-grub-devel@gnu.org; Sun, 18 Nov 2007 13:06:54 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ItoXj-0005af-P1
	for grub-devel@gnu.org; Sun, 18 Nov 2007 13:06:51 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ItoXi-0005Yd-BY
	for grub-devel@gnu.org; Sun, 18 Nov 2007 13:06:51 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ItoXi-0005YS-2S
	for grub-devel@gnu.org; Sun, 18 Nov 2007 13:06:50 -0500
Received: from mx1.redhat.com ([66.187.233.31])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lkundrak@redhat.com>) id 1ItoXh-00087F-MK
	for grub-devel@gnu.org; Sun, 18 Nov 2007 13:06:49 -0500
Received: from int-mx1.corp.redhat.com (int-mx1.corp.redhat.com
	[172.16.52.254])
	by mx1.redhat.com (8.13.8/8.13.1) with ESMTP id lAII6hAA031266
	for <grub-devel@gnu.org>; Sun, 18 Nov 2007 13:06:43 -0500
Received: from pobox.stuttgart.redhat.com (pobox.stuttgart.redhat.com
	[172.16.2.10])
	by int-mx1.corp.redhat.com (8.13.1/8.13.1) with ESMTP id lAII6hTt021866
	for <grub-devel@gnu.org>; Sun, 18 Nov 2007 13:06:43 -0500
Received: from [10.32.4.44] (vpn-4-44.str.redhat.com [10.32.4.44])
	by pobox.stuttgart.redhat.com (8.13.1/8.13.1) with ESMTP id
	lAII6f7f009577
	for <grub-devel@gnu.org>; Sun, 18 Nov 2007 13:06:42 -0500
From: Lubomir Kundrak <lkundrak@redhat.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="=-ubtU0MlJHb4WCp6AfSgO"
Organization: Red Hat Inc.
Date: Sun, 18 Nov 2007 19:06:40 +0100
Message-Id: <1195409200.29805.58.camel@localhost.localdomain>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.1 (2.12.1-3.fc8) 
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: [PATCH] Make "make dist" create proper tarballs again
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
X-List-Received-Date: Sun, 18 Nov 2007 18:06:51 -0000


--=-ubtU0MlJHb4WCp6AfSgO
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

I did not attach DISTLIST patch. I believe that file should be removed
and added to .cvsignore.

-- 
Lubomir Kundrak (Red Hat Security Response Team)

--=-ubtU0MlJHb4WCp6AfSgO
Content-Disposition: attachment; filename=grub-1.95-dist.patch
Content-Type: text/x-patch; name=grub-1.95-dist.patch; charset=UTF-8
Content-Transfer-Encoding: 7bit

Index: ChangeLog
===================================================================
RCS file: /sources/grub/grub2/ChangeLog,v
retrieving revision 1.450
diff -u -p -r1.450 ChangeLog
--- ChangeLog	18 Nov 2007 11:54:12 -0000	1.450
+++ ChangeLog	18 Nov 2007 17:48:21 -0000
@@ -1,3 +1,6 @@
+2007-11-18  Lubomir Kundrak  <lkundrak@redhat.com>
+	* gendistlist.sh: Make "make dist" work again
+
 2007-11-18  Christian Franke  <franke@computer.org>
 
 	* util/console.c (grub_ncurses_getkey): Change curses KEY_* mapping,
Index: gendistlist.sh
===================================================================
RCS file: /sources/grub/grub2/gendistlist.sh,v
retrieving revision 1.2
diff -u -p -r1.2 gendistlist.sh
--- gendistlist.sh	22 Aug 2005 17:28:59 -0000	1.2
+++ gendistlist.sh	18 Nov 2007 17:48:22 -0000
@@ -17,7 +17,10 @@ EXTRA_DISTFILES="AUTHORS COPYING ChangeL
 	THANKS TODO Makefile.in aclocal.m4 autogen.sh config.guess \
 	config.h.in config.sub configure configure.ac gencmdlist.sh \
 	gendistlist.sh genfslist.sh genkernsyms.sh genmk.rb \
-	genmodsrc.sh gensymlist.sh install-sh mkinstalldirs stamp-h.in"
+	genmodsrc.sh gensymlist.sh install-sh mkinstalldirs stamp-h.in \
+	geninitheader.sh geninit.sh genkernsyms.sh.in genmoddep.awk \
+	gensymlist.sh.in
+"
 
 DISTDIRS="boot commands conf disk font fs hello include io kern loader \
 	normal partmap term util video"
@@ -32,7 +35,7 @@ cd $dir
 for dir in $DISTDIRS; do
   for d in `find $dir -type d | sort`; do
     find $d -maxdepth 1 -name '*.[chS]' -o -name '*.mk' -o -name '*.rmk' \
-      -o -name '*.rb' -o -name '*.in' \
+      -o -name '*.rb' -o -name '*.in' -o -name '*.y' -o -name 'README' \
       | sort
   done
 done

--=-ubtU0MlJHb4WCp6AfSgO--



