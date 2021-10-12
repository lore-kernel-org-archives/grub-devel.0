Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1maCFs-0007L8-8B
	for mharc-grub-devel@gnu.org; Tue, 12 Oct 2021 03:31:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42656)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1maCFd-0007GY-UD
 for grub-devel@gnu.org; Tue, 12 Oct 2021 03:31:06 -0400
Received: from mail-pg1-x52f.google.com ([2607:f8b0:4864:20::52f]:43558)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1maCFc-0006jQ-8T
 for grub-devel@gnu.org; Tue, 12 Oct 2021 03:31:05 -0400
Received: by mail-pg1-x52f.google.com with SMTP id r2so13096718pgl.10
 for <grub-devel@gnu.org>; Tue, 12 Oct 2021 00:31:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axtens.net; s=google;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=DcDQOHy5f3M8WvqS5QI0yCO1y15rT6DlJTMdjYjR/XI=;
 b=UNsZJRfKaYsvG/piCGpl2/U2eaBiQT+LLqIN3MP66cTPCtnJvpzOvgmg/Go6jPMIf9
 dHrMNJchSRi56S7jxYYSa+15sXE+/x7SqIls/y0BFU5qojqAPmD65TKW5LXwwreA0SDR
 SxWuXIMebzHeu9Jl6IN1GpcgpXcTJXNeEEKIA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=DcDQOHy5f3M8WvqS5QI0yCO1y15rT6DlJTMdjYjR/XI=;
 b=YV1A7LXjaZWcYwe660AnN4Lbymfu8FKryfv52kGghMH3pLG3NTZQCq1eJ/cDPv1ZhH
 ZNtcEFq74OIAPRIYPDqiB/1wxvx7JEE29kknTToNfD1aDBlPkVY/MEOjG4PAnU2aPAIk
 bJGhDg4aN2CMohMidV8awE5dIxoeg/t6ejG7wEDpeNE6Q9wX3nxQghnm3rboyx52D3u0
 MjNDm99DxJchk3jPIIQK02ZyBQRWx4BJhmsoVSXY2TGWoS8pAVMoOgTOv0kOrofOQ0kj
 dVkwRiouYJxLaDhEny8sUYuDp4t+Lkpr8vT9yxH1BDGbbn9APlbwOadjd3KBjLO9HX0y
 y1GA==
X-Gm-Message-State: AOAM530MDk1pd94PTBuDEyXuQr5xnoERfGFn3mc1eg2cJnA3WkLswZ6D
 9xCQbMJZewPv0wI68l79gI5vuzcb4yzu1Q==
X-Google-Smtp-Source: ABdhPJxfwfVtj1B7eNq1y2VvCa2CDm0jxkGMeBxE6c/naMiakLsapDp14Z8B10Tnr3gWZTj/sp7MXw==
X-Received: by 2002:a63:5d5f:: with SMTP id o31mr21822949pgm.312.1634023862635; 
 Tue, 12 Oct 2021 00:31:02 -0700 (PDT)
Received: from localhost ([2001:4479:e300:600:41fe:d15:934f:4029])
 by smtp.gmail.com with ESMTPSA id k22sm9933316pfi.149.2021.10.12.00.31.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 12 Oct 2021 00:31:02 -0700 (PDT)
From: Daniel Axtens <dja@axtens.net>
To: grub-devel@gnu.org
Cc: leif@nuviainc.com, stefanb@linux.ibm.com, ps@pks.im, dkiper@net-space.pl
Subject: [PATCH 12/19] efi: mm: Pass up errors from `add_memory_regions ()`
Date: Tue, 12 Oct 2021 18:30:01 +1100
Message-Id: <20211012073008.4059133-13-dja@axtens.net>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <20211012073008.4059133-1-dja@axtens.net>
References: <20211012073008.4059133-1-dja@axtens.net>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52f;
 envelope-from=dja@axtens.net; helo=mail-pg1-x52f.google.com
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
X-List-Received-Date: Tue, 12 Oct 2021 07:31:08 -0000

From: Patrick Steinhardt <ps@pks.im>

The function `add_memory_regions ()` is currently only called on system
initialization to allocate a fixed amount of pages. As such, it didn't
need to return any errors: in case it failed, we cannot proceed anyway.
This will change with the upcoming support for requesting more memory
from the firmware at runtime, where it doesn't make sense anymore to
fail hard.

Refactor the function to return an error to prepare for this. Note that
this does not change the behaviour when initializing the memory system
because `grub_efi_mm_init ()` knows to call `grub_fatal ()` in case
`grub_efi_mm_add_regions ()` returns an error.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 grub-core/kern/efi/mm.c | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
index cfc6a67fc0cc..ced3ee5e7537 100644
--- a/grub-core/kern/efi/mm.c
+++ b/grub-core/kern/efi/mm.c
@@ -478,7 +478,7 @@ filter_memory_map (grub_efi_memory_descriptor_t *memory_map,
 }
 
 /* Add memory regions.  */
-static void
+static grub_err_t
 add_memory_regions (grub_efi_memory_descriptor_t *memory_map,
 		    grub_efi_uintn_t desc_size,
 		    grub_efi_memory_descriptor_t *memory_map_end,
@@ -506,9 +506,9 @@ add_memory_regions (grub_efi_memory_descriptor_t *memory_map,
 					   GRUB_EFI_ALLOCATE_ADDRESS,
 					   GRUB_EFI_LOADER_CODE);
       if (! addr)
-	grub_fatal ("cannot allocate conventional memory %p with %u pages",
-		    (void *) ((grub_addr_t) start),
-		    (unsigned) pages);
+	return grub_error (GRUB_ERR_OUT_OF_MEMORY,
+			    "cannot allocate conventional memory %p with %u pages",
+			    (void *) ((grub_addr_t) start), (unsigned) pages);
 
       grub_mm_init_region (addr, PAGES_TO_BYTES (pages));
 
@@ -518,7 +518,9 @@ add_memory_regions (grub_efi_memory_descriptor_t *memory_map,
     }
 
   if (required_pages > 0)
-    grub_fatal ("too little memory");
+    return grub_error (GRUB_ERR_OUT_OF_MEMORY, "too little memory");
+
+  return GRUB_ERR_NONE;
 }
 
 void
@@ -565,6 +567,7 @@ grub_efi_mm_add_regions (grub_efi_uint64_t required_bytes)
   grub_efi_memory_descriptor_t *filtered_memory_map_end;
   grub_efi_uintn_t map_size;
   grub_efi_uintn_t desc_size;
+  grub_err_t err;
   int mm_status;
 
   /* Prepare a memory region to store two memory maps.  */
@@ -609,8 +612,11 @@ grub_efi_mm_add_regions (grub_efi_uint64_t required_bytes)
   sort_memory_map (filtered_memory_map, desc_size, filtered_memory_map_end);
 
   /* Allocate memory regions for GRUB's memory management.  */
-  add_memory_regions (filtered_memory_map, desc_size,
-		      filtered_memory_map_end, BYTES_TO_PAGES (required_bytes));
+  err = add_memory_regions (filtered_memory_map, desc_size,
+			    filtered_memory_map_end,
+			    BYTES_TO_PAGES (required_bytes));
+  if (err != GRUB_ERR_NONE)
+    return err;
 
 #if 0
   /* For debug.  */
-- 
2.30.2


