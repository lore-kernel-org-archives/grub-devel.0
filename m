Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1goTwR-00026u-P0
	for mharc-grub-devel@gnu.org; Tue, 29 Jan 2019 09:00:43 -0500
Received: from eggs.gnu.org ([209.51.188.92]:53253)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <guillaume.gardet@free.fr>) id 1goOSs-0002jH-Pu
	for grub-devel@gnu.org; Tue, 29 Jan 2019 03:09:51 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <guillaume.gardet@free.fr>) id 1goOSs-0003Zt-0A
	for grub-devel@gnu.org; Tue, 29 Jan 2019 03:09:50 -0500
Received: from smtp5-g21.free.fr ([212.27.42.5]:44222)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <guillaume.gardet@free.fr>)
	id 1goOSr-0003Yy-Qv
	for grub-devel@gnu.org; Tue, 29 Jan 2019 03:09:49 -0500
Received: from localhost.localdomain (unknown
	[IPv6:2a01:e0a:d7:1620:6e8f:6565:76ba:edc7])
	by smtp5-g21.free.fr (Postfix) with ESMTP id 261F85FF9D;
	Tue, 29 Jan 2019 09:09:46 +0100 (CET)
From: Guillaume GARDET <guillaume.gardet@free.fr>
To: grub-devel@gnu.org
Cc: Guillaume GARDET <guillaume.gardet@arm.com>
Subject: [PATCH] arm: Move initrd upper to leave more space for kernel
Date: Tue, 29 Jan 2019 09:09:45 +0100
Message-Id: <20190129080945.3403-1-guillaume.gardet@free.fr>
X-Mailer: git-send-email 2.20.1
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Windows NT kernel [generic]
	[fuzzy]
X-Received-From: 212.27.42.5
X-Mailman-Approved-At: Tue, 29 Jan 2019 09:00:42 -0500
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
X-List-Received-Date: Tue, 29 Jan 2019 08:09:51 -0000

From: Guillaume GARDET <guillaume.gardet@arm.com>

This patch allows to have bigger kernels.
If the kernel grows, then it will overwrite the initrd when it is extract=
ed.

Signed-off-by: Guillaume GARDET <guillaume.gardet@arm.com>

---
 grub-core/loader/arm/linux.c | 2 +-
 include/grub/arm/linux.h     | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/grub-core/loader/arm/linux.c b/grub-core/loader/arm/linux.c
index 67ed79359..51684914c 100644
--- a/grub-core/loader/arm/linux.c
+++ b/grub-core/loader/arm/linux.c
@@ -48,7 +48,7 @@ static const void *current_fdt;
 typedef void (*kernel_entry_t) (int, unsigned long, void *);
=20
 #define LINUX_PHYS_OFFSET        (0x00008000)
-#define LINUX_INITRD_PHYS_OFFSET (LINUX_PHYS_OFFSET + 0x02000000)
+#define LINUX_INITRD_PHYS_OFFSET (LINUX_PHYS_OFFSET + 0x03000000)
 #define LINUX_FDT_PHYS_OFFSET    (LINUX_INITRD_PHYS_OFFSET - 0x10000)
=20
 static grub_size_t
diff --git a/include/grub/arm/linux.h b/include/grub/arm/linux.h
index 712ba17b9..d0b24d474 100644
--- a/include/grub/arm/linux.h
+++ b/include/grub/arm/linux.h
@@ -42,7 +42,7 @@ struct linux_arm_kernel_header {
 #if defined GRUB_MACHINE_UBOOT
 # include <grub/uboot/uboot.h>
 # define LINUX_ADDRESS        (start_of_ram + 0x8000)
-# define LINUX_INITRD_ADDRESS (start_of_ram + 0x02000000)
+# define LINUX_INITRD_ADDRESS (start_of_ram + 0x03000000)
 # define LINUX_FDT_ADDRESS    (LINUX_INITRD_ADDRESS - 0x10000)
 # define grub_arm_firmware_get_boot_data grub_uboot_get_boot_data
 # define grub_arm_firmware_get_machine_type grub_uboot_get_machine_type
@@ -50,7 +50,7 @@ struct linux_arm_kernel_header {
 #include <grub/fdtbus.h>
 #include <grub/arm/coreboot/kernel.h>
 # define LINUX_ADDRESS        (start_of_ram + 0x8000)
-# define LINUX_INITRD_ADDRESS (start_of_ram + 0x02000000)
+# define LINUX_INITRD_ADDRESS (start_of_ram + 0x03000000)
 # define LINUX_FDT_ADDRESS    (LINUX_INITRD_ADDRESS - 0x10000)
 static inline const void *
 grub_arm_firmware_get_boot_data (void)
--=20
2.20.1


