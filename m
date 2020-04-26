Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jSn9D-0001AH-VQ
	for mharc-grub-devel@gnu.org; Sun, 26 Apr 2020 15:41:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49732)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <prvs=37805c48d=atish.patra@wdc.com>)
 id 1jSn9C-00019D-9y
 for grub-devel@gnu.org; Sun, 26 Apr 2020 15:41:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.90_1)
 (envelope-from <prvs=37805c48d=atish.patra@wdc.com>)
 id 1jSn97-00029u-Dw
 for grub-devel@gnu.org; Sun, 26 Apr 2020 15:41:02 -0400
Received: from esa4.hgst.iphmx.com ([216.71.154.42]:29732)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <prvs=37805c48d=atish.patra@wdc.com>)
 id 1jSn96-00028M-Qr
 for grub-devel@gnu.org; Sun, 26 Apr 2020 15:40:57 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
 d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
 t=1587930056; x=1619466056;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=U2mueywRQAvDVoL2cwf4pV+tRkpirPPNhGXSBHyBEIs=;
 b=oYlaOZN8pv+7p6GAS9+oukwmxb2Hq7jSv86Fq8b0spXgOQEHH83KzhQ5
 nZeDuxvv4lSFLERrYI7MZySdeKPuzZ5/EFfLY6h4MjJdKG3Ua1d7ZkctM
 DfrKYMx9fwRg1W/w/Xx9YNL8nv5XOqqVJ2xo7k9WaK31sv84egzHlnNA5
 8rXS/h2CGBS+SgLOub4s1RJaLZ4NyxuuFeI9G1/DTq3iJHXVpzbGKbod1
 wXSf5WzrYO5rKjapPIJdWSWizPOs4wZ6wraR84KuahQqs4wnDSgYdouig
 WfIg27DUDTYVSOdvSi+ivbAteKYbV+xaQpT0zjTOKNQhErRZeqlFo20z8 Q==;
IronPort-SDR: 5EtDkK9/NlaxWaywlYG0k8ZPDOokVxHOL5U4nZj8Qb5XUJQn6HryGVav61uOYztmBLujEJtJ3Z
 tTqsGV3tStvmwbs8KKNsHiURp7LnJvr/QPQ+bUW58Yrp5a/21WY7yAWc47pGtLuYe0NeziQ94n
 vKxJoCzSKIviiE1OOi/OqUtFewr8OV2x8Bb6BvU1el8Bgz2Qvjs85bhPx1+uaoT2zrJa+b7tl3
 gGoZ1ItZ7e2ofmr9TlIjvkgYerqKfX76QEF47Z7GewaXVAb80v1lTZ2fcZOJZU68XLrPkegZKk
 vSw=
X-IronPort-AV: E=Sophos;i="5.73,321,1583164800"; d="scan'208";a="136202493"
Received: from h199-255-45-14.hgst.com (HELO uls-op-cesaep01.wdc.com)
 ([199.255.45.14])
 by ob1.hgst.iphmx.com with ESMTP; 27 Apr 2020 03:40:46 +0800
IronPort-SDR: vzgA/Dzhu5wwfgnfHSRTPbeqhUXI341noo86bxcS1iNBLJP2/k0gDygXgcrJ2S7wf5iV9j61dp
 QfxYXZiVWbwkAghfZ/whk3mvxS2m6Zqpc=
Received: from uls-op-cesaip02.wdc.com ([10.248.3.37])
 by uls-op-cesaep01.wdc.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 26 Apr 2020 12:31:29 -0700
IronPort-SDR: B700N/I6ZMNYqwhqUcwy7iAm4IoUuC+M5ughO0jH247PWdgxnmLR5q1X6pFSEUBwQbf5g7gb1L
 nb+1Bm4h8xHw==
WDCIronportException: Internal
Received: from usa002703.ad.shared (HELO yoda.hgst.com) ([10.86.56.73])
 by uls-op-cesaip02.wdc.com with ESMTP; 26 Apr 2020 12:40:46 -0700
From: Atish Patra <atish.patra@wdc.com>
To: grub-devel@gnu.org
Cc: Atish Patra <atish.patra@wdc.com>, Ard Biesheuvel <ardb@kernel.org>,
 David Abdurachmanov <david.abdurachmanov@sifive.com>, leif@nuviainc.com,
 Heinrich Schuchardt <xypron.glpk@gmx.de>, Alexander Graf <agraf@csgraf.de>,
 Daniel Kiper <dkiper@net-space.pl>, Chester Lin <clin@suse.com>
Subject: [PATCH RFC/RFT 3/3] RISC-V: Use common linux loader
Date: Sun, 26 Apr 2020 12:40:07 -0700
Message-Id: <20200426194007.382925-4-atish.patra@wdc.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20200426194007.382925-1-atish.patra@wdc.com>
References: <20200426194007.382925-1-atish.patra@wdc.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=216.71.154.42;
 envelope-from=prvs=37805c48d=atish.patra@wdc.com; helo=esa4.hgst.iphmx.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/04/26 15:40:45
X-ACL-Warn: Detected OS   = FreeBSD 9.x or newer [fuzzy]
X-Received-From: 216.71.154.42
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 26 Apr 2020 19:41:03 -0000

RISC-V doesn't have to do anything very different from other architectures
to loader EFI stub linux kernel. As a result, just use the common linux
loader instead of defining a RISC-V specific linux loader.

Signed-off-by: Atish Patra <atish.patra@wdc.com>
---
 grub-core/Makefile.core.def    |  4 +--
 grub-core/loader/riscv/linux.c | 59 ----------------------------------
 include/grub/riscv32/linux.h   |  1 +
 include/grub/riscv64/linux.h   |  1 +
 4 files changed, 4 insertions(+), 61 deletions(-)
 delete mode 100644 grub-core/loader/riscv/linux.c

diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index 57bb70d73764..8db90762af04 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -1816,8 +1816,8 @@ module = {
   arm_efi = loader/efi/linux.c;
   arm_uboot = loader/arm/linux.c;
   arm64 = loader/efi/linux.c;
-  riscv32 = loader/riscv/linux.c;
-  riscv64 = loader/riscv/linux.c;
+  riscv32 = loader/efi/linux.c;
+  riscv64 = loader/efi/linux.c;
   common = loader/linux.c;
   common = lib/cmdline.c;
   enable = noemu;
diff --git a/grub-core/loader/riscv/linux.c b/grub-core/loader/riscv/linux.c
deleted file mode 100644
index d17c488e118d..000000000000
--- a/grub-core/loader/riscv/linux.c
+++ /dev/null
@@ -1,59 +0,0 @@
-/*
- *  GRUB  --  GRand Unified Bootloader
- *  Copyright (C) 2018  Free Software Foundation, Inc.
- *
- *  GRUB is free software: you can redistribute it and/or modify
- *  it under the terms of the GNU General Public License as published by
- *  the Free Software Foundation, either version 3 of the License, or
- *  (at your option) any later version.
- *
- *  GRUB is distributed in the hope that it will be useful,
- *  but WITHOUT ANY WARRANTY; without even the implied warranty of
- *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
- *  GNU General Public License for more details.
- *
- *  You should have received a copy of the GNU General Public License
- *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
- */
-
-#include <grub/command.h>
-#include <grub/dl.h>
-#include <grub/lib/cmdline.h>
-
-GRUB_MOD_LICENSE ("GPLv3+");
-
-static grub_err_t
-grub_cmd_initrd (grub_command_t cmd __attribute__ ((unused)),
-		 int argc __attribute__ ((unused)),
-		 char *argv[] __attribute__ ((unused)))
-{
-  grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET, N_("Linux not supported yet"));
-
-  return grub_errno;
-}
-
-static grub_err_t
-grub_cmd_linux (grub_command_t cmd __attribute__ ((unused)),
-		int argc __attribute__ ((unused)),
-		char *argv[] __attribute__ ((unused)))
-{
-  grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET, N_("Linux not supported yet"));
-
-  return grub_errno;
-}
-
-static grub_command_t cmd_linux, cmd_initrd;
-
-GRUB_MOD_INIT (linux)
-{
-  cmd_linux = grub_register_command ("linux", grub_cmd_linux, 0,
-				     N_("Load Linux."));
-  cmd_initrd = grub_register_command ("initrd", grub_cmd_initrd, 0,
-				      N_("Load initrd."));
-}
-
-GRUB_MOD_FINI (linux)
-{
-  grub_unregister_command (cmd_linux);
-  grub_unregister_command (cmd_initrd);
-}
diff --git a/include/grub/riscv32/linux.h b/include/grub/riscv32/linux.h
index de0dbdcd1be5..706c69087546 100644
--- a/include/grub/riscv32/linux.h
+++ b/include/grub/riscv32/linux.h
@@ -38,5 +38,6 @@ struct linux_riscv_kernel_header
 };
 
 #define linux_arch_kernel_header linux_riscv_kernel_header
+# define GRUB_LINUX_ARCH_MAGIC_SIGNATURE GRUB_LINUX_RISCV_MAGIC_SIGNATURE
 
 #endif /* ! GRUB_RISCV32_LINUX_HEADER */
diff --git a/include/grub/riscv64/linux.h b/include/grub/riscv64/linux.h
index 7c28bc92278e..88d5df781899 100644
--- a/include/grub/riscv64/linux.h
+++ b/include/grub/riscv64/linux.h
@@ -40,5 +40,6 @@ struct linux_riscv_kernel_header
 };
 
 #define linux_arch_kernel_header linux_riscv_kernel_header
+# define GRUB_LINUX_ARCH_MAGIC_SIGNATURE GRUB_LINUX_RISCV_MAGIC_SIGNATURE
 
 #endif /* ! GRUB_RISCV64_LINUX_HEADER */
-- 
2.25.1


