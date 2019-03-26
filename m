Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h8jGA-0004vz-7H
	for mharc-grub-devel@gnu.org; Tue, 26 Mar 2019 06:24:46 -0400
Received: from eggs.gnu.org ([209.51.188.92]:57229)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1h8jG8-0004ux-As
	for grub-devel@gnu.org; Tue, 26 Mar 2019 06:24:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1h8jG7-0002tj-Ar
	for grub-devel@gnu.org; Tue, 26 Mar 2019 06:24:44 -0400
Received: from outpost18.zedat.fu-berlin.de ([130.133.4.111]:40071)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <glaubitz@physik.fu-berlin.de>)
	id 1h8jG7-0002sG-3H
	for grub-devel@gnu.org; Tue, 26 Mar 2019 06:24:43 -0400
Received: from relay1.zedat.fu-berlin.de ([130.133.4.67])
	by outpost.zedat.fu-berlin.de (Exim 4.85)
	with esmtps (TLSv1.2:ECDHE-RSA-AES256-GCM-SHA384:256)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1h8jG3-001Sjr-GM>; Tue, 26 Mar 2019 11:24:39 +0100
Received: from z6.physik.fu-berlin.de ([160.45.32.137] helo=z6)
	by relay1.zedat.fu-berlin.de (Exim 4.85)
	with esmtps (TLSv1.2:ECDHE-RSA-AES256-GCM-SHA384:256)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1h8jG3-002XJ3-DD>; Tue, 26 Mar 2019 11:24:39 +0100
Received: from glaubitz by z6 with local (Exim 4.92)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id 1h8jDf-0005hf-9L; Tue, 26 Mar 2019 11:22:11 +0100
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: grub-devel@gnu.org
Cc: Eric Snowberg <eric.snowberg@oracle.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Subject: [PATCH] ieee1275: Fix path reference in comment of sparc64 boot
	loader code
Date: Tue, 26 Mar 2019 11:21:56 +0100
Message-Id: <20190326102154.21846-1-glaubitz@physik.fu-berlin.de>
X-Mailer: git-send-email 2.20.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Originating-IP: 160.45.32.137
X-ZEDAT-Hint: RV
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 130.133.4.111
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
X-List-Received-Date: Tue, 26 Mar 2019 10:24:45 -0000

Signed-off-by: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
---
 grub-core/boot/sparc64/ieee1275/boot.S | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/boot/sparc64/ieee1275/boot.S b/grub-core/boot/sparc64/ieee1275/boot.S
index ed3aec464..c7eb8aae5 100644
--- a/grub-core/boot/sparc64/ieee1275/boot.S
+++ b/grub-core/boot/sparc64/ieee1275/boot.S
@@ -47,7 +47,7 @@ pic_base:
 
 #ifndef CDBOOT
 	/* The offsets to these locations are defined by the
-	 * GRUB_BOOT_MACHINE_foo macros in include/grub/sparc/ieee1275/boot.h,
+	 * GRUB_BOOT_MACHINE_foo macros in include/grub/sparc64/ieee1275/boot.h,
 	 * and grub-setup uses this to patch these next three values as needed.
 	 *
 	 * The boot_path will be the OF device path of the partition where the
-- 
2.20.1


