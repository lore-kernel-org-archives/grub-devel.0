Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nYimw-00065v-84
	for mharc-grub-devel@gnu.org; Mon, 28 Mar 2022 02:23:38 -0400
Received: from eggs.gnu.org ([209.51.188.92]:50358)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1nYimn-00061I-L8
 for grub-devel@gnu.org; Mon, 28 Mar 2022 02:23:31 -0400
Received: from [2607:f8b0:4864:20::632] (port=40943
 helo=mail-pl1-x632.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1nYimj-0005IK-It
 for grub-devel@gnu.org; Mon, 28 Mar 2022 02:23:27 -0400
Received: by mail-pl1-x632.google.com with SMTP id x2so13943311plm.7
 for <grub-devel@gnu.org>; Sun, 27 Mar 2022 23:23:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axtens.net; s=google;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=znFADXRanjb663aM2cv3g9QlTik8vHTS5UQcj1HRMuM=;
 b=jFeIx8uqV78WkaWdoHWkYdAVa1RmdNKnrZpxSu0MYmwR+Yd7ULIMRNdkNj+DM3NnpG
 oL2Os2DKLec5ubSLbrfZmFOsxScD6iSfEt4F7z9HB0UoJZe0KUbiaj2e3grGDArQo2di
 5z3ulply6DtZMKoB9PEDCVcMTLyXjIW8t3Cuo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=znFADXRanjb663aM2cv3g9QlTik8vHTS5UQcj1HRMuM=;
 b=PIFKNgY5MYd3Fj6nORiqk+Mk1uvH1htmgdME1YBFO7fidFFpNYoph/4U46Uw6Pmh/O
 6TlPPfWVu8Xw942SJtrdIJWNBShl9qSHMAUAKf2oeHxKdg69YI8CCZe3SKe4lzV7OiT/
 W0pfZzaxfXowf6wfTDnGm96FYnRsPJ/e7VmOpNHkKpGgtvBjZDDJ0Ty5KTkjyYQNJAvJ
 pcwjxQacEbXubcIo/TGGJ7YGq3MAk50XyWV2UHFDd5UVyIOmjumIvYszwoR/6Q4AduT+
 yGeJkrqwUCdinGGx/Z4cqFAK8MlNI1jQ4ZxR7V/dzcBJtG4fcHo2OoruVTWGUlhRqBlI
 +Iyg==
X-Gm-Message-State: AOAM530CQtqiNTJIN05hDK/Q9Wj03cwV2K0piW2ExZ5yvnXuoXjXHLyj
 Tz7wITAB50/YNbtL902pZUlGg+522DgsEg==
X-Google-Smtp-Source: ABdhPJx7OZxn/tYwBbbfWNZsXDxb5KEX1x72nC7UBkODO7eaDhSEg4er8TKzkJPaKuzRfLfTPmo3oQ==
X-Received: by 2002:a17:90b:4c09:b0:1c7:6c8:43c8 with SMTP id
 na9-20020a17090b4c0900b001c706c843c8mr27148260pjb.208.1648448604059; 
 Sun, 27 Mar 2022 23:23:24 -0700 (PDT)
Received: from localhost ([2001:4479:e000:e400:743e:bc3e:ec72:bf20])
 by smtp.gmail.com with ESMTPSA id
 j11-20020a63230b000000b00372a08b584asm11689628pgj.47.2022.03.27.23.23.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Mar 2022 23:23:23 -0700 (PDT)
From: Daniel Axtens <dja@axtens.net>
To: grub-devel@gnu.org
Cc: leif@nuviainc.com, stefanb@linux.ibm.com, ps@pks.im, dkiper@net-space.pl,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v2 10/15] efi: mm: Implement runtime addition of pages
Date: Mon, 28 Mar 2022 17:22:35 +1100
Message-Id: <20220328062240.878781-11-dja@axtens.net>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20220328062240.878781-1-dja@axtens.net>
References: <20220328062240.878781-1-dja@axtens.net>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::632
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::632;
 envelope-from=dja@axtens.net; helo=mail-pl1-x632.google.com
X-Spam_score_int: -6
X-Spam_score: -0.7
X-Spam_bar: /
X-Spam_report: (-0.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 PDS_HP_HELO_NORDNS=0.659, RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Mon, 28 Mar 2022 06:23:33 -0000

From: Patrick Steinhardt <ps@pks.im>

Adjust the interface of `grub_efi_mm_add_regions ()` to take a set of
`GRUB_MM_ADD_REGION_*` flags, which most notably is currently only the
`CONSECUTVE` flag. This allows us to set the function up as callback for
the memory subsystem and have it call out to us in case there's not
enough pages available in the current heap.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/kern/efi/mm.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
index 4e594659a1ff..b5160bdffc67 100644
--- a/grub-core/kern/efi/mm.c
+++ b/grub-core/kern/efi/mm.c
@@ -482,7 +482,8 @@ static grub_err_t
 add_memory_regions (grub_efi_memory_descriptor_t *memory_map,
 		    grub_efi_uintn_t desc_size,
 		    grub_efi_memory_descriptor_t *memory_map_end,
-		    grub_efi_uint64_t required_pages)
+		    grub_efi_uint64_t required_pages,
+		    unsigned int flags)
 {
   grub_efi_memory_descriptor_t *desc;
 
@@ -496,6 +497,10 @@ add_memory_regions (grub_efi_memory_descriptor_t *memory_map,
 
       start = desc->physical_start;
       pages = desc->num_pages;
+
+      if (pages < required_pages && (flags & GRUB_MM_ADD_REGION_CONSECUTIVE))
+	continue;
+
       if (pages > required_pages)
 	{
 	  start += PAGES_TO_BYTES (pages - required_pages);
@@ -561,7 +566,7 @@ print_memory_map (grub_efi_memory_descriptor_t *memory_map,
 #endif
 
 static grub_err_t
-grub_efi_mm_add_regions (grub_efi_uint64_t required_bytes)
+grub_efi_mm_add_regions (grub_efi_uint64_t required_bytes, unsigned int flags)
 {
   grub_efi_memory_descriptor_t *memory_map;
   grub_efi_memory_descriptor_t *memory_map_end;
@@ -616,7 +621,8 @@ grub_efi_mm_add_regions (grub_efi_uint64_t required_bytes)
   /* Allocate memory regions for GRUB's memory management.  */
   err = add_memory_regions (filtered_memory_map, desc_size,
 			    filtered_memory_map_end,
-			    BYTES_TO_PAGES (required_bytes));
+			    BYTES_TO_PAGES (required_bytes),
+			    flags);
   if (err != GRUB_ERR_NONE)
     return err;
 
@@ -643,8 +649,9 @@ grub_efi_mm_add_regions (grub_efi_uint64_t required_bytes)
 void
 grub_efi_mm_init (void)
 {
-  if (grub_efi_mm_add_regions (DEFAULT_HEAP_SIZE) != GRUB_ERR_NONE)
+  if (grub_efi_mm_add_regions (DEFAULT_HEAP_SIZE, GRUB_MM_ADD_REGION_NONE) != GRUB_ERR_NONE)
     grub_fatal ("%s", grub_errmsg);
+  grub_mm_add_region_fn = grub_efi_mm_add_regions;
 }
 
 #if defined (__aarch64__) || defined (__arm__) || defined (__riscv)
-- 
2.32.0


