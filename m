Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jU2b6-0000ec-1P
	for mharc-grub-devel@gnu.org; Thu, 30 Apr 2020 02:23:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56938)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <prvs=3828abc88=atish.patra@wdc.com>)
 id 1jU2an-0000cN-E1
 for grub-devel@gnu.org; Thu, 30 Apr 2020 02:22:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.90_1)
 (envelope-from <prvs=3828abc88=atish.patra@wdc.com>)
 id 1jU2Xm-0004Fe-22
 for grub-devel@gnu.org; Thu, 30 Apr 2020 02:22:40 -0400
Received: from esa5.hgst.iphmx.com ([216.71.153.144]:53646)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <prvs=3828abc88=atish.patra@wdc.com>)
 id 1jU2Xl-0003xn-2i
 for grub-devel@gnu.org; Thu, 30 Apr 2020 02:19:33 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
 d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
 t=1588227574; x=1619763574;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=IzCfSCcgiL4Y8+kVQnMjgvd7XU6ytNYU8InsBK4lb/w=;
 b=ZmDfIIUwM1sif2EB+7wIFctFR/a6yAuV9JsIfOIld3f/6Xd5lJMPFGqu
 Je4uLH0WclXKDUpI7FLm19qJwnhETOOtpYxhYbYDxNE11A1KMszLwglzC
 O0nPCfwaRP6BEKL+fD78lQgS8dvgq+PBylOkIIuc6d5GEJv94oNOHhBwe
 bxi2fHbpFeQeiKpuy57wMNiWUqk/W66g8NiQ4uIZ3zA6PBOIFBWWyEOrf
 xOTho4uQ/WdBvluVMMM6CJHQdptfGEe9r0gEkTW2j1CK1kIPdAK1JS0lg
 xLDtDGY+CFl81PAsD3roCw4VFoV/52XkpgH4LS86zo9NPLxAySUAjgNZY A==;
IronPort-SDR: fbwo3ckdebgQ2BHUtV/mqOX1bxcL9GvMBrd0OSylOTC2ya6rBEvZCyYbl6uBEoAqHPecS0MhCp
 P7LmmvKWcEObLrBhYEC7/rKJyKVIjNtn0+7Qt+LbJjlp+I7AgQXYax+o8NXBiIRJ3PyLgPOgOR
 svXahMeBxHZrVABSrUZHUOaUY95biDmjbxtSkZHaFXpY9UqGJ5mp++lsfbGOf+ap+h3dkJm7QT
 qXAaskhanhye5hzDyuBi8bHFfyMBnK1o/WtxGwrJHMbjkrC4fCi65utLRHcSg1Wu/ZJNj90FuD
 r8Q=
X-IronPort-AV: E=Sophos;i="5.73,334,1583164800"; d="scan'208";a="136874616"
Received: from h199-255-45-15.hgst.com (HELO uls-op-cesaep02.wdc.com)
 ([199.255.45.15])
 by ob1.hgst.iphmx.com with ESMTP; 30 Apr 2020 14:19:29 +0800
IronPort-SDR: a34YltEI4ihLtuNWs/ofLi8x/Q1T1amC7JJ8SqkK6pWYfZL/q9VXf6ilXjFJqcx10eIqBMcCQG
 DkG43tovrvFbc7nNL7REpFet2JSoZ1s+E=
Received: from uls-op-cesaip02.wdc.com ([10.248.3.37])
 by uls-op-cesaep02.wdc.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Apr 2020 23:09:31 -0700
IronPort-SDR: 3izs/i/1yI9+cwXUnqQ4F0QaOuLxgaXkQ2WemSi4GlFSYizPyBjJ6z9frYavBEB3US8lA8lo9b
 lwWj8DfT7fEw==
WDCIronportException: Internal
Received: from ushqq8cg2.ad.shared (HELO yoda.hgst.com) ([10.86.56.160])
 by uls-op-cesaip02.wdc.com with ESMTP; 29 Apr 2020 23:19:27 -0700
From: Atish Patra <atish.patra@wdc.com>
To: grub-devel@gnu.org
Cc: Atish Patra <atish.patra@wdc.com>, Ard Biesheuvel <ardb@kernel.org>,
 leif@nuviainc.com, Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Alexander Graf <agraf@csgraf.de>, Daniel Kiper <dkiper@net-space.pl>,
 Chester Lin <clin@suse.com>
Subject: [PATCH] RISC-V: Update linux image header
Date: Wed, 29 Apr 2020 23:17:05 -0700
Message-Id: <20200430061705.94458-1-atish.patra@wdc.com>
X-Mailer: git-send-email 2.26.2
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=216.71.153.144;
 envelope-from=prvs=3828abc88=atish.patra@wdc.com; helo=esa5.hgst.iphmx.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/04/30 02:19:28
X-ACL-Warn: Detected OS   = FreeBSD 9.x or newer [fuzzy]
X-Received-From: 216.71.153.144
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
X-List-Received-Date: Thu, 30 Apr 2020 06:22:58 -0000

Update the RISC-V Linux kernel image headers as per the current header
defined in Linux kernel.

Reference:
<Linux kernel source>/Documentation/riscv/boot-image-header.rst

Signed-off-by: Atish Patra <atish.patra@wdc.com>
---
 include/grub/riscv32/linux.h | 15 ++++++++-------
 include/grub/riscv64/linux.h | 15 ++++++++-------
 2 files changed, 16 insertions(+), 14 deletions(-)

diff --git a/include/grub/riscv32/linux.h b/include/grub/riscv32/linux.h
index 12f66dbee0ee..706c69087546 100644
--- a/include/grub/riscv32/linux.h
+++ b/include/grub/riscv32/linux.h
@@ -19,20 +19,21 @@
 #ifndef GRUB_RISCV32_LINUX_HEADER
 #define GRUB_RISCV32_LINUX_HEADER 1
 
-#define GRUB_LINUX_RISCV_MAGIC_SIGNATURE 0x52534356 /* 'RSCV' */
+#define GRUB_LINUX_RISCV_MAGIC_SIGNATURE 0x05435352 /* 'RSC\0x5' */
 
-/* From linux/Documentation/riscv/booting.txt */
+/* From linux/Documentation/riscv/boot-image-header.rst */
 struct linux_riscv_kernel_header
 {
   grub_uint32_t code0;		/* Executable code */
   grub_uint32_t code1;		/* Executable code */
-  grub_uint64_t text_offset;	/* Image load offset */
-  grub_uint64_t res0;		/* reserved */
-  grub_uint64_t res1;		/* reserved */
+  grub_uint64_t text_offset;	/* Image load offset, little endian */
+  grub_uint64_t image_size;	/* Effective Image size, little endian */
+  grub_uint64_t flags;		/* kernel flags, little endian */
+  grub_uint32_t version;	/* Version of this header */
+  grub_uint32_t res1;		/* reserved */
   grub_uint64_t res2;		/* reserved */
   grub_uint64_t res3;		/* reserved */
-  grub_uint64_t res4;		/* reserved */
-  grub_uint32_t magic;		/* Magic number, little endian, "RSCV" */
+  grub_uint32_t magic;		/* Magic number, little endian, "RSC\x05" */
   grub_uint32_t hdr_offset;	/* Offset of PE/COFF header */
 };
 
diff --git a/include/grub/riscv64/linux.h b/include/grub/riscv64/linux.h
index 682cd1812aa7..88d5df781899 100644
--- a/include/grub/riscv64/linux.h
+++ b/include/grub/riscv64/linux.h
@@ -19,22 +19,23 @@
 #ifndef GRUB_RISCV64_LINUX_HEADER
 #define GRUB_RISCV64_LINUX_HEADER 1
 
-#define GRUB_LINUX_RISCV_MAGIC_SIGNATURE 0x52534356 /* 'RSCV' */
+#define GRUB_LINUX_RISCV_MAGIC_SIGNATURE 0x05435352 /* 'RSC\0x5' */
 
 #define GRUB_EFI_PE_MAGIC	0x5A4D
 
-/* From linux/Documentation/riscv/booting.txt */
+/* From linux/Documentation/riscv/boot-image-header.rst */
 struct linux_riscv_kernel_header
 {
   grub_uint32_t code0;		/* Executable code */
   grub_uint32_t code1;		/* Executable code */
-  grub_uint64_t text_offset;	/* Image load offset */
-  grub_uint64_t res0;		/* reserved */
-  grub_uint64_t res1;		/* reserved */
+  grub_uint64_t text_offset;	/* Image load offset, little endian */
+  grub_uint64_t image_size;	/* Effective Image size, little endian */
+  grub_uint64_t flags;		/* kernel flags, little endian */
+  grub_uint32_t version;	/* Version of this header */
+  grub_uint32_t res1;		/* reserved */
   grub_uint64_t res2;		/* reserved */
   grub_uint64_t res3;		/* reserved */
-  grub_uint64_t res4;		/* reserved */
-  grub_uint32_t magic;		/* Magic number, little endian, "RSCV" */
+  grub_uint32_t magic;		/* Magic number, little endian, "RSC\x05" */
   grub_uint32_t hdr_offset;	/* Offset of PE/COFF header */
 };
 
-- 
2.26.2


