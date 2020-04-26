Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jSn9D-0001A5-LG
	for mharc-grub-devel@gnu.org; Sun, 26 Apr 2020 15:41:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49726)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <prvs=37805c48d=atish.patra@wdc.com>)
 id 1jSn9A-00018C-Am
 for grub-devel@gnu.org; Sun, 26 Apr 2020 15:41:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.90_1)
 (envelope-from <prvs=37805c48d=atish.patra@wdc.com>)
 id 1jSn99-0002Aq-Ou
 for grub-devel@gnu.org; Sun, 26 Apr 2020 15:41:00 -0400
Received: from esa4.hgst.iphmx.com ([216.71.154.42]:29718)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <prvs=37805c48d=atish.patra@wdc.com>)
 id 1jSn98-00024w-6H
 for grub-devel@gnu.org; Sun, 26 Apr 2020 15:40:59 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
 d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
 t=1587930058; x=1619466058;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=6b0H/rquU9QV54UGdBI4KqZeU8NJkJE5zt6PyDT9/Xg=;
 b=R2rTRhu/Djh92J83d3ozi9vMnDuHkbwuI1AJ+f9sjs8d1A0EKgjrJOzd
 kaR5/kSeCsz+J5FG2Q+WdtZGyznMQJF2dqDb+B6HyRVvH4anJOnstyBZE
 g+3HL8aSmRQQRHUld3VYstYr+03hjwWZkrYIojjIuIfV5FxTqO0OcWF7M
 kqTNyNnunn3clGpam6spov0Bs805Cu5CofKTk/WO+nPIyZbJz2vq/aKpt
 OWP3wCtzmehCYEICWC2cvg+HpYKJE4J6mrQZEjKNUbaAtqplVAjhy9a3v
 htSPByAjJWpfFboyJrD0tlnP/NgL7u7VXsWF1nvNfFGfOuvdXTBgInoy4 A==;
IronPort-SDR: XY3V+5cISk+BLX7Hg97Pn45UTSrqYYm8nlL8d7wipmF+HRfBoQz4B8gHcun4xooGKB2KVmkYhK
 VRYTftdd3DVuXH8Fi6XuRzzkkqnjzd99xqpwIZ33UdrrhJ3OCXDgXBylHTmkoAbXkeNVgvtyZl
 2keONmRh3K41XWs8b0P4FvUkPrJg3HWoOQCNL6OGJiyBl2ioykMNpCAnKjxgey08x6XIQhmyhN
 RpY0NIWILongh60GXhNR3Gyq8KKd0nBUwOEvEvMnAi+yQ+CTlXNS5OAIB9ibbqZLr4r/KEBVj4
 UuY=
X-IronPort-AV: E=Sophos;i="5.73,321,1583164800"; d="scan'208";a="136202491"
Received: from h199-255-45-14.hgst.com (HELO uls-op-cesaep01.wdc.com)
 ([199.255.45.14])
 by ob1.hgst.iphmx.com with ESMTP; 27 Apr 2020 03:40:46 +0800
IronPort-SDR: OdPU/cWPsdgHvnEnNVLPqfOyvC76iZQ2TnCcxed7CnnpNv9+LDcrJvYsN1sDSurXcpZwsEUrp+
 rXdGy0c+Qevo5zx0V7Wg9heQi3mZTqGaI=
Received: from uls-op-cesaip02.wdc.com ([10.248.3.37])
 by uls-op-cesaep01.wdc.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 26 Apr 2020 12:31:29 -0700
IronPort-SDR: WuB0bFdQ39e6AgwUQz6X5ySH/KlVYfCQWMaUL3eYfFJ6+Wbr3CuWp1AEWHMuLDqEftysFJulcL
 YwkmSS4i7nUg==
WDCIronportException: Internal
Received: from usa002703.ad.shared (HELO yoda.hgst.com) ([10.86.56.73])
 by uls-op-cesaip02.wdc.com with ESMTP; 26 Apr 2020 12:40:45 -0700
From: Atish Patra <atish.patra@wdc.com>
To: grub-devel@gnu.org
Cc: Atish Patra <atish.patra@wdc.com>, Ard Biesheuvel <ardb@kernel.org>,
 David Abdurachmanov <david.abdurachmanov@sifive.com>, leif@nuviainc.com,
 Heinrich Schuchardt <xypron.glpk@gmx.de>, Alexander Graf <agraf@csgraf.de>,
 Daniel Kiper <dkiper@net-space.pl>, Chester Lin <clin@suse.com>
Subject: [PATCH RFC/RFT 2/3] RISC-V: Update image header
Date: Sun, 26 Apr 2020 12:40:06 -0700
Message-Id: <20200426194007.382925-3-atish.patra@wdc.com>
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
X-List-Received-Date: Sun, 26 Apr 2020 19:41:02 -0000

Update the RISC-V Linux kernel image headers as per the current header.

Reference:
<Linux kernel source>/Documentation/riscv/boot-image-header.rst

Signed-off-by: Atish Patra <atish.patra@wdc.com>
---
 include/grub/riscv32/linux.h | 15 ++++++++-------
 include/grub/riscv64/linux.h | 15 ++++++++-------
 2 files changed, 16 insertions(+), 14 deletions(-)

diff --git a/include/grub/riscv32/linux.h b/include/grub/riscv32/linux.h
index 512b777c8a41..de0dbdcd1be5 100644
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
index 3630c30fbf1a..7c28bc92278e 100644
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
2.25.1


