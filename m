Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mY2Kt-0000zM-I6
	for mharc-grub-devel@gnu.org; Wed, 06 Oct 2021 04:31:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58748)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1mY2Ko-0000pL-Uc
 for grub-devel@gnu.org; Wed, 06 Oct 2021 04:31:30 -0400
Received: from smtp-relay-canonical-1.canonical.com ([185.125.188.121]:37430)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1mY2Km-0005XK-DK
 for grub-devel@gnu.org; Wed, 06 Oct 2021 04:31:30 -0400
Received: from workstation5.fritz.box
 (ip-88-152-144-157.hsi03.unitymediagroup.de [88.152.144.157])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-canonical-1.canonical.com (Postfix) with ESMTPSA id 8350140011; 
 Wed,  6 Oct 2021 08:31:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1633509084;
 bh=qPLgXBt9GHGZquFApOOPzUcvNM5NsKN6XRtoEbwVHe4=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=QmnjnboC9Zlu8rFG7Zmj+ZvOjH8BMrRlzI5e6TM6e7SeNnVqm5hdlQxnfN7pE5XuE
 Ba97sfySOVvO2dVrKoMaAjwNaPd5FVhqUUra3R9KX/F5ti5ql9kdPMnfKHSF2aY0To
 sNuC13oQXdT2Yn42MABIHbEhssbU2jpulFjCivYq1MNksRFTXJutpZCkf+Npg9hrul
 MYzOGjTfUaUcmuvbFvALJMbcLndzyMwQuJJO4zPLZhgIka7+mdwSfElIIgUD66g/DZ
 P9NSs/IsaldlCiT2LmopqvMf+JUlWLFWcz/cuix7MD/TvSlFPvuK0vgBxjJF7sBqR9
 u4O2Lo2fnpF2g==
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Andrei Borzenkov <arvidjaar@gmail.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Nikita Ermakov <arei@altlinux.org>,
 Ard Biesheuvel <ard.biesheuvel@arm.com>, Atish Patra <Atish.Patra@wdc.com>,
 Leif Lindholm <leif.lindholm@linaro.org>,
 Andreas Schwab <schwab@linux-m68k.org>,
 GRUB development mailing list <grub-devel@gnu.org>,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Subject: [PATCH 2/2] efi: library function grub_efi_close_protocol()
Date: Wed,  6 Oct 2021 10:30:43 +0200
Message-Id: <20211006083043.9313-3-heinrich.schuchardt@canonical.com>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20211006083043.9313-1-heinrich.schuchardt@canonical.com>
References: <20211006083043.9313-1-heinrich.schuchardt@canonical.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=185.125.188.121;
 envelope-from=heinrich.schuchardt@canonical.com;
 helo=smtp-relay-canonical-1.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 06 Oct 2021 08:31:31 -0000

Create a library function for CloseProtocol() and use it for the SNP
driver.

Signed-off-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
---
 grub-core/kern/efi/efi.c           | 18 ++++++++++++++++++
 grub-core/net/drivers/efi/efinet.c |  8 ++------
 include/grub/efi/efi.h             |  3 +++
 3 files changed, 23 insertions(+), 6 deletions(-)

diff --git a/grub-core/kern/efi/efi.c b/grub-core/kern/efi/efi.c
index 8cff7be02..1d331d858 100644
--- a/grub-core/kern/efi/efi.c
+++ b/grub-core/kern/efi/efi.c
@@ -117,6 +117,24 @@ grub_efi_open_protocol (grub_efi_handle_t handle,
   return interface;
 }
 
+grub_efi_status_t
+grub_efi_close_protocol (grub_efi_handle_t handle,
+			 grub_efi_guid_t *protocol)
+{
+  grub_efi_boot_services_t *b;
+  grub_efi_status_t status;
+
+
+  b = grub_efi_system_table->boot_services;
+  status = efi_call_4 (b->close_protocol,
+		       handle,
+		       protocol,
+		       grub_efi_image_handle,
+		       0);
+
+  return status;
+}
+
 int
 grub_efi_set_text_mode (int on)
 {
diff --git a/grub-core/net/drivers/efi/efinet.c b/grub-core/net/drivers/efi/efinet.c
index 3f2ff03f5..2febbf84a 100644
--- a/grub-core/net/drivers/efi/efinet.c
+++ b/grub-core/net/drivers/efi/efinet.c
@@ -155,9 +155,7 @@ open_card (struct grub_net_card *dev)
 
   if (dev->efi_net)
     {
-      efi_call_4 (grub_efi_system_table->boot_services->close_protocol,
-		  dev->efi_handle, &net_io_guid,
-		  grub_efi_image_handle, 0);
+      grub_efi_close_protocol (dev->efi_handle, &net_io_guid);
       dev->efi_net = NULL;
     }
   /*
@@ -223,9 +221,7 @@ close_card (struct grub_net_card *dev)
 {
   efi_call_1 (dev->efi_net->shutdown, dev->efi_net);
   efi_call_1 (dev->efi_net->stop, dev->efi_net);
-  efi_call_4 (grub_efi_system_table->boot_services->close_protocol,
-	      dev->efi_handle, &net_io_guid,
-	      grub_efi_image_handle, 0);
+  grub_efi_close_protocol (dev->efi_handle, &net_io_guid);
 }
 
 static struct grub_net_card_driver efidriver =
diff --git a/include/grub/efi/efi.h b/include/grub/efi/efi.h
index 83d958f99..12d041f2e 100644
--- a/include/grub/efi/efi.h
+++ b/include/grub/efi/efi.h
@@ -35,6 +35,9 @@ EXPORT_FUNC(grub_efi_locate_handle) (grub_efi_locate_search_type_t search_type,
 void *EXPORT_FUNC(grub_efi_open_protocol) (grub_efi_handle_t handle,
 					   grub_efi_guid_t *protocol,
 					   grub_efi_uint32_t attributes);
+grub_efi_status_t
+EXPORT_FUNC(grub_efi_close_protocol) (grub_efi_handle_t handle,
+				      grub_efi_guid_t *protocol);
 int EXPORT_FUNC(grub_efi_set_text_mode) (int on);
 void EXPORT_FUNC(grub_efi_stall) (grub_efi_uintn_t microseconds);
 void *
-- 
2.32.0


