Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hKWEp-00045y-Q1
	for mharc-grub-devel@gnu.org; Sat, 27 Apr 2019 18:56:07 -0400
Received: from eggs.gnu.org ([209.51.188.92]:51225)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hKWEm-000449-E0
	for grub-devel@gnu.org; Sat, 27 Apr 2019 18:56:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hKWEk-0004gP-UV
	for grub-devel@gnu.org; Sat, 27 Apr 2019 18:56:04 -0400
Received: from zulu616.server4you.de ([188.138.100.120]:49378)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hKWEk-0004dk-M8
	for grub-devel@gnu.org; Sat, 27 Apr 2019 18:56:02 -0400
Received: from server.alex.local (x5f7241a8.dyn.telefonica.de [95.114.65.168])
	by csgraf.de (Postfix) with ESMTPSA id 75E7E3900494
	for <grub-devel@gnu.org>; Sun, 28 Apr 2019 00:56:00 +0200 (CEST)
From: Alexander Graf <agraf@csgraf.de>
To: grub-devel@gnu.org
Subject: [PATCH 1/6] travis: Run bootstrap instead of autogen.sh
Date: Sun, 28 Apr 2019 00:55:53 +0200
Message-Id: <20190427225559.15179-2-agraf@csgraf.de>
X-Mailer: git-send-email 2.16.4
In-Reply-To: <20190427225559.15179-1-agraf@csgraf.de>
References: <20190427225559.15179-1-agraf@csgraf.de>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 188.138.100.120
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
X-List-Received-Date: Sat, 27 Apr 2019 22:56:05 -0000

Commit 35b909062e7b3 ("gnulib: Upgrade Gnulib and switch to bootstrap tool")
changed the build flow from running ./autogen.sh to running ./bootstrap
but missed to update .travis.yml. Adapt it accordingly.

Fixes: 35b909062e7b3 ("gnulib: Upgrade Gnulib and switch to bootstrap tool")
Signed-off-by: Alexander Graf <agraf@csgraf.de>
---
 .travis.yml | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/.travis.yml b/.travis.yml
index 81de20fa3..6184a373f 100644
--- a/.travis.yml
+++ b/.travis.yml
@@ -18,6 +18,7 @@ addons:
     - python
     - qemu-system
     - unifont
+    - gnulib
 
 env:
   global:
@@ -35,7 +36,7 @@ before_script:
 script:
   # Comments must be outside the command strings below, or the Travis parser
   # will get confused.
-  - ./autogen.sh
+  - ./bootstrap
 
   # Build all selected GRUB targets.
   - for target in $GRUB_TARGETS; do
-- 
2.16.4


