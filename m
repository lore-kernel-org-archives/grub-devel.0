Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oObKc-0006VN-Fg
	for mharc-grub-devel@gnu.org; Thu, 18 Aug 2022 04:56:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50206)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1oObJw-0006FH-L7
 for grub-devel@gnu.org; Thu, 18 Aug 2022 04:56:11 -0400
Received: from dfw.source.kernel.org ([2604:1380:4641:c500::1]:50902)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1oObJs-0001L8-OG
 for grub-devel@gnu.org; Thu, 18 Aug 2022 04:56:08 -0400
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by dfw.source.kernel.org (Postfix) with ESMTPS id DAB0C6122E;
 Thu, 18 Aug 2022 08:56:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2575C433D6;
 Thu, 18 Aug 2022 08:56:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1660812963;
 bh=5nfyW/WvXmrskb2t/kxpxzuMQeCiRSixX3YDgubLvQE=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=fLWV6iD9L01rPiTq0TLBiwT9khqG9ZkTchUTKUvbVOXU4CGAmem7rZRNgr9oHRSoI
 0e1SB7IlEPufWWF8uB8BIO+eKIYM8pFCTSsfwviTrtwGzpQ1X27aKwcMOC+X47sjw4
 3cFNAM6Lk7cEL1UMFj1h0eFqCYhT4u8aF3pvqiyYbAlJxzNjmYM1mqlRLArYrVYdxt
 mkBcNNdSXZfvUweNWyBLQhRQv9Xf6IDE1w06rrmHLlQEVXgbV4xqhEGyH013b7tSYk
 VcFIIiZEdsoXP1q9N8gpwktUtwbOs45FMa/8BNhmwEwk2M7x5CKy4/quu4XQLAzr+V
 GOqmOB99ZNuFA==
From: Ard Biesheuvel <ardb@kernel.org>
To: grub-devel@nongnu.org
Cc: linux-efi@vger.kernel.org, Ard Biesheuvel <ardb@kernel.org>,
 grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>,
 Nikita Ermakov <arei@altlinux.org>, Atish Patra <atishp@atishpatra.org>,
 Huacai Chen <chenhuacai@loongson.cn>,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
 dann frazier <dann.frazier@canonical.com>,
 Julian Andres Klode <julian.klode@canonical.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>
Subject: [PATCH resend 6/9] efi: add definition of LoadFile2 protocol
Date: Thu, 18 Aug 2022 10:55:36 +0200
Message-Id: <20220818085540.2075028-7-ardb@kernel.org>
X-Mailer: git-send-email 2.35.1
In-Reply-To: <20220818085540.2075028-1-ardb@kernel.org>
References: <20220818085540.2075028-1-ardb@kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2286; i=ardb@kernel.org;
 h=from:subject; bh=5nfyW/WvXmrskb2t/kxpxzuMQeCiRSixX3YDgubLvQE=;
 b=owEB7QES/pANAwAKAcNPIjmS2Y8kAcsmYgBi/f6DAPw2MoB/uTn5i+6CZT2mvdSU/hfwn1hRWdMn
 VCq6arSJAbMEAAEKAB0WIQT72WJ8QGnJQhU3VynDTyI5ktmPJAUCYv3+gwAKCRDDTyI5ktmPJOaxC/
 99hIBX0vA48YqcGvCa6tmcmv7ikPSukgHEbnxN5ANQgiAwWoqmjzXLR29f1jiEnZAfAcpkJMUZlGvR
 Ctg5oZRt0mKJ7YErJXe8ojUU44T3kBoRjBFaW/WuvUv068Ls+Q3muNmH5Hy2QgJHt7trMFM39os68j
 xxUbHotHQzwAxk+lDIDIvQR9hhwEQtmVayPLPgFEVaBzA3sNZ2B5qj4ODAvm5Jy9H92ZGKWCwkRAiZ
 qvfyI6Nu6wpI3aqvNeV5eaukwP/Zug8LtaO2ninqoTh0ROFqw78+8y1E/WEF4diVfBXeyEax8nVZlf
 4YI/yQumHDxt7Nzvg74gAll2LQdTQHtFdIz2qhXjEB0eqAaFqh1RFuMkj93N1xiTKDk0qxVbLJYlgs
 uw3B2mCsRUMji9YovXeAcLnqGKEgu658ONFC4zD2Rwun22sJGROE5TPBtdBlW5BrxlZyHaAke8XjVn
 3GwixN3Vx6XnfvBkSwZWwwaW2Xtk7ZxXIZ1jQ8z2Q7dZI=
X-Developer-Key: i=ardb@kernel.org; a=openpgp;
 fpr=F43D03328115A198C90016883D200E9CA6329909
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2604:1380:4641:c500::1;
 envelope-from=ardb@kernel.org; helo=dfw.source.kernel.org
X-Spam_score_int: -71
X-Spam_score: -7.2
X-Spam_bar: -------
X-Spam_report: (-7.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.082,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_HI=-5, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 18 Aug 2022 08:56:13 -0000

Incorporate the EFI_LOAD_FILE2_PROTOCOL GUID and C types from the
UEFI spec.

Reviewed-by: Heinrich Schuchardt <xypron.glpk@gmx.de>
Signed-off-by: Ard Biesheuvel <ardb@kernel.org>
---
 grub-core/commands/efi/lsefi.c |  1 +
 include/grub/efi/api.h         | 15 +++++++++++++++
 2 files changed, 16 insertions(+)

diff --git a/grub-core/commands/efi/lsefi.c b/grub-core/commands/efi/lsefi.c
index f46ba3b49384..c304d25ccdd6 100644
--- a/grub-core/commands/efi/lsefi.c
+++ b/grub-core/commands/efi/lsefi.c
@@ -55,6 +55,7 @@ struct known_protocol
     { GRUB_EFI_ABSOLUTE_POINTER_PROTOCOL_GUID, "absolute pointer" },
     { GRUB_EFI_DRIVER_BINDING_PROTOCOL_GUID, "EFI driver binding" },
     { GRUB_EFI_LOAD_FILE_PROTOCOL_GUID, "load file" },
+    { GRUB_EFI_LOAD_FILE2_PROTOCOL_GUID, "load file2" },
     { GRUB_EFI_SIMPLE_FILE_SYSTEM_PROTOCOL_GUID, "simple FS" },
     { GRUB_EFI_TAPE_IO_PROTOCOL_GUID, "tape I/O" },
     { GRUB_EFI_UNICODE_COLLATION_PROTOCOL_GUID, "unicode collation" },
diff --git a/include/grub/efi/api.h b/include/grub/efi/api.h
index 1ef4046225cb..1077826a3ca1 100644
--- a/include/grub/efi/api.h
+++ b/include/grub/efi/api.h
@@ -149,6 +149,11 @@
     { 0x8E, 0x3F, 0x00, 0xA0, 0xC9, 0x69, 0x72, 0x3B } \
   }
 
+#define GRUB_EFI_LOAD_FILE2_PROTOCOL_GUID \
+  { 0x4006c0c1, 0xfcb3, 0x403e, \
+    { 0x99, 0x6d, 0x4a, 0x6c, 0x87, 0x24, 0xe0, 0x6d } \
+  }
+
 #define GRUB_EFI_SIMPLE_FILE_SYSTEM_PROTOCOL_GUID \
   { 0x0964e5b22, 0x6459, 0x11d2, \
     { 0x8e, 0x39, 0x00, 0xa0, 0xc9, 0x69, 0x72, 0x3b } \
@@ -1749,6 +1754,16 @@ struct grub_efi_rng_protocol
 };
 typedef struct grub_efi_rng_protocol grub_efi_rng_protocol_t;
 
+struct grub_efi_load_file2
+{
+  grub_efi_status_t (*load_file)(struct grub_efi_load_file2 *this,
+                                grub_efi_device_path_t *file_path,
+                                grub_efi_boolean_t boot_policy,
+                                grub_efi_uintn_t *buffer_size,
+                                void *buffer);
+};
+typedef struct grub_efi_load_file2 grub_efi_load_file2_t;
+
 #if (GRUB_TARGET_SIZEOF_VOID_P == 4) || defined (__ia64__) \
   || defined (__aarch64__) || defined (__MINGW64__) || defined (__CYGWIN__) \
   || defined(__riscv)
-- 
2.35.1


