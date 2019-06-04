Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hY6fT-00072N-6w
	for mharc-grub-devel@gnu.org; Tue, 04 Jun 2019 06:27:47 -0400
Received: from eggs.gnu.org ([209.51.188.92]:34523)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hY6fO-0006zb-SY
	for grub-devel@gnu.org; Tue, 04 Jun 2019 06:27:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hY6fM-0005Ir-GD
	for grub-devel@gnu.org; Tue, 04 Jun 2019 06:27:42 -0400
Received: from mail.csgraf.de ([188.138.100.120]:35752
	helo=zulu616.server4you.de) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hY6fL-0005Dc-MP
	for grub-devel@gnu.org; Tue, 04 Jun 2019 06:27:40 -0400
Received: from server.alex.local (x5f732cb8.dyn.telefonica.de [95.115.44.184])
	by csgraf.de (Postfix) with ESMTPSA id 518023900545;
	Tue,  4 Jun 2019 12:27:36 +0200 (CEST)
From: Alexander Graf <agraf@csgraf.de>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>,
	Leif Lindholm <leif.lindholm@linaro.org>
Subject: [PATCH v3 04/10] travis: Fix arm coreboot test and make loop more
	robus
Date: Tue,  4 Jun 2019 12:27:28 +0200
Message-Id: <20190604102734.1525-5-agraf@csgraf.de>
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

We missed the fact that the coreboot target did not succeed on mkimage.
Properly abort the loop if we see a failure and fix the coreboot target
to also indicate the board target.

Signed-off-by: Alexander Graf <agraf@csgraf.de>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 .travis.yml | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/.travis.yml b/.travis.yml
index d7563958e..7945efa14 100644
--- a/.travis.yml
+++ b/.travis.yml
@@ -68,7 +68,7 @@ script:
   - echo -e "insmod echo\\ninsmod reboot\\necho hello world\\nreboot" > grub.cfg
 
   # Assemble images and possibly run them.
-  - for target in $GRUB_TARGETS; do grub-mkimage -c grub.cfg -p / -O $target -o grub-$target echo reboot normal; done
+  - ( for target in $GRUB_TARGETS; do grub-mkimage -c grub.cfg -p / -O $target -o grub-$target echo reboot normal || exit; done )
 
   # Run images we know how to run.
   - if [[ "$GRUB_TARGETS" == *"x86_64-efi"* ]]; then qemu-system-x86_64 -bios /usr/share/ovmf/OVMF.fd -m 512 -no-reboot -nographic -net nic -net user,tftp=.,bootfile=grub-x86_64-efi | tee grub.log && grep "hello world" grub.log; fi
@@ -100,7 +100,7 @@ matrix:
         - CROSS_TARGETS="mips64-linux"
     - name: "arm"
       env:
-        - GRUB_TARGETS="arm-coreboot arm-efi arm-uboot"
+        - GRUB_TARGETS="arm-coreboot-vexpress arm-efi arm-uboot"
         - CROSS_TARGETS="arm-linux-gnueabi"
     - name: "arm64"
       env:
-- 
2.16.4


