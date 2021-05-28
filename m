Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lmcBg-00086v-7R
	for mharc-grub-devel@gnu.org; Fri, 28 May 2021 09:06:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49594)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <coffe92@gmail.com>) id 1lmcBZ-0007uU-2D
 for grub-devel@gnu.org; Fri, 28 May 2021 09:05:57 -0400
Received: from mail-lj1-f171.google.com ([209.85.208.171]:33595)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <coffe92@gmail.com>) id 1lmcBU-0002H6-CB
 for grub-devel@gnu.org; Fri, 28 May 2021 09:05:56 -0400
Received: by mail-lj1-f171.google.com with SMTP id o8so5235471ljp.0
 for <grub-devel@gnu.org>; Fri, 28 May 2021 06:05:51 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=7CWDsIV+iByjJYTwho9acMKkS3ZBfGvwQUbR+JMES8o=;
 b=e6j0xpwaJg19vwU1BgY3VuMgktcATV2/sjESe9Gz7Fq/3nKxMXDPqpzBRxtWJ6tWrv
 IRaIPYY9fdL191L0ygeP2rM4GeCQhXo5dgyk6QlLiYP/+swrLCptvZG83sDoknlCcm1b
 yWKiNW1yc/OBCS7EvI6fshsgvgJTXp48zlw9+VUsGUrz4J5xm7CtGSHtpnRb0OYyuJ/U
 9QQlxqgNTWZehtD2a0OtW8er1wGjdvB+hj2vHKH6Vy9fkukk8ePO+JcP406ZFvRuXPN4
 EfVh41f/arP6hs+k1y4dx4es3x60gqNKh7aMPeOqslvKrjF0kqcjjJAlVo5gsbTFtFak
 wY0Q==
X-Gm-Message-State: AOAM530R+RBEF4DPt9MEZxRThybV05cTd03PJVegctXjurPTht+YEQb7
 nMlbRSs7MAbT3WFXAH8PnGhTzaixc04AXgRvzdxiaA==
X-Google-Smtp-Source: ABdhPJxdjV1fRVrq+m/MD5p/KSLEvPJlQS16sPTn5PXb0bMbe4r2gjQLGzfGbhhUGm3S8n49/zNtdg==
X-Received: by 2002:a05:651c:1408:: with SMTP id
 u8mr6372458lje.401.1622207149447; 
 Fri, 28 May 2021 06:05:49 -0700 (PDT)
Received: from localhost.localdomain (109-252-124-217.nat.spd-mgts.ru.
 [109.252.124.217])
 by smtp.gmail.com with ESMTPSA id m25sm468129lfr.288.2021.05.28.06.05.48
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Fri, 28 May 2021 06:05:49 -0700 (PDT)
From: Nikita Ermakov <arei@altlinux.org>
To: GRUB development mailing list <grub-devel@gnu.org>
Cc: Ard Biesheuvel <ard.biesheuvel@arm.com>, Atish Patra <Atish.Patra@wdc.com>,
 Daniel Kiper <dkiper@net-space.pl>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Leif Lindholm <leif.lindholm@linaro.org>,
 Nikita Ermakov <arei@altlinux.org>
Subject: [PATCH 4/8] linux: ignore FDT unless we need to modify it
Date: Fri, 28 May 2021 16:04:53 +0300
Message-Id: <20210528130457.13501-5-arei@altlinux.org>
X-Mailer: git-send-email 2.31.1
In-Reply-To: <20210528130457.13501-1-arei@altlinux.org>
References: <20210528130457.13501-1-arei@altlinux.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=209.85.208.171; envelope-from=coffe92@gmail.com;
 helo=mail-lj1-f171.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, FREEMAIL_ENVFROM_END_DIGIT=0.25,
 FREEMAIL_FORGED_FROMDOMAIN=0.25, FREEMAIL_FROM=0.001,
 HEADER_FROM_DIFFERENT_DOMAINS=0.25, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-List-Received-Date: Fri, 28 May 2021 13:05:57 -0000

From: Ard Biesheuvel <ard.biesheuvel@arm.com>

Now that we implemented supported for the LoadFile2 protocol for initrd
loading, there is no longer a need to pass the initrd parameters via
the device tree. This means there is no longer a reason to update the
device tree in the first place, and so we can ignore it entirely.

The only remaining reason to deal with the devicetree is if we are
using the 'devicetree' command to load one from disk, so tweak the
logic in grub_fdt_install() to take that into account.

Signed-off-by: Ard Biesheuvel <ard.biesheuvel@arm.com>
---
 grub-core/loader/arm64/linux.c | 22 +++++++++++-----------
 grub-core/loader/efi/fdt.c     |  7 +++++--
 2 files changed, 16 insertions(+), 13 deletions(-)

diff --git a/grub-core/loader/arm64/linux.c b/grub-core/loader/arm64/linux.c
index 285422c7b..9e282b666 100644
--- a/grub-core/loader/arm64/linux.c
+++ b/grub-core/loader/arm64/linux.c
@@ -93,21 +93,21 @@ finalize_params_linux (void)
 
   void *fdt;
 
-  fdt = grub_fdt_load (GRUB_EFI_LINUX_FDT_EXTRA_SPACE);
+  /* Set initrd info */
+  if (initrd_start && initrd_end > initrd_start)
+    {
+      fdt = grub_fdt_load (GRUB_EFI_LINUX_FDT_EXTRA_SPACE);
 
-  if (!fdt)
-    goto failure;
+      if (!fdt)
+	goto failure;
 
-  node = grub_fdt_find_subnode (fdt, 0, "chosen");
-  if (node < 0)
-    node = grub_fdt_add_subnode (fdt, 0, "chosen");
+      node = grub_fdt_find_subnode (fdt, 0, "chosen");
+      if (node < 0)
+	node = grub_fdt_add_subnode (fdt, 0, "chosen");
 
-  if (node < 1)
-    goto failure;
+      if (node < 1)
+	goto failure;
 
-  /* Set initrd info */
-  if (initrd_start && initrd_end > initrd_start)
-    {
       grub_dprintf ("linux", "Initrd @ %p-%p\n",
 		    (void *) initrd_start, (void *) initrd_end);
 
diff --git a/grub-core/loader/efi/fdt.c b/grub-core/loader/efi/fdt.c
index c86f283d7..771d455c7 100644
--- a/grub-core/loader/efi/fdt.c
+++ b/grub-core/loader/efi/fdt.c
@@ -89,13 +89,16 @@ grub_fdt_install (void)
   grub_efi_guid_t fdt_guid = GRUB_EFI_DEVICE_TREE_GUID;
   grub_efi_status_t status;
 
+  if (!fdt && !loaded_fdt)
+    return GRUB_ERR_NONE;
+
   b = grub_efi_system_table->boot_services;
-  status = b->install_configuration_table (&fdt_guid, fdt);
+  status = b->install_configuration_table (&fdt_guid, fdt ?: loaded_fdt);
   if (status != GRUB_EFI_SUCCESS)
     return grub_error (GRUB_ERR_IO, "failed to install FDT");
 
   grub_dprintf ("fdt", "Installed/updated FDT configuration table @ %p\n",
-		fdt);
+		fdt ?: loaded_fdt);
   return GRUB_ERR_NONE;
 }
 
-- 
2.31.1


