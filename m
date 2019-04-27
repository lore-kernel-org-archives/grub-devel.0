Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hKWEt-00049c-3F
	for mharc-grub-devel@gnu.org; Sat, 27 Apr 2019 18:56:11 -0400
Received: from eggs.gnu.org ([209.51.188.92]:51215)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hKWEm-000440-8S
	for grub-devel@gnu.org; Sat, 27 Apr 2019 18:56:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hKWEk-0004gK-U9
	for grub-devel@gnu.org; Sat, 27 Apr 2019 18:56:04 -0400
Received: from zulu616.server4you.de ([188.138.100.120]:49382)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hKWEk-0004dz-Lk
	for grub-devel@gnu.org; Sat, 27 Apr 2019 18:56:02 -0400
Received: from server.alex.local (x5f7241a8.dyn.telefonica.de [95.114.65.168])
	by csgraf.de (Postfix) with ESMTPSA id D81D33900614
	for <grub-devel@gnu.org>; Sun, 28 Apr 2019 00:56:00 +0200 (CEST)
From: Alexander Graf <agraf@csgraf.de>
To: grub-devel@gnu.org
Subject: [PATCH 3/6] travis: Fix mips QEMU target
Date: Sun, 28 Apr 2019 00:55:55 +0200
Message-Id: <20190427225559.15179-4-agraf@csgraf.de>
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

The MIPS QEMU targets can be built as either elf binary or flash image.
Build one each for BE/LE and make sure we pass the correct one into
mkimage.

Signed-off-by: Alexander Graf <agraf@csgraf.de>
---
 .travis.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.travis.yml b/.travis.yml
index c3e6513f2..570181e81 100644
--- a/.travis.yml
+++ b/.travis.yml
@@ -90,7 +90,7 @@ matrix:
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


