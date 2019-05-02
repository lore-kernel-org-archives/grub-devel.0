Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hM5dI-0003F9-Ga
	for mharc-grub-devel@gnu.org; Thu, 02 May 2019 02:55:52 -0400
Received: from eggs.gnu.org ([209.51.188.92]:52822)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hM5dF-0003E5-M3
	for grub-devel@gnu.org; Thu, 02 May 2019 02:55:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hM5dE-000536-0d
	for grub-devel@gnu.org; Thu, 02 May 2019 02:55:49 -0400
Received: from zulu616.server4you.de ([188.138.100.120]:54188)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hM5dD-0004qZ-ND
	for grub-devel@gnu.org; Thu, 02 May 2019 02:55:47 -0400
Received: from server.alex.local (x5f734459.dyn.telefonica.de [95.115.68.89])
	by csgraf.de (Postfix) with ESMTPSA id 812703900416
	for <grub-devel@gnu.org>; Thu,  2 May 2019 08:55:38 +0200 (CEST)
From: Alexander Graf <agraf@csgraf.de>
To: grub-devel@gnu.org
Subject: [PATCH v2 3/8] travis: Fix mips QEMU target
Date: Thu,  2 May 2019 08:55:32 +0200
Message-Id: <20190502065537.25636-4-agraf@csgraf.de>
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
X-List-Received-Date: Thu, 02 May 2019 06:55:50 -0000

The MIPS QEMU targets can be built as either elf binary or flash image.
Build one each for BE/LE and make sure we pass the correct one into
mkimage.

Signed-off-by: Alexander Graf <agraf@csgraf.de>
---
 .travis.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.travis.yml b/.travis.yml
index f3ac88036..3f23e9a72 100644
--- a/.travis.yml
+++ b/.travis.yml
@@ -94,7 +94,7 @@ matrix:
         - CROSS_TARGETS="ia64-linux"
     - name: "mips"
       env:
-        - GRUB_TARGETS="mips-arc mipsel-arc mipsel-qemu_mips mips-qemu_mips"
+        - GRUB_TARGETS="mips-arc mipsel-arc mipsel-qemu_mips-elf mips-qemu_mips-flash"
         - CROSS_TARGETS="mips64-linux"
     - name: "arm"
       env:
-- 
2.16.4


