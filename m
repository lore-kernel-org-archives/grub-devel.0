Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oiEMT-0005rR-Tn
	for mharc-grub-devel@gnu.org; Tue, 11 Oct 2022 08:27:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37366)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chris.coulson@canonical.com>)
 id 1oiEMQ-0005pA-Nq
 for grub-devel@gnu.org; Tue, 11 Oct 2022 08:27:51 -0400
Received: from smtp-relay-canonical-0.canonical.com ([185.125.188.120]:37292)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chris.coulson@canonical.com>)
 id 1oiEMI-0008JX-WC
 for grub-devel@gnu.org; Tue, 11 Oct 2022 08:27:50 -0400
Received: from localhost.localdomain
 (host31-48-139-223.range31-48.btcentralplus.com [31.48.139.223])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-canonical-0.canonical.com (Postfix) with ESMTPSA id 0BF073F092; 
 Tue, 11 Oct 2022 12:27:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1665491253;
 bh=9Dmuob7mXvgZxZpYFSChRkRqwHOt8ffNV+adbtx935c=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
 b=q9VMBHUo3li68Zz+QIv0mI4aEKUMPz9qs9l4cmh17BuP+GEAPyvnSU5Lj6X95hlcs
 2w7dILTo9jzTAPG2aXI2SNtu2aC5X6YPyBzswi+YdZJ/VrcJY4ib23kPTWQg7RYHy6
 upuycEfiAvLOQqWUegziG+xMWWCT9Wz8Mqlm2/RfNED+D//TuQiXdLNJqsirQahFLH
 qcIunSiqcxn6GhOHsi4qORVfijc49bZPXZQmnI0H72MtMckLPwj0IbHtpH0neigvob
 8jRLx5xrH8OTrbkv1Gnou0/fMpMCeeQxgvxe+TaifVwgGcuLsUrzue3mmJqFJ0RPeZ
 cdQw91pZVqB4A==
From: Chris Coulson <chris.coulson@canonical.com>
To: grub-devel@gnu.org
Cc: Chris Coulson <chris.coulson@canonical.com>
Subject: [PATCH] efi: compile kernel.img with -fshort-wchar on all EFI targets
Date: Tue, 11 Oct 2022 13:26:33 +0100
Message-Id: <20221011122633.3361046-1-chris.coulson@canonical.com>
X-Mailer: git-send-email 2.35.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=185.125.188.120;
 envelope-from=chris.coulson@canonical.com;
 helo=smtp-relay-canonical-0.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 11 Oct 2022 12:27:52 -0000

The stack check logs a console message on failure, and the EFI API expects
a NULL terminated UCS-2 string. In order to define a UCS-2 string literal,
kernel.img on amd64 and i386 EFI targets is built with -fshort-wchar.

Also compile kernel.img on other EFI targets with -fshort-wchar.

Fixes: 37ddd94 (kern/efi/init: Log a console error during a stack check
failure)

Signed-off-by: Chris Coulson <chris.coulson@canonical.com>
---
 grub-core/Makefile.core.def | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index 5212dfab1..98714c68d 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -61,15 +61,19 @@ kernel = {
   ia64_efi_ldflags = '-Wl,-r';
   ia64_efi_stripflags = '--strip-unneeded -K start -R .note -R .comment -R .note.gnu.gold-version';
 
+  arm_efi_cflags           = '-fshort-wchar';
   arm_efi_ldflags          = '-Wl,-r';
   arm_efi_stripflags       = '--strip-unneeded -K start -R .note -R .comment -R .note.gnu.gold-version';
 
+  arm64_efi_cflags           = '-fshort-wchar';
   arm64_efi_ldflags          = '-Wl,-r';
   arm64_efi_stripflags       = '--strip-unneeded -K start -R .note -R .comment -R .note.gnu.gold-version -R .eh_frame';
 
+  riscv32_efi_cflags       = '-fshort-wchar';
   riscv32_efi_ldflags      = '-Wl,-r';
   riscv32_efi_stripflags   = '--strip-unneeded -K start -R .note -R .comment -R .note.gnu.gold-version -R .eh_frame';
 
+  riscv64_efi_cflags       = '-fshort-wchar';
   riscv64_efi_ldflags      = '-Wl,-r';
   riscv64_efi_stripflags   = '--strip-unneeded -K start -R .note -R .comment -R .note.gnu.gold-version -R .eh_frame';
 
-- 
2.35.1


