Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VyE8D-00062G-8T
	for mharc-grub-devel@gnu.org; Wed, 01 Jan 2014 00:14:13 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50555)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1VyE84-00060Q-Pq
	for grub-devel@gnu.org; Wed, 01 Jan 2014 00:14:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1VyE7x-0005jS-GR
	for grub-devel@gnu.org; Wed, 01 Jan 2014 00:14:04 -0500
Received: from smtp.gentoo.org ([140.211.166.183]:32914)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1VyE7x-0005iq-AS
	for grub-devel@gnu.org; Wed, 01 Jan 2014 00:13:57 -0500
Received: from naomi.gilbertsystems.net
	(76-230-137-203.lightspeed.livnmi.sbcglobal.net [76.230.137.203])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested) (Authenticated sender: floppym)
	by smtp.gentoo.org (Postfix) with ESMTPSA id 6005533F715
	for <grub-devel@gnu.org>; Wed,  1 Jan 2014 05:13:55 +0000 (UTC)
From: Mike Gilbert <floppym@gentoo.org>
To: grub-devel@gnu.org
Subject: [PATCH] Makefile.util.def: Link grub-ofpathname with zfs libs
Date: Wed,  1 Jan 2014 00:13:45 -0500
Message-Id: <1388553225-1336-1-git-send-email-floppym@gentoo.org>
X-Mailer: git-send-email 1.8.5.2
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 140.211.166.183
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 01 Jan 2014 05:14:12 -0000

Resolves build failure when libzfs is enabled.

https://bugs.gentoo.org/show_bug.cgi?id=496608
---
 ChangeLog         | 4 ++++
 Makefile.util.def | 2 +-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/ChangeLog b/ChangeLog
index 8c1ecec..d22f2d4 100644
--- a/ChangeLog
+++ b/ChangeLog
@@ -1,3 +1,7 @@
+2014-01-01  Mike Gilbert <floppym@gentoo.org>
+
+	* Makefile.util.def: Link grub-ofpathname with zfs libs.
+
 2013-12-30  Andrey Borzenkov <arvidjaar@gmail.com>
 
 	* grub-core/Makefile.core.def: strip .eh_frame section for arm64-efi.
diff --git a/Makefile.util.def b/Makefile.util.def
index 985e76c..9bfe47e 100644
--- a/Makefile.util.def
+++ b/Makefile.util.def
@@ -384,7 +384,7 @@ program = {
   ldadd = libgrubgcry.a;
   ldadd = libgrubkern.a;
   ldadd = grub-core/gnulib/libgnu.a;
-  ldadd = '$(LIBINTL) $(LIBDEVMAPPER) $(LIBUTIL) $(LIBGEOM)';
+  ldadd = '$(LIBINTL) $(LIBDEVMAPPER) $(LIBUTIL) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM)';
 };
 
 program = {
-- 
1.8.5.2


