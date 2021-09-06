Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mN7Sj-0005Zk-Fu
	for mharc-grub-devel@gnu.org; Mon, 06 Sep 2021 01:46:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45730)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1mN7Se-0005VD-HN
 for grub-devel@gnu.org; Mon, 06 Sep 2021 01:46:29 -0400
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d]:38441)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1mN7Sb-0004Je-3J
 for grub-devel@gnu.org; Mon, 06 Sep 2021 01:46:28 -0400
Received: by mail-pf1-x42d.google.com with SMTP id s29so4768860pfw.5
 for <grub-devel@gnu.org>; Sun, 05 Sep 2021 22:46:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axtens.net; s=google;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=CKELD7f8bHZEBaiO5dtxHo4ZImge5r5hHzpYzfj/lRU=;
 b=paGLeggJls4k4mK2hH1BMrBHNBoNTV1ut5ixir4dZ2ACY+DW9rJr4Yo4j1L9QThPJ4
 3552KMjt0/aINeUA1a/8RMMMQXAYptULFeI+Dn1KtUd5Byd7QqdrDHTBw1Uj1pBxHdoe
 3ZHopnVvhKuadEGmuubnyeRjBMn8CqKw2CE9s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=CKELD7f8bHZEBaiO5dtxHo4ZImge5r5hHzpYzfj/lRU=;
 b=QAsRT8LzsFvuSaAdQZ6sRCkZNT1b9RD6yOsW+amFoAtG0zOGCZQws0sFzEjvJTdT8H
 uifd7njjkff27pc4IIsWArIt29QWcARYAu2D/tJP4GpUUZq0pyj8a1Hcv3zlevYyWg/j
 mM7BLmIe2YfxozhU5+vZDvu+jy8EkmhnAtkyCQF1YXNRo+NMqaWaEA0EYylfnd0XLnWH
 smKmJddbEGkF4Am3VmfLp6CAIPtyS6X6CVJf6RIUYKScY4lFmYVq4sR7PYTrZna47eVX
 8h/RQ0NIzLQIbbQzHOmyIe+HjvP4nxI/OS7YqcFSFxhoBJofydJXaJmYhsvNvJiwwaTS
 oaMg==
X-Gm-Message-State: AOAM532kGWCy/K/xF0cDUmtTPdf45FWBTYVM7cW7d/rqNza/mFsIpAaO
 O939IBKX/Qd3ctV5ChLsiTTMEfTUuSoKvw==
X-Google-Smtp-Source: ABdhPJyCJXMGpKcdIFbqZLuJenODgcTZHPj97NwdU2R2fM3ThUWJ6tz/c67tvy2f2gqL9ebM3PHKmQ==
X-Received: by 2002:a63:4917:: with SMTP id w23mr10603053pga.344.1630907183474; 
 Sun, 05 Sep 2021 22:46:23 -0700 (PDT)
Received: from localhost ([2001:4479:e200:df00:dadc:1c0c:1283:1cdb])
 by smtp.gmail.com with ESMTPSA id t15sm7302546pgk.13.2021.09.05.22.46.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 05 Sep 2021 22:46:23 -0700 (PDT)
From: Daniel Axtens <dja@axtens.net>
To: grub-devel@gnu.org
Cc: Daniel Axtens <dja@axtens.net>
Subject: [PATCH 2/5] powerpc: remove GRUB_IEEE1275_FLAG_FORCE_CLAIM
Date: Mon,  6 Sep 2021 15:46:12 +1000
Message-Id: <20210906054615.217738-2-dja@axtens.net>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <20210906054615.217738-1-dja@axtens.net>
References: <20210906054615.217738-1-dja@axtens.net>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42d;
 envelope-from=dja@axtens.net; helo=mail-pf1-x42d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 06 Sep 2021 05:46:30 -0000

Open Hack'Ware was the only user. It added a lot of complexity.

Signed-off-by: Daniel Axtens <dja@axtens.net>
---
 grub-core/kern/ieee1275/init.c            |  6 +-----
 grub-core/lib/ieee1275/relocator.c        |  4 ----
 grub-core/loader/powerpc/ieee1275/linux.c | 14 --------------
 include/grub/ieee1275/ieee1275.h          | 10 ----------
 4 files changed, 1 insertion(+), 33 deletions(-)

diff --git a/grub-core/kern/ieee1275/init.c b/grub-core/kern/ieee1275/init.c
index c5d091689f29..8d944dae083e 100644
--- a/grub-core/kern/ieee1275/init.c
+++ b/grub-core/kern/ieee1275/init.c
@@ -205,11 +205,7 @@ grub_claim_heap (void)
 {
   unsigned long total = 0;
 
-  if (grub_ieee1275_test_flag (GRUB_IEEE1275_FLAG_FORCE_CLAIM))
-    heap_init (GRUB_IEEE1275_STATIC_HEAP_START, GRUB_IEEE1275_STATIC_HEAP_LEN,
-	       1, &total);
-  else
-    grub_machine_mmap_iterate (heap_init, &total);
+  grub_machine_mmap_iterate (heap_init, &total);
 }
 #endif
 
diff --git a/grub-core/lib/ieee1275/relocator.c b/grub-core/lib/ieee1275/relocator.c
index c6dd8facb02a..d1bb45c75e69 100644
--- a/grub-core/lib/ieee1275/relocator.c
+++ b/grub-core/lib/ieee1275/relocator.c
@@ -38,8 +38,6 @@ grub_relocator_firmware_get_max_events (void)
 {
   int counter = 0;
 
-  if (grub_ieee1275_test_flag (GRUB_IEEE1275_FLAG_FORCE_CLAIM))
-    return 0;
   grub_machine_mmap_iterate (count, &counter);
   return 2 * counter;
 }
@@ -92,8 +90,6 @@ grub_relocator_firmware_fill_events (struct grub_relocator_mmap_event *events)
     .counter = 0
   };
 
-  if (grub_ieee1275_test_flag (GRUB_IEEE1275_FLAG_FORCE_CLAIM))
-    return 0;
   grub_machine_mmap_iterate (grub_relocator_firmware_fill_events_iter, &ctx);
   return ctx.counter;
 }
diff --git a/grub-core/loader/powerpc/ieee1275/linux.c b/grub-core/loader/powerpc/ieee1275/linux.c
index 818b2a86d1ac..6fdd86313083 100644
--- a/grub-core/loader/powerpc/ieee1275/linux.c
+++ b/grub-core/loader/powerpc/ieee1275/linux.c
@@ -111,20 +111,6 @@ grub_linux_claimmap_iterate (grub_addr_t target, grub_size_t size,
     .found_addr = (grub_addr_t) -1
   };
 
-  if (grub_ieee1275_test_flag (GRUB_IEEE1275_FLAG_FORCE_CLAIM))
-    {
-      grub_uint64_t addr = target;
-      if (addr < GRUB_IEEE1275_STATIC_HEAP_START
-	  + GRUB_IEEE1275_STATIC_HEAP_LEN)
-	addr = GRUB_IEEE1275_STATIC_HEAP_START
-	  + GRUB_IEEE1275_STATIC_HEAP_LEN;
-      addr = ALIGN_UP (addr, align);
-      if (grub_claimmap (addr, size) == GRUB_ERR_NONE)
-	return addr;
-      return (grub_addr_t) -1;
-    }
-	
-
   grub_machine_mmap_iterate (alloc_mem, &ctx);
 
   return ctx.found_addr;
diff --git a/include/grub/ieee1275/ieee1275.h b/include/grub/ieee1275/ieee1275.h
index 73e2f4644751..17cfc898e3ee 100644
--- a/include/grub/ieee1275/ieee1275.h
+++ b/include/grub/ieee1275/ieee1275.h
@@ -85,13 +85,6 @@ extern grub_ieee1275_ihandle_t EXPORT_VAR(grub_ieee1275_mmu);
 
 extern int (* EXPORT_VAR(grub_ieee1275_entry_fn)) (void *) GRUB_IEEE1275_ENTRY_FN_ATTRIBUTE;
 
-/* Static heap, used only if FORCE_CLAIM is set,
-   happens on Open Hack'Ware. Should be in platform-specific
-   header but is used only on PPC anyway.
-*/
-#define GRUB_IEEE1275_STATIC_HEAP_START 0x1000000
-#define GRUB_IEEE1275_STATIC_HEAP_LEN   0x1000000
-
 
 enum grub_ieee1275_flag
 {
@@ -119,9 +112,6 @@ enum grub_ieee1275_flag
   /* Open Hack'Ware stops when grub_ieee1275_interpret is used.  */
   GRUB_IEEE1275_FLAG_CANNOT_INTERPRET,
 
-  /* Open Hack'Ware has no memory map, just claim what we need.  */
-  GRUB_IEEE1275_FLAG_FORCE_CLAIM,
-
   /* Open Hack'Ware don't support the ANSI sequence.  */
   GRUB_IEEE1275_FLAG_NO_ANSI,
 
-- 
2.30.2


