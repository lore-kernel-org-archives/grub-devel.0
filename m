Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oU6G9-00042d-MC
	for mharc-grub-devel@gnu.org; Fri, 02 Sep 2022 08:58:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44384)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1oU6G7-000407-GQ
 for grub-devel@gnu.org; Fri, 02 Sep 2022 08:58:56 -0400
Received: from smtp-relay-canonical-1.canonical.com ([185.125.188.121]:52440)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1oU6G5-00020N-Ki
 for grub-devel@gnu.org; Fri, 02 Sep 2022 08:58:55 -0400
Received: from workstation5.fritz.box
 (ip-084-118-157-002.um23.pools.vodafone-ip.de [84.118.157.2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-canonical-1.canonical.com (Postfix) with ESMTPSA id 8F3FD3FF6C; 
 Fri,  2 Sep 2022 12:58:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1662123529;
 bh=xaKssgsHfkrjo2C83L1dIHWAe5eNqQM6Cf2FIs4C6Ro=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
 b=MwjSVvdT+c7QCmpGICp4uWWqRO212Vn5yMvj1bibEArzGkK1KDBdUK41duJSFhrm7
 1SspJS3ktDqSdAVZep4QMvE00qoZwnyhPT+cHDlw0PyZ7480DGvWjeMAiNnN5dJnED
 OQnd4qTG4aOHzHDAobjC0DFsxNlJfFA/IfORboQ2s3s52mQbqUGkBkfSF/kWsSymHk
 7CB19QvNN3O1aY3NugUDV/mUse55Uj5s3JxfAkufKE+wZgv1oXONOoWzNxcMlN4FLv
 i/9pw4PSce1G6OnWl/NnxJuC2k3LUq28u0NlBp35wWRFiQiSqHysRlqTl2Y58oUuP3
 rYTRUy9k3NPtw==
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: GRUB development <grub-devel@gnu.org>,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Subject: [PATCH 1/1] commands/efi/lsefisystab: Short text for
 EFI_CONFORMANCE_PROFILES_TABLE
Date: Fri,  2 Sep 2022 14:58:45 +0200
Message-Id: <20220902125845.316505-1-heinrich.schuchardt@canonical.com>
X-Mailer: git-send-email 2.37.2
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=185.125.188.121;
 envelope-from=heinrich.schuchardt@canonical.com;
 helo=smtp-relay-canonical-1.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Fri, 02 Sep 2022 12:58:56 -0000

The EFI_CONFORMANCE_PROFILES_TABLE_GUID is used for a table of GUIDs for
conformance profiles (cf. UEFI specification 2.10,
4.6.5 EFI_CONFORMANCE_PROFILE_TABLE).

The lsefisystab command is used to display installed EFI configuration
tables. Currently it only shows the GUID but not a short text for the
table.

Provide a short text for the EFI_CONFORMANCE_PROFILES_TABLE_GUID.

Signed-off-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
---
 grub-core/commands/efi/lsefisystab.c | 1 +
 include/grub/efi/api.h               | 5 +++++
 2 files changed, 6 insertions(+)

diff --git a/grub-core/commands/efi/lsefisystab.c b/grub-core/commands/efi/lsefisystab.c
index f24906be6..90b9c93a5 100644
--- a/grub-core/commands/efi/lsefisystab.c
+++ b/grub-core/commands/efi/lsefisystab.c
@@ -37,6 +37,7 @@ static const struct guid_mapping guid_mappings[] =
   {
     { GRUB_EFI_ACPI_20_TABLE_GUID, "ACPI-2.0"},
     { GRUB_EFI_ACPI_TABLE_GUID, "ACPI-1.0"},
+    { GRUB_EFI_CONFORMANCE_PROFILES_TABLE_GUID, "CONFORMANCE PROFILES"},
     { GRUB_EFI_CRC32_GUIDED_SECTION_EXTRACTION_GUID,
       "CRC32 GUIDED SECTION EXTRACTION"},
     { GRUB_EFI_DEBUG_IMAGE_INFO_TABLE_GUID, "DEBUG IMAGE INFO"},
diff --git a/include/grub/efi/api.h b/include/grub/efi/api.h
index 1ef404622..634677d9c 100644
--- a/include/grub/efi/api.h
+++ b/include/grub/efi/api.h
@@ -294,6 +294,11 @@
     { 0x9c, 0x10, 0x8b, 0x97, 0xa8, 0x3f, 0xfd, 0xfa } \
   }
 
+#define GRUB_EFI_CONFORMANCE_PROFILES_TABLE_GUID \
+ { 0x36122546, 0xf7e7, 0x4c8f, \
+   { 0xbd, 0x9b, 0xeb, 0x85, 0x25, 0xb5, 0x0c, 0x0b } \
+ }
+
 #define GRUB_EFI_DEBUG_IMAGE_INFO_TABLE_GUID \
   { 0x49152e77, 0x1ada, 0x4764, \
     { 0xb7, 0xa2, 0x7a, 0xfe, 0xfe, 0xd9, 0x5e, 0x8b } \
-- 
2.37.2


