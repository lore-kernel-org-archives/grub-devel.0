Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1okruu-0007Qh-GF
	for mharc-grub-devel@gnu.org; Tue, 18 Oct 2022 15:06:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:47142)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1okruW-0007NX-PT
 for grub-devel@gnu.org; Tue, 18 Oct 2022 15:05:59 -0400
Received: from ams.source.kernel.org ([2604:1380:4601:e00::1]:47382)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1okru9-0000ZS-1f
 for grub-devel@gnu.org; Tue, 18 Oct 2022 15:05:39 -0400
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by ams.source.kernel.org (Postfix) with ESMTPS id 12692B81EC9;
 Tue, 18 Oct 2022 19:05:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92F6BC433D6;
 Tue, 18 Oct 2022 19:05:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1666119922;
 bh=k+VKFarY10HApE/c7PVIhk4cklWBzSLMunUKeSKmuDo=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=XleRZhWZ2JwD21gTEQSr1b9Okw2ruGbs7LfYxTpP6AJady7Ew7eolikXlLOMjDU0F
 VkYFalKHr9zfHUfQnmm4sUWqPBQY322ZifKJiczvVaLnzN5+F1YdKR+ktmJSXXuqyL
 fM290fxbw8fS6DRKTDtcHtNdUFVoc5FJXHS8xZWIE5OqODToWU00/JV1n8ysuEwNT3
 nk+976rD5rV86z7lrm5fER/nSacrV3Nkg+xoZkyznhT4Vxb2s4NG88TbbLUJCMP9z7
 jMN/tMQWSeGyywsYumzrfwzV9SVKfMP5bwyuhfRhkjvyEFqSuQSA1sFsz3L4SJbOMs
 smj/4SUPy5rGg==
From: Ard Biesheuvel <ardb@kernel.org>
To: grub-devel@gnu.org
Cc: Ard Biesheuvel <ardb@kernel.org>, Daniel Kiper <daniel.kiper@oracle.com>,
 Leif Lindholm <quic_llindhol@quicinc.com>,
 Nikita Ermakov <arei@altlinux.org>, Atish Patra <atishp@atishpatra.org>,
 Huacai Chen <chenhuacai@loongson.cn>,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
 dann frazier <dann.frazier@canonical.com>,
 Julian Andres Klode <julian.klode@canonical.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Subject: [PATCH v5 1/6] efi: move MS-DOS stub out of generic PE header
 definition
Date: Tue, 18 Oct 2022 21:05:02 +0200
Message-Id: <20221018190508.177568-2-ardb@kernel.org>
X-Mailer: git-send-email 2.35.1
In-Reply-To: <20221018190508.177568-1-ardb@kernel.org>
References: <20221018190508.177568-1-ardb@kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3325; i=ardb@kernel.org;
 h=from:subject; bh=k+VKFarY10HApE/c7PVIhk4cklWBzSLMunUKeSKmuDo=;
 b=owEB7QES/pANAwAKAcNPIjmS2Y8kAcsmYgBjTvjaN6Akdbi3PfbZm4bXtkDkvbXMwvx2e5yWZ/ZC
 pq2zXE6JAbMEAAEKAB0WIQT72WJ8QGnJQhU3VynDTyI5ktmPJAUCY0742gAKCRDDTyI5ktmPJCzqC/
 4qWI7cflTXGxzemTHRHOek4xsWTVpf5Dx0Sv4q5lzNDdXsUgbJTzgGvlY8SQ4SHWWZeHYVJL+PNkYI
 63ZYwkcdeRmRJOwmoI5zxhUK7jvyqTubRB2QlA8GIU9jHaxKnf5MtLhFJNfLawY6M1kkJl2D79ZzBa
 rRmaPUg6o6dmArB0nnv/gXy55DjX3Mqj6L4+KSATP6WrHarkMkoD2Nd8eEbDuUY6SPzzLYaZXf/yeL
 x3Ds1zV0Kq58iSemUH4v5ifV9d4Vi79rEmjIWcb8f4kzPWcuyWA94Lgmv1atTKCxELxwIoIXx/r9Em
 an/W5ipSr37I3hk86UEGfZl50L55rn1I609N5s9AFH7qrhlu5TaF9bFnhi57760KQAqQbJqI8SaTNY
 kVfITZV3+NIZJgko9zD7dh/dYUIlT8cGnxpzccvRc1jB4lagonLVcZvLiJmS62gax42hwFf88WWFRx
 QY2rqy10n9iUMhMxYyf3mxKGUMmSKvMTA3pvFxkosX1oI=
X-Developer-Key: i=ardb@kernel.org; a=openpgp;
 fpr=F43D03328115A198C90016883D200E9CA6329909
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2604:1380:4601:e00::1;
 envelope-from=ardb@kernel.org; helo=ams.source.kernel.org
X-Spam_score_int: -73
X-Spam_score: -7.4
X-Spam_bar: -------
X-Spam_report: (-7.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.256,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_HI=-5, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 18 Oct 2022 19:06:01 -0000

The PE/COFF spec permits the COFF signature and file header to appear
anywhere in the file, and the actual offset is recorded in 4 byte
little endian field at offset 0x3c of the image.

When GRUB is emitted as a PE/COFF binary, we reuse the 128 byte MS-DOS
stub (even for non-x86 architectures), putting the COFF signature and
file header at offset 0x80. However, other PE/COFF images may use
different values, and non-x86 Linux kernels use an offset of 0x40
instead.

So let's get rid of the grub_pe32_header struct from pe32.h, given that
it does not represent anything defined by the PE/COFF spec. Instead,
introduce a minimal struct grub_msdos_image_header type based on the
PE/COFF spec's description of the image header, and use the offset
recorded at file position 0x3c to discover the actual location of the PE
signature and the COFF image header.

The remaining fields are moved into a struct grub_pe_image_header,
which we will use later to access COFF header fields of arbitrary
images (and which may therefore appear at different offsets)

Signed-off-by: Ard Biesheuvel <ardb@kernel.org>
---
 grub-core/kern/efi/efi.c |  8 ++++++--
 include/grub/efi/pe32.h  | 16 ++++++++++++----
 2 files changed, 18 insertions(+), 6 deletions(-)

diff --git a/grub-core/kern/efi/efi.c b/grub-core/kern/efi/efi.c
index e8a976a22f15..cf49d6357e00 100644
--- a/grub-core/kern/efi/efi.c
+++ b/grub-core/kern/efi/efi.c
@@ -302,7 +302,8 @@ grub_addr_t
 grub_efi_modules_addr (void)
 {
   grub_efi_loaded_image_t *image;
-  struct grub_pe32_header *header;
+  struct grub_msdos_image_header *header;
+  struct grub_pe_image_header *pe_image_header;
   struct grub_pe32_coff_header *coff_header;
   struct grub_pe32_section_table *sections;
   struct grub_pe32_section_table *section;
@@ -314,7 +315,10 @@ grub_efi_modules_addr (void)
     return 0;
 
   header = image->image_base;
-  coff_header = &(header->coff_header);
+  pe_image_header
+    = (struct grub_pe_image_header *) ((char *) header
+                                       + header->pe_image_header_offset);
+  coff_header = &(pe_image_header->coff_header);
   sections
     = (struct grub_pe32_section_table *) ((char *) coff_header
 					  + sizeof (*coff_header)
diff --git a/include/grub/efi/pe32.h b/include/grub/efi/pe32.h
index 0ed8781f0376..98c4ff177e19 100644
--- a/include/grub/efi/pe32.h
+++ b/include/grub/efi/pe32.h
@@ -48,6 +48,17 @@
 
 #define GRUB_PE32_MAGIC			0x5a4d
 
+struct grub_msdos_image_header
+{
+  /* This is always 'MZ'. (GRUB_PE32_MAGIC)  */
+  grub_uint16_t msdos_magic;
+
+  grub_uint16_t reserved[29];
+
+  /* The file offset of the PE image header. */
+  grub_uint32_t pe_image_header_offset;
+};
+
 /* According to the spec, the minimal alignment is 512 bytes...
    But some examples (such as EFI drivers in the Intel
    Sample Implementation) use 32 bytes (0x20) instead, and it seems
@@ -254,11 +265,8 @@ struct grub_pe32_section_table
 
 #define GRUB_PE32_SIGNATURE_SIZE 4
 
-struct grub_pe32_header
+struct grub_pe_image_header
 {
-  /* This should be filled in with GRUB_PE32_MSDOS_STUB.  */
-  grub_uint8_t msdos_stub[GRUB_PE32_MSDOS_STUB_SIZE];
-
   /* This is always PE\0\0.  */
   char signature[GRUB_PE32_SIGNATURE_SIZE];
 
-- 
2.35.1


