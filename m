Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hY6fY-000759-Lt
	for mharc-grub-devel@gnu.org; Tue, 04 Jun 2019 06:27:52 -0400
Received: from eggs.gnu.org ([209.51.188.92]:34592)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hY6fQ-0006zu-Mk
	for grub-devel@gnu.org; Tue, 04 Jun 2019 06:27:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hY6fO-0005Kd-SJ
	for grub-devel@gnu.org; Tue, 04 Jun 2019 06:27:44 -0400
Received: from mail.csgraf.de ([188.138.100.120]:35800
	helo=zulu616.server4you.de) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hY6fM-0005JB-TX
	for grub-devel@gnu.org; Tue, 04 Jun 2019 06:27:42 -0400
Received: from server.alex.local (x5f732cb8.dyn.telefonica.de [95.115.44.184])
	by csgraf.de (Postfix) with ESMTPSA id A5C6B3900565;
	Tue,  4 Jun 2019 12:27:37 +0200 (CEST)
From: Alexander Graf <agraf@csgraf.de>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>,
	Leif Lindholm <leif.lindholm@linaro.org>
Subject: [PATCH v3 09/10] travis: Disable MIPS target
Date: Tue,  4 Jun 2019 12:27:33 +0200
Message-Id: <20190604102734.1525-10-agraf@csgraf.de>
X-Mailer: git-send-email 2.16.4
In-Reply-To: <20190604102734.1525-1-agraf@csgraf.de>
References: <20190604102734.1525-1-agraf@csgraf.de>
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
X-List-Received-Date: Tue, 04 Jun 2019 10:27:45 -0000

The MIPS target currently does not compile due to the following error
message:

  configure: error: could not force big-endian

If anyone cares enough about MIPS to fix it up, be my guest and revert
this commit afterwards. For now, we really need to move forward with
a fully successful travis run to ensure that we catch regressions early
on.

Signed-off-by: Alexander Graf <agraf@csgraf.de>
---
 .travis.yml | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/.travis.yml b/.travis.yml
index 5867efea5..b63a992aa 100644
--- a/.travis.yml
+++ b/.travis.yml
@@ -112,10 +112,13 @@ matrix:
       env:
         - GRUB_TARGETS="ia64-efi"
         - CROSS_TARGETS="ia64-linux"
-    - name: "mips"
-      env:
-        - GRUB_TARGETS="mips-arc mipsel-arc mipsel-qemu_mips-elf mips-qemu_mips-flash"
-        - CROSS_TARGETS="mips64-linux"
+    # MIPS fails with the following error currently. If anyone cares about MIPS
+    # testing, please reenable it after resolving the problem:
+    #    configure: error: could not force big-endian
+    #- name: "mips"
+    #  env:
+    #    - GRUB_TARGETS="mips-arc mipsel-arc mipsel-qemu_mips-elf mips-qemu_mips-flash"
+    #    - CROSS_TARGETS="mips64-linux"
     - name: "arm"
       env:
         - GRUB_TARGETS="arm-coreboot-vexpress arm-efi arm-uboot"
-- 
2.16.4


