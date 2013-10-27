Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VaVZH-0003f0-O5
	for mharc-grub-devel@gnu.org; Sun, 27 Oct 2013 15:00:07 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52158)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VaVZ8-0003a6-AA
	for grub-devel@gnu.org; Sun, 27 Oct 2013 15:00:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VaVYz-0002As-TY
	for grub-devel@gnu.org; Sun, 27 Oct 2013 14:59:58 -0400
Received: from mail-lb0-x236.google.com ([2a00:1450:4010:c04::236]:51745)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VaVYz-0002An-LJ
	for grub-devel@gnu.org; Sun, 27 Oct 2013 14:59:49 -0400
Received: by mail-lb0-f182.google.com with SMTP id w6so2193913lbh.13
	for <grub-devel@gnu.org>; Sun, 27 Oct 2013 11:59:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=from:to:subject:date:message-id;
	bh=fD3AqwuNwvDltixvu2qcj4tdYrldTm+aNf6SlDkc09g=;
	b=iVKxdjOD6gEtwEzwXp4RyxivIahI6EQd6jbz2aSSlceL4liTYDzeWTZzTShFAaULgK
	Q4FtDHKaAdZsaeONutEttgaHuDb2easT1jSWd9Pq2IKKIMn+CQjLIlfgaaLAAsYFbcaP
	398YV1qq/pPqmu1hxAxbIXQwrsf8xCr1igcF15O7dJKDhIsvqSYVPNOzbfcsds7SJOjV
	6Rgy3FyuwOdJCNXu5mUrbtwLkyhRfKzruUL/oMlwAlbWh0QMQd10UfjSSiOCY1AisVHR
	uukj1J8bcWGfOSoZiQapSjbhzjxTSPlNGdw/e7rQV5a5PLlEgTcvuv49Napw6Pv5GKDC
	n9tQ==
X-Received: by 10.112.167.3 with SMTP id zk3mr8527126lbb.23.1382900388245;
	Sun, 27 Oct 2013 11:59:48 -0700 (PDT)
Received: from localhost.localdomain (ppp91-76-150-246.pppoe.mtu-net.ru.
	[91.76.150.246])
	by mx.google.com with ESMTPSA id k6sm17513051lae.9.2013.10.27.11.59.47
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 27 Oct 2013 11:59:47 -0700 (PDT)
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: [PATCH] Add grub-core/kern/disk_common.c to extra_dist
Date: Sun, 27 Oct 2013 22:59:45 +0400
Message-Id: <1382900385-11976-1-git-send-email-arvidjaar@gmail.com>
X-Mailer: git-send-email 1.8.1.4
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::236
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
X-List-Received-Date: Sun, 27 Oct 2013 19:00:06 -0000


Signed-off-by: Andrey Borzenkov <arvidjaar@gmail.com>
---
 ChangeLog                   | 7 +++++++
 Makefile.util.def           | 1 +
 grub-core/Makefile.core.def | 1 +
 3 files changed, 9 insertions(+)

diff --git a/ChangeLog b/ChangeLog
index 39541ad..bfa503a 100644
--- a/ChangeLog
+++ b/ChangeLog
@@ -1,3 +1,10 @@
+2013-10-14  Andrey Borzenkov <arvidjaar@gmail.com>
+
+	*  Makefile.util.def: Add grub-core/kern/disk_common.c to library
+	extra_dist.
+	* grub-core/Makefile.core.def: Add kern/disk_common.c to disk module
+	extra_dist.
+
 2013-10-27  Vladimir Serbinenko  <phcoder@gmail.com>
 
 	* grub-core/loader/i386/bsd.c (grub_cmd_openbsd): Accept "sd", "cd",
diff --git a/Makefile.util.def b/Makefile.util.def
index 2c38b53..59e3e73 100644
--- a/Makefile.util.def
+++ b/Makefile.util.def
@@ -15,6 +15,7 @@ library = {
   common = grub-core/osdep/getroot.c;
   common = grub-core/osdep/devmapper/getroot.c;
   common = grub-core/osdep/relpath.c;
+  extra_dist = grub-core/kern/disk_common.c;
   extra_dist = grub-core/osdep/unix/relpath.c;
   extra_dist = grub-core/osdep/aros/relpath.c;
   extra_dist = grub-core/osdep/windows/relpath.c;
diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index 2fb1cc9..036113b 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -458,6 +458,7 @@ image = {
 module = {
   name = disk;
   common = lib/disk.c;
+  extra_dist = kern/disk_common.c;
 };
 
 module = {
-- 
1.8.1.4


