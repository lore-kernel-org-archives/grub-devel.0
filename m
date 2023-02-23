Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pVIvv-0006ze-I7
	for mharc-grub-devel@gnu.org; Thu, 23 Feb 2023 16:15:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <raj.khem@gmail.com>)
 id 1pVIvs-0006zO-Df
 for grub-devel@gnu.org; Thu, 23 Feb 2023 16:15:17 -0500
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <raj.khem@gmail.com>)
 id 1pVIvq-0007Sn-Iu
 for grub-devel@gnu.org; Thu, 23 Feb 2023 16:15:16 -0500
Received: by mail-pl1-x636.google.com with SMTP id ko13so15223670plb.13
 for <grub-devel@gnu.org>; Thu, 23 Feb 2023 13:15:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=tYhTgcAyLYOtzs6fMshZEAXRXOwKto3+h8vYZy7RdwQ=;
 b=BbGyCMFH3UPU+zaj68LU5H2sVxD4qWXDG10vlUCmDzC4V1bYdl70km71LiybSlDbaQ
 EoIkUl/JY/h8TqayF+ahL71bwl9aTtoJDKkt4kDAKO2eRgotPzy8slVHVWuW3mTAlQmz
 5K4OOhYn1C5PZHcumQzLN/33EwwFK5JYiMcLkqJ5CbhwoPLkqjsjXYWQCRv7SPfJepmA
 JkztVggmZa63oWXNVn6HhZK4+KgC3H3n/1fPcVMXV5a9n0Lffq0QG9VsOi6y8IxPWcul
 RfSzfIMmgrSMpxBmmHtgEk6hZYXsAeTVgoHJFXiGKbgXarhOFp/gdVKZlzw5R1XXWPJM
 KSNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=tYhTgcAyLYOtzs6fMshZEAXRXOwKto3+h8vYZy7RdwQ=;
 b=0BR+n4yp2Kxj6kAhm8MXTOOVcAwOtHy2+7FBL3BxZ8ID8eqUd1zc2sSa2xBH+Z00PQ
 945A/7SC+sdhuM67TPTUf6NuXyNq904YjTKFL+2LQczcA5i+sRZ81N91PnpuZOz9vQ1A
 3LftwjhwVBDYJSRuW3NyEIQoyI7g3smkC9OT0Q3RIKjWMBPXgTYjNvqU/X7TQHCTjo/I
 DNZJiOfo3/yBMnpEras/QBhuNTG2ca/d0cJ58Fd/k1B3vbJe+YBKfmzO7Su8tpoB5eMh
 imb1kGyzqjCVrHV0T12E/84nriQ2NDgV6SCTYrFtN/T/SrzI7hpZ7vmcuYJ/pG72dBM8
 T6yA==
X-Gm-Message-State: AO0yUKUfv9Ruw35nBXVMBJQSTnccq/fD4gefnw3irUyHkypkFhtdDjqv
 NlLQJjqENqAnjLXB/1h8rQV8TmT9Aj8=
X-Google-Smtp-Source: AK7set//Z4saK4HlHPXK7/LG0F11n/kkYgN/RJSc5XYzfd6ZFGmtuu6Oq5qxqHcjJBn0KytsjdgafA==
X-Received: by 2002:a17:902:d2c9:b0:19a:a9d8:e48a with SMTP id
 n9-20020a170902d2c900b0019aa9d8e48amr14194125plc.22.1677186911318; 
 Thu, 23 Feb 2023 13:15:11 -0800 (PST)
Received: from apollo.hsd1.ca.comcast.net ([2601:646:9181:1cf0::1ac4])
 by smtp.gmail.com with ESMTPSA id
 d19-20020a170902b71300b0019468fe44d3sm1685440pls.25.2023.02.23.13.15.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 23 Feb 2023 13:15:10 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
To: grub-devel@gnu.org
Cc: Khem Raj <raj.khem@gmail.com>
Subject: [PATCH] risc-v: Handle R_RISCV_CALL_PLT reloc
Date: Thu, 23 Feb 2023 13:15:08 -0800
Message-Id: <20230223211508.3558045-1-raj.khem@gmail.com>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::636;
 envelope-from=raj.khem@gmail.com; helo=mail-pl1-x636.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Thu, 23 Feb 2023 21:15:17 -0000

GNU assembler starting 2.40 release always generates R_RISCV_CALL_PLT
reloc for call in assembler [1], similarly llvm does not make
distinction between R_RISCV_CALL_PLT and R_RISCV_CALL [2]

Fixes
grub-mkimage: error: relocation 0x13 is not implemented yet.

[1] https://sourceware.org/git/?p=binutils-gdb.git;a=commit;h=70f35d72ef04cd23771875c1661c9975044a749c
[2] https://reviews.llvm.org/D132530

Signed-off-by: Khem Raj <raj.khem@gmail.com>
---
 grub-core/kern/riscv/dl.c | 1 +
 util/grub-mkimagexx.c     | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/grub-core/kern/riscv/dl.c b/grub-core/kern/riscv/dl.c
index f26b12aaa..896653bb4 100644
--- a/grub-core/kern/riscv/dl.c
+++ b/grub-core/kern/riscv/dl.c
@@ -188,6 +188,7 @@ grub_arch_dl_relocate_symbols (grub_dl_t mod, void *ehdr,
 	  break;
 
 	case R_RISCV_CALL:
+	case R_RISCV_CALL_PLT:
 	  {
 	    grub_uint32_t *abs_place = place;
 	    grub_ssize_t off = sym_addr - (grub_addr_t) place;
diff --git a/util/grub-mkimagexx.c b/util/grub-mkimagexx.c
index a1927e786..c5fb336e9 100644
--- a/util/grub-mkimagexx.c
+++ b/util/grub-mkimagexx.c
@@ -1294,6 +1294,7 @@ SUFFIX (relocate_addrs) (Elf_Ehdr *e, struct section_metadata *smd,
 		     }
 		     break;
 		   case R_RISCV_CALL:
+		   case R_RISCV_CALL_PLT:
 		     {
 		       grub_uint32_t hi20, lo12;
 
@@ -1726,6 +1727,7 @@ translate_relocation_pe (struct translate_context *ctx,
 	case R_RISCV_BRANCH:
 	case R_RISCV_JAL:
 	case R_RISCV_CALL:
+	case R_RISCV_CALL_PLT:
 	case R_RISCV_PCREL_HI20:
 	case R_RISCV_PCREL_LO12_I:
 	case R_RISCV_PCREL_LO12_S:
-- 
2.39.2


