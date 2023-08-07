Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qSzFN-0006Zd-1g
	for mharc-grub-devel@gnu.org; Mon, 07 Aug 2023 08:22:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1qSzFL-0006ZO-92
 for grub-devel@gnu.org; Mon, 07 Aug 2023 08:22:03 -0400
Received: from dfw.source.kernel.org ([2604:1380:4641:c500::1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1qSzFJ-0005kP-CO
 for grub-devel@gnu.org; Mon, 07 Aug 2023 08:22:03 -0400
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits))
 (No client certificate requested)
 by dfw.source.kernel.org (Postfix) with ESMTPS id 862D561927;
 Mon,  7 Aug 2023 12:21:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1334C433C7;
 Mon,  7 Aug 2023 12:21:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1691410918;
 bh=Tqj1nju37vhrfMGyhz6pL75OxCQaR9mC3hrTiZ13kAs=;
 h=From:To:Cc:Subject:Date:From;
 b=OnaHQEZgEy41iGp/0lWI42Wabvrw/aY0SkuoXaN2pznchdUVY8SrAn8ygmH2rTlbq
 t0AOKBCAVK2AO+m7KLMBlvhuVqGL6lXBIPSqxMXEOsyfxRcWm3NIZ/YMJoVinXt3dO
 RFxGbQ+USNyCgfENMVABPaYiR/x0DEJMuSu8vQj9/Z45WzVhzYCmt3dNNXx6UsM0wT
 97ZhAccvqLZdgDRFvz5e9FU6aLhldYkSZ0bFbUFfX6HUBmSN5nkrk2QnCkFohHuLd/
 sA1w5w1Wl8X9hvHUZLeBgHKvJKJCrkD90iLFNaCnojtOTCjGaXet83XSxxrQixO442
 Xk2aIYZ9AobLQ==
From: Ard Biesheuvel <ardb@kernel.org>
To: grub-devel@gnu.org
Cc: Ard Biesheuvel <ardb@kernel.org>, Daniel Kiper <daniel.kiper@oracle.com>,
 Steve McIntyre <steve@einval.com>,
 Julian Andres Klode <julian.klode@canonical.com>
Subject: [PATCH] loader/efi/linux: Implement x86 mixed mode using legacy boot
Date: Mon,  7 Aug 2023 14:21:51 +0200
Message-Id: <20230807122151.216937-1-ardb@kernel.org>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3121; i=ardb@kernel.org;
 h=from:subject; bh=Tqj1nju37vhrfMGyhz6pL75OxCQaR9mC3hrTiZ13kAs=;
 b=owGbwMvMwCFmkMcZplerG8N4Wi2JIeXCw3t9jLc2N5z1vv/6UUfF1N0rrnrdvDpp3eznBWtDm
 Y5tuyvk3VHKwiDGwSArpsgiMPvvu52nJ0rVOs+ShZnDygQyhIGLUwAmcn02I8OcEp2S6s3ZbJwf
 9D3W6Sr++25iuCNXM1Syo+ZPV4hJyQOGv6IWZydW8LfsbbZ7fTTrTfu0M08yXD7sWN+vV9KRwRD
 ezwoA
X-Developer-Key: i=ardb@kernel.org; a=openpgp;
 fpr=F43D03328115A198C90016883D200E9CA6329909
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2604:1380:4641:c500::1;
 envelope-from=ardb@kernel.org; helo=dfw.source.kernel.org
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 07 Aug 2023 12:22:03 -0000

Recent mixed-mode Linux kernels (i.e., v4.0 or newer) can access EFI
runtime services at OS runtime even when the OS was not entered via the
EFI stub. This is because, instead of reverting back to the firmware's
segment selectors, GDTs and IDTs, the 64-bit kernel simply calls 32-bit
runtime services using compatilibity mode (i.e., the same mode used for
32-bit user space) without taking down all interrupt handling, exception
handling etc.

This means that GRUB's legacy x86 boot mode is sufficient to make use of
this: 32-bit i686 builds of GRUB can already boot 64-bit kernels in EFI
enlightened mode (but without going via the EFI stub), and provide all
the metadata that the OS needs to map the EFI runtime regions and call
EFI runtime services successfully.

It does mean that GRUB should not attempt to invoke the firmware's
LoadImage/StartImage methods on kernel builds that it knows cannot be
started natively. So add a check for this in the native EFI boot path,
and fall back to legacy x86 mode in such cases.

Note that in the general case, booting non-native images of the same
native word size (e.g., X64 EFI apps on arm64 firmware) might be
supported by means of emulation, so let's only disallow images that use
a non-native word size. This will also permit booting i686 kernels on
x86_64 builds, although without access to runtime services, as this is
not supported by Linux.

This change on top of 2.12-rc1 is sufficient to boot ordinary Linux
mixed mode builds and get full access to the EFI runtime services.

Cc: Daniel Kiper <daniel.kiper@oracle.com>
Cc: Steve McIntyre <steve@einval.com>
Cc: Julian Andres Klode <julian.klode@canonical.com>
Signed-off-by: Ard Biesheuvel <ardb@kernel.org>
---
 grub-core/loader/efi/linux.c | 5 +++++
 include/grub/efi/pe32.h      | 6 ++++++
 2 files changed, 11 insertions(+)

diff --git a/grub-core/loader/efi/linux.c b/grub-core/loader/efi/linux.c
index ed325f2b0aae2d6f..1d0734e295043df7 100644
--- a/grub-core/loader/efi/linux.c
+++ b/grub-core/loader/efi/linux.c
@@ -120,6 +120,11 @@ grub_arch_efi_linux_load_image_header (grub_file_t file,
         return grub_error (GRUB_ERR_FILE_READ_ERROR, "failed to read COFF image header");
     }
 
+  if (lh->pe_image_header.optional_header.magic != GRUB_PE32_NATIVE_MAGIC)
+    {
+      return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET, "non-native image not supported");
+    }
+
   /*
    * Linux kernels built for any architecture are guaranteed to support the
    * LoadFile2 based initrd loading protocol if the image version is >= 1.
diff --git a/include/grub/efi/pe32.h b/include/grub/efi/pe32.h
index 101859af1ea64237..4e6e9d254bd35c9b 100644
--- a/include/grub/efi/pe32.h
+++ b/include/grub/efi/pe32.h
@@ -267,6 +267,12 @@ struct grub_pe32_section_table
 
 #define GRUB_PE32_SIGNATURE_SIZE 4
 
+#if GRUB_TARGET_SIZEOF_VOID_P == 8
+#define GRUB_PE32_NATIVE_MAGIC			GRUB_PE32_PE64_MAGIC
+#else
+#define GRUB_PE32_NATIVE_MAGIC			GRUB_PE32_PE32_MAGIC
+#endif
+
 struct grub_pe_image_header
 {
   /* This is always PE\0\0.  */
-- 
2.39.2


