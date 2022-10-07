Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ogn58-0000fd-Ey
	for mharc-grub-devel@gnu.org; Fri, 07 Oct 2022 09:08:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60744)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <atishp@rivosinc.com>)
 id 1ogj47-0003sf-8P
 for grub-devel@gnu.org; Fri, 07 Oct 2022 04:50:49 -0400
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433]:35366)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <atishp@rivosinc.com>)
 id 1ogj41-0003Mf-18
 for grub-devel@gnu.org; Fri, 07 Oct 2022 04:50:38 -0400
Received: by mail-pf1-x433.google.com with SMTP id i6so4374729pfb.2
 for <grub-devel@gnu.org>; Fri, 07 Oct 2022 01:50:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=rivosinc-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=xE2fzv1iIj+nGSvSAHFu8QAc3tsQntpF4hIBdFSjeQg=;
 b=q76y8esXrq+KRuV13pxht2Z5x3NIOsWFzjYyEUyICu2av69fxONhg8kox5XeIpANh9
 d1ug2GBKfaN8PPMfcEjb/tpKfHBudc8g0XPyjjv8EQYywoItDnY+gJtLjpYlo3baH6ai
 Fkco5C/Fbn4Hv3NYwYd/OU3tZa5Sy9OqLCkiS3Dfsc66GgwZRPC/bETRgAl3/Du6i0cN
 Fz7kM0xWOX84/KxHN5dJI2M0IX25Il1us30/THrpcdHvRHMYfN0Nu3CI1jGCph7m4hia
 ywjtm3YpoAJeKs4L4Qfnha5Ig/azqeP5uyi6jmBpZ2HJ2vj/E/wPVqES9gIjQGm5UvDb
 JCnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=xE2fzv1iIj+nGSvSAHFu8QAc3tsQntpF4hIBdFSjeQg=;
 b=Ql1yZ8VSXUK7lMGC9zzRX83eCmnsjySSf0Etn14hffW95L2geb65gF0uTao3KULjKi
 ZcgqHdnr9FRK4l2R/CjV8Av7RGFMMzCI0z3jl4xbCHqjz/Ku4+DlzPeg1Ok7Lhllum83
 rYzbWpGkbfzoqkmgrR6uvu+QuWhx9MYlFMYksICw8VCa+5l2dbHwyN8N5PO36Yup4QZu
 OefnEa/muP37jzT+F0p4cJslNTu0ykb96H/QkJKPVS+Gbrux4ZSilL902lSlujCXHi0z
 TvtHDWQrJcKsSgG1kwwIYTZU6mRrlQQR54fu/rjuXwxl+STW9VVXbL0gwbSDv1Eh+Tpn
 jNUA==
X-Gm-Message-State: ACrzQf2cvv0OT9FLMbsmjVi7fwBIk7e062oh68QXYG6UkIZajGnuY6KB
 vacnXGzXtSNOs2TKd+ypo8Y0TSAU+PPf5A==
X-Google-Smtp-Source: AMsMyM71e9HuX4mMVqp3rdl+kVNtLum/JCe2ZhlDadbOPXWdZ/Cj1YBVtQqFkWU7EbggqKFVGASdFA==
X-Received: by 2002:a63:698a:0:b0:41c:8dfb:29cb with SMTP id
 e132-20020a63698a000000b0041c8dfb29cbmr3566854pgc.170.1665132635454; 
 Fri, 07 Oct 2022 01:50:35 -0700 (PDT)
Received: from atishp.ba.rivosinc.com ([66.220.2.162])
 by smtp.gmail.com with ESMTPSA id
 y16-20020a1709027c9000b0017f756563bcsm1010519pll.47.2022.10.07.01.50.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 07 Oct 2022 01:50:35 -0700 (PDT)
From: Atish Patra <atishp@rivosinc.com>
To: grub-devel@gnu.org
Cc: Atish Patra <atishp@rivosinc.com>,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
 Ard Biesheuvel <ardb@kernel.org>, Daniel Kiper <daniel.kiper@oracle.com>,
 Fu Wei <tekkamanninja@gmail.com>,
 Leif Lindholm <quic_llindhol@quicinc.com>,
 Nikita Ermakov <arei@altlinux.org>, Atish Patra <atishp@atishpatra.org>,
 Julian Andres Klode <julian.klode@canonical.com>,
 Andreas Schwab <schwab@linux-m68k.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Subject: [v5 PATCH 2/3] RISC-V: Update image header
Date: Fri,  7 Oct 2022 01:50:29 -0700
Message-Id: <20221007085030.341045-3-atishp@rivosinc.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20221007085030.341045-1-atishp@rivosinc.com>
References: <20221007085030.341045-1-atishp@rivosinc.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::433;
 envelope-from=atishp@rivosinc.com; helo=mail-pf1-x433.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 07 Oct 2022 09:07:52 -0400
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 07 Oct 2022 08:50:54 -0000

Update the RISC-V Linux kernel image headers as per the current header.

Reference:
<Linux kernel source>/Documentation/riscv/boot-image-header.rst

474efecb65dc: ("riscv: modify the Image header to improve compatibility with the ARM64 header")

Acked-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Signed-off-by: Atish Patra <atishp@rivosinc.com>
---
 include/grub/riscv32/linux.h | 19 ++++++++++---------
 include/grub/riscv64/linux.h | 19 +++++++++++--------
 2 files changed, 21 insertions(+), 17 deletions(-)

diff --git a/include/grub/riscv32/linux.h b/include/grub/riscv32/linux.h
index 512b777c8a41..f50b1df1e84a 100644
--- a/include/grub/riscv32/linux.h
+++ b/include/grub/riscv32/linux.h
@@ -19,21 +19,22 @@
 #ifndef GRUB_RISCV32_LINUX_HEADER
 #define GRUB_RISCV32_LINUX_HEADER 1
 
-#define GRUB_LINUX_RISCV_MAGIC_SIGNATURE 0x52534356 /* 'RSCV' */
-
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
-  grub_uint64_t res3;		/* reserved */
-  grub_uint64_t res4;		/* reserved */
-  grub_uint32_t magic;		/* Magic number, little endian, "RSCV" */
+  grub_uint64_t magic;		/* magic (RISC-V specifc, deprecated)*/
+  grub_uint32_t magic2;		/* Magic number 2 (to match the ARM64 'magic' field pos) */
   grub_uint32_t hdr_offset;	/* Offset of PE/COFF header */
+
+  struct grub_coff_image_header coff_image_header;
 };
 
 #define linux_arch_kernel_header linux_riscv_kernel_header
diff --git a/include/grub/riscv64/linux.h b/include/grub/riscv64/linux.h
index 3630c30fbf1a..bdcc143c742e 100644
--- a/include/grub/riscv64/linux.h
+++ b/include/grub/riscv64/linux.h
@@ -19,23 +19,26 @@
 #ifndef GRUB_RISCV64_LINUX_HEADER
 #define GRUB_RISCV64_LINUX_HEADER 1
 
-#define GRUB_LINUX_RISCV_MAGIC_SIGNATURE 0x52534356 /* 'RSCV' */
+#include <grub/efi/pe32.h>
 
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
-  grub_uint64_t res3;		/* reserved */
-  grub_uint64_t res4;		/* reserved */
-  grub_uint32_t magic;		/* Magic number, little endian, "RSCV" */
+  grub_uint64_t magic;		/* magic (RISC-V specifc, deprecated)*/
+  grub_uint32_t magic2;		/* Magic number 2 (to match the ARM64 'magic' field pos) */
   grub_uint32_t hdr_offset;	/* Offset of PE/COFF header */
+
+  struct grub_coff_image_header coff_image_header;
 };
 
 #define linux_arch_kernel_header linux_riscv_kernel_header
-- 
2.25.1


