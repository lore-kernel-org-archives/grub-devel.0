Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hM5dK-0003JK-77
	for mharc-grub-devel@gnu.org; Thu, 02 May 2019 02:55:54 -0400
Received: from eggs.gnu.org ([209.51.188.92]:52874)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hM5dH-0003EV-NK
	for grub-devel@gnu.org; Thu, 02 May 2019 02:55:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hM5dF-00055r-MS
	for grub-devel@gnu.org; Thu, 02 May 2019 02:55:51 -0400
Received: from zulu616.server4you.de ([188.138.100.120]:54200)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hM5dE-00051g-0b
	for grub-devel@gnu.org; Thu, 02 May 2019 02:55:49 -0400
Received: from server.alex.local (x5f734459.dyn.telefonica.de [95.115.68.89])
	by csgraf.de (Postfix) with ESMTPSA id 4F5853900565
	for <grub-devel@gnu.org>; Thu,  2 May 2019 08:55:39 +0200 (CEST)
From: Alexander Graf <agraf@csgraf.de>
To: grub-devel@gnu.org
Subject: [PATCH v2 7/8] travis: Add ARM thumb target to tests
Date: Thu,  2 May 2019 08:55:36 +0200
Message-Id: <20190502065537.25636-8-agraf@csgraf.de>
X-Mailer: git-send-email 2.16.4
In-Reply-To: <20190502065537.25636-1-agraf@csgraf.de>
References: <20190502065537.25636-1-agraf@csgraf.de>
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
X-List-Received-Date: Thu, 02 May 2019 06:55:52 -0000

We hit an error case which only got triggered on ARM Thumb code. So
let's make sure we test that combination as well.

Signed-off-by: Alexander Graf <agraf@csgraf.de>
---
 .travis.yml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/.travis.yml b/.travis.yml
index 8571d9f1c..d8f6170e6 100644
--- a/.travis.yml
+++ b/.travis.yml
@@ -106,6 +106,11 @@ matrix:
       env:
         - GRUB_TARGETS="arm-coreboot-vexpress arm-efi arm-uboot"
         - CROSS_TARGETS="arm-linux-gnueabi"
+    - name: "arm_thumb"
+      env:
+        - GRUB_TARGETS="arm-coreboot-vexpress arm-efi arm-uboot"
+        - CROSS_TARGETS="arm-linux-gnueabi"
+        - TARGET_CFLAGS="-mthumb"
     - name: "arm64"
       env:
         - GRUB_TARGETS="arm64-efi"
-- 
2.16.4


