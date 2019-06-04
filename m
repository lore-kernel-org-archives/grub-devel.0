Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hY6fS-00071C-29
	for mharc-grub-devel@gnu.org; Tue, 04 Jun 2019 06:27:46 -0400
Received: from eggs.gnu.org ([209.51.188.92]:34527)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hY6fO-0006zd-Sn
	for grub-devel@gnu.org; Tue, 04 Jun 2019 06:27:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hY6fM-0005IW-Eo
	for grub-devel@gnu.org; Tue, 04 Jun 2019 06:27:42 -0400
Received: from mail.csgraf.de ([188.138.100.120]:35754
	helo=zulu616.server4you.de) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hY6fL-0005Da-MB
	for grub-devel@gnu.org; Tue, 04 Jun 2019 06:27:39 -0400
Received: from server.alex.local (x5f732cb8.dyn.telefonica.de [95.115.44.184])
	by csgraf.de (Postfix) with ESMTPSA id 0A1723900516;
	Tue,  4 Jun 2019 12:27:36 +0200 (CEST)
From: Alexander Graf <agraf@csgraf.de>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>,
	Leif Lindholm <leif.lindholm@linaro.org>
Subject: [PATCH v3 03/10] travis: Fix mips QEMU target
Date: Tue,  4 Jun 2019 12:27:27 +0200
Message-Id: <20190604102734.1525-4-agraf@csgraf.de>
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
X-List-Received-Date: Tue, 04 Jun 2019 10:27:44 -0000

The MIPS QEMU targets can be built as either elf binary or flash image.
Build one each for BE/LE and make sure we pass the correct one into
mkimage.

Signed-off-by: Alexander Graf <agraf@csgraf.de>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 .travis.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.travis.yml b/.travis.yml
index 1af489630..d7563958e 100644
--- a/.travis.yml
+++ b/.travis.yml
@@ -96,7 +96,7 @@ matrix:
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


