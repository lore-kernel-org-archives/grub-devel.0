Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lP4xT-0006z2-UL
	for mharc-grub-devel@gnu.org; Wed, 24 Mar 2021 10:58:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59096)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <arei@arei.office.basealt.ru>)
 id 1lP4xQ-0006od-2G
 for grub-devel@gnu.org; Wed, 24 Mar 2021 10:58:04 -0400
Received: from [193.43.10.250] (port=50520 helo=arei.office.basealt.ru)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <arei@arei.office.basealt.ru>) id 1lP4xN-0005mX-Eh
 for grub-devel@gnu.org; Wed, 24 Mar 2021 10:58:03 -0400
Received: by arei.office.basealt.ru (Postfix, from userid 500)
 id 636D0443FA0; Wed, 24 Mar 2021 17:50:41 +0300 (MSK)
From: Nikita Ermakov <arei@altlinux.org>
To: grub-devel@gnu.org
Cc: Nikita Ermakov <arei@altlinux.org>
Subject: [PATCH 1/2] RISC-V: Update magic number
Date: Wed, 24 Mar 2021 17:50:27 +0300
Message-Id: <20210324145028.2867714-2-arei@altlinux.org>
X-Mailer: git-send-email 2.25.4
In-Reply-To: <20210324145028.2867714-1-arei@altlinux.org>
References: <20210324145028.2867714-1-arei@altlinux.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 193.43.10.250 (failed)
Received-SPF: none client-ip=193.43.10.250;
 envelope-from=arei@arei.office.basealt.ru; helo=arei.office.basealt.ru
X-Spam_score_int: -8
X-Spam_score: -0.9
X-Spam_bar: /
X-Spam_report: (-0.9 / 5.0 requ) BAYES_00=-1.9,
 HEADER_FROM_DIFFERENT_DOMAINS=0.249, NO_DNS_FOR_FROM=0.001, RDNS_NONE=0.793,
 SPF_HELO_NONE=0.001, SPF_NONE=0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Wed, 24 Mar 2021 14:58:04 -0000

The image header for riscv in the kernel was modified to improve
compatibility with the ARM64 header.

Signed-off-by: Nikita Ermakov <arei@altlinux.org>
---
 include/grub/riscv32/linux.h | 4 ++--
 include/grub/riscv64/linux.h | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/include/grub/riscv32/linux.h b/include/grub/riscv32/linux.h
index 512b777c8..5718bf569 100644
--- a/include/grub/riscv32/linux.h
+++ b/include/grub/riscv32/linux.h
@@ -19,7 +19,7 @@
 #ifndef GRUB_RISCV32_LINUX_HEADER
 #define GRUB_RISCV32_LINUX_HEADER 1
 
-#define GRUB_LINUX_RISCV_MAGIC_SIGNATURE 0x52534356 /* 'RSCV' */
+#define GRUB_LINUX_RISCV_MAGIC_SIGNATURE 0x05435352 /* little endian, 'RSC\x05' */
 
 /* From linux/Documentation/riscv/booting.txt */
 struct linux_riscv_kernel_header
@@ -32,7 +32,7 @@ struct linux_riscv_kernel_header
   grub_uint64_t res2;		/* reserved */
   grub_uint64_t res3;		/* reserved */
   grub_uint64_t res4;		/* reserved */
-  grub_uint32_t magic;		/* Magic number, little endian, "RSCV" */
+  grub_uint32_t magic;		/* Magic number, little endian, "RSC\x05" */
   grub_uint32_t hdr_offset;	/* Offset of PE/COFF header */
 };
 
diff --git a/include/grub/riscv64/linux.h b/include/grub/riscv64/linux.h
index 3630c30fb..a57fa0c81 100644
--- a/include/grub/riscv64/linux.h
+++ b/include/grub/riscv64/linux.h
@@ -19,7 +19,7 @@
 #ifndef GRUB_RISCV64_LINUX_HEADER
 #define GRUB_RISCV64_LINUX_HEADER 1
 
-#define GRUB_LINUX_RISCV_MAGIC_SIGNATURE 0x52534356 /* 'RSCV' */
+#define GRUB_LINUX_RISCV_MAGIC_SIGNATURE 0x05435352 /* little endian, 'RSC\x05' */
 
 #define GRUB_EFI_PE_MAGIC	0x5A4D
 
@@ -34,7 +34,7 @@ struct linux_riscv_kernel_header
   grub_uint64_t res2;		/* reserved */
   grub_uint64_t res3;		/* reserved */
   grub_uint64_t res4;		/* reserved */
-  grub_uint32_t magic;		/* Magic number, little endian, "RSCV" */
+  grub_uint32_t magic;		/* Magic number, little endian, "RSC\x05" */
   grub_uint32_t hdr_offset;	/* Offset of PE/COFF header */
 };
 
-- 
2.25.4


