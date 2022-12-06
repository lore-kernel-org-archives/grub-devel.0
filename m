Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p2SUe-0002o3-EO
	for mharc-grub-devel@gnu.org; Tue, 06 Dec 2022 02:35:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jeremy.szu@canonical.com>)
 id 1p2SUc-0002mj-9B
 for grub-devel@gnu.org; Tue, 06 Dec 2022 02:35:54 -0500
Received: from smtp-relay-canonical-0.canonical.com ([185.125.188.120])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jeremy.szu@canonical.com>)
 id 1p2SUa-0005s1-Gf
 for grub-devel@gnu.org; Tue, 06 Dec 2022 02:35:54 -0500
Received: from localhost (118-163-61-247.hinet-ip.hinet.net [118.163.61.247])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp-relay-canonical-0.canonical.com (Postfix) with ESMTPSA id A35A23F1E1; 
 Tue,  6 Dec 2022 07:35:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1670312150;
 bh=ibwP9HOJhoGx2scxTQIff8NwDdD8E7PTWAcVynrt5p8=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=Zm/YH6Ss6SU7mLmFdbaKhTymowEL7TjHrt1sJ78zc+n5IggWGgphNOBnKYi14ufe/
 kk54Tni4sTu59RD7ECLgGJrB8DLLetf0m7GljGMmgeq9bHc0BgsEw00+HfI4m8T/HI
 Dg1LjLDlQbKgtvOnNbVY9DtsJSd6MWW2HFUzhlqRvsw4XRlQ6LYFi7v5bB7ho3Is0X
 uRdI9mfgiGn8Hi+Kac+tAp+PhERIL4DBxEhlTDQSyIi7BXsxu3ShMPetzbO7npGPTJ
 dFiVB/hFF2VnTbc0iy36SOoFRqbPXY0wZ2DtDLwZ3S2cRyI2WnGRHF9D+Cz3h1yG08
 r+37bYO1CMOuA==
From: Jeremy Szu <jeremy.szu@canonical.com>
To: grub-devel@gnu.org
Cc: Jeremy Su <os369510@gmail.com>
Subject: [PATCH 1/3] grub-core/kern/efi/mm.c fix warning message
Date: Tue,  6 Dec 2022 15:35:19 +0800
Message-Id: <20221206073521.14292-2-jeremy.szu@canonical.com>
X-Mailer: git-send-email 2.38.1
In-Reply-To: <20221206073521.14292-1-jeremy.szu@canonical.com>
References: <20221206073521.14292-1-jeremy.szu@canonical.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=185.125.188.120;
 envelope-from=jeremy.szu@canonical.com;
 helo=smtp-relay-canonical-0.canonical.com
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
X-List-Received-Date: Tue, 06 Dec 2022 07:35:54 -0000

From: Jeremy Su <os369510@gmail.com>

When enable print_memory_map() for debugging, the warning message
presents because of the types. Fix it by adding the macros in
include/grub/efi/api.h.
---
 grub-core/kern/efi/mm.c | 5 ++++-
 include/grub/efi/api.h  | 2 ++
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
index 3705b8b1b..5362247bc 100644
--- a/grub-core/kern/efi/mm.c
+++ b/grub-core/kern/efi/mm.c
@@ -558,7 +558,10 @@ print_memory_map (grub_efi_memory_descriptor_t *memory_map,
        desc < memory_map_end;
        desc = NEXT_MEMORY_DESCRIPTOR (desc, desc_size), i++)
     {
-      grub_printf ("MD: t=%x, p=%llx, v=%llx, n=%llx, a=%llx\n",
+      grub_printf ("MD: t=%x, p=%" PRIxGRUB_EFI_UINT64_T \
+		   ", v=%" PRIxGRUB_EFI_UINT64_T \
+		   ", n=%" PRIxGRUB_EFI_UINT64_T \
+		   ", a=%" PRIxGRUB_EFI_UINT64_T "\n",
 		   desc->type, desc->physical_start, desc->virtual_start,
 		   desc->num_pages, desc->attribute);
     }
diff --git a/include/grub/efi/api.h b/include/grub/efi/api.h
index b1a7259b9..84d5146a5 100644
--- a/include/grub/efi/api.h
+++ b/include/grub/efi/api.h
@@ -569,6 +569,8 @@ typedef grub_uint32_t grub_efi_uint32_t;
 #define PRIuGRUB_EFI_UINT32_T	PRIuGRUB_UINT32_T
 typedef grub_int64_t grub_efi_int64_t;
 typedef grub_uint64_t grub_efi_uint64_t;
+#define PRIxGRUB_EFI_UINT64_T	PRIxGRUB_UINT64_T
+#define PRIuGRUB_EFI_UINT64_T	PRIuGRUB_UINT64_T
 typedef grub_uint8_t grub_efi_char8_t;
 typedef grub_uint16_t grub_efi_char16_t;
 
-- 
2.38.1


