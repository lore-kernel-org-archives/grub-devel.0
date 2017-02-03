Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cZRbV-0003vR-17
	for mharc-grub-devel@gnu.org; Thu, 02 Feb 2017 19:19:53 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53542)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1cZRbS-0003v3-Ey
	for grub-devel@gnu.org; Thu, 02 Feb 2017 19:19:51 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1cZRbP-0003Pp-Ao
	for grub-devel@gnu.org; Thu, 02 Feb 2017 19:19:50 -0500
Received: from che.mayfirst.org ([162.247.75.118]:54330)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1cZRbP-0003Pj-7E
	for grub-devel@gnu.org; Thu, 02 Feb 2017 19:19:47 -0500
Received: from fifthhorseman.net (unknown [38.109.115.130])
	by che.mayfirst.org (Postfix) with ESMTPSA id E0545F98C
	for <grub-devel@gnu.org>; Thu,  2 Feb 2017 19:19:47 -0500 (EST)
Received: by fifthhorseman.net (Postfix, from userid 1000)
	id 4DCEF20312; Thu,  2 Feb 2017 19:19:40 -0500 (EST)
From: Daniel Kahn Gillmor <dkg@fifthhorseman.net>
To: grub-devel@gnu.org
Subject: [PATCH] Clarify documentation for special environment variable
	"default"
Date: Thu,  2 Feb 2017 19:19:40 -0500
Message-Id: <20170203001940.21274-1-dkg@fifthhorseman.net>
X-Mailer: git-send-email 2.11.0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 162.247.75.118
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 03 Feb 2017 00:19:51 -0000

The current documentation for the special environment variable
"default" is confusing and unclear.  This patch attempts to clean it
up.

In particular, the current documentation refers to the "number or
title", but then in the example it gives, the menu entries and
submenus all have numbers *in* their title; furthermore, there is no
example given about how to choose the number (e.g. does it start at 1
or at 0?).

Having a cleaner example and presenting both the numeric version and
the title version will make it clearer.

In my patch here i've tried to make it clear and understandable.  I've
also assumed that the number counting starts at 1, but haven't
verified that.  If that's wrong, please commit the corrected version
:)

Signed-off-by: Daniel Kahn Gillmor <dkg@fifthhorseman.net>
---
 docs/grub.texi | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/docs/grub.texi b/docs/grub.texi
index b9ddb9b8a..e868f045d 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -3242,18 +3242,18 @@ title of the menu entry itself, separated by @samp{>}.  For example, take
 the following menu structure:
 
 @example
-Submenu 1
-  Menu Entry 1
-  Menu Entry 2
-Submenu 2
-  Submenu 3
-    Menu Entry 3
-    Menu Entry 4
-  Menu Entry 5
+GNU/Hurd
+  Standard Boot
+  Rescue shell
+Other platforms
+  Minix
+    Version 3.4.0
+    Version 3.3.0
+  GRUB Invaders
 @end example
 
-``Menu Entry 3'' would then be identified as
-@samp{Submenu 2>Submenu 3>Menu Entry 3}.
+The more recent release of Minix would then be identified as
+@samp{Other platforms>Minix>Version 3.4.0}, or as @samp{2>1>1}.
 
 This variable is often set by @samp{GRUB_DEFAULT} (@pxref{Simple
 configuration}), @command{grub-set-default}, or @command{grub-reboot}.
-- 
2.11.0


