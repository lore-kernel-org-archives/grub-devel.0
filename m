Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oXnZd-00057Y-AJ
	for mharc-grub-devel@gnu.org; Mon, 12 Sep 2022 13:50:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54528)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1oXnZX-00050r-Eg
 for grub-devel@gnu.org; Mon, 12 Sep 2022 13:50:15 -0400
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433]:41609)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1oXnZR-0000z8-LC
 for grub-devel@gnu.org; Mon, 12 Sep 2022 13:50:11 -0400
Received: by mail-pf1-x433.google.com with SMTP id l65so9335029pfl.8
 for <grub-devel@gnu.org>; Mon, 12 Sep 2022 10:50:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date;
 bh=f2ojOSbzGX7lNGOnzS+Ge04QPKTMS9+nYULUFS8bEyY=;
 b=aIt44iEl3zisCH3GN84rup4nkGeHR+DL1z9Ly/iR2+RURDRqtNkYNrkLaN8lzi+ut8
 o8yEJPN/xo7+UcQSQ1R/wYVBV5v7dHit/kK/NxokCYcoV7HicO+ES2FPnFhD0OED6My9
 52BHgZpI3QmgyzXslIeG5+JVNR1L0oloOuZAHSvTriJmG0M/SHEmSu54wOAWwIjNphAh
 Hz8ScjA8CldLFFYfzQB3QdofNZXJ/kY5+QrZKQjm10cMIphwwjKVqiLslHK3q2Q2Evri
 7Ri6zujGqvKaBx43NXYQeZM/Jd50Co1vZAA1HBx+KFYrIPrHofdcvdKwpsIpcFwvUmwj
 qmrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date;
 bh=f2ojOSbzGX7lNGOnzS+Ge04QPKTMS9+nYULUFS8bEyY=;
 b=Sf7vdVcCK7xtW5t2A3O0JTDyEFMhSRFh8UtTrBXL1tMICi+240Qy5kCldLtfsQw9f6
 e2UbPYmakMJgFL/D76+LYQAtCyerPpMLRtHaJvHfx1Pe4PWUFatSxwGqNPU00Q5gcmWa
 +rt+siRFURakeAXTd/7zADjk4i4w+9rXMgrNzgNCHUgyme50J6no6cNdQucRQRrgC97W
 b//14kWD2mLXzeD6+ovDjFE+FsvjHUNxorb9Rz9081d1dzhfbBCf4lCCsGU8zzTeazOK
 GdC2xgZ8jrGuw3b0p8Z5XYPV8i2aYYZXbEYK2eX8FB40YLoEPQRM1y8lMmCQgl3Am7yE
 ws+w==
X-Gm-Message-State: ACgBeo3M7/PogTo4zTlXyrYWEA2h4RI1E8IdGkjz1tGKY9vBl7YAqj45
 lK8NCqhPWsBIoGZ1dnJOp+84XjZ7u84M3A==
X-Google-Smtp-Source: AA6agR6xHKwrGoj/IC2nupYQKl+dLEnD1xLvtQ8MR4GfCviYVevV9W+IkYdoNEuUGJNlHm2WlVJzOw==
X-Received: by 2002:a63:1b21:0:b0:434:7610:11ba with SMTP id
 b33-20020a631b21000000b00434761011bamr24708631pgb.396.1663005008284; 
 Mon, 12 Sep 2022 10:50:08 -0700 (PDT)
Received: from localhost.localdomain
 (ec2-13-113-80-70.ap-northeast-1.compute.amazonaws.com. [13.113.80.70])
 by smtp.gmail.com with ESMTPSA id
 z189-20020a6233c6000000b0054087e1aea4sm6058569pfz.15.2022.09.12.10.50.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 12 Sep 2022 10:50:07 -0700 (PDT)
From: Zhang Boyang <zhangboyang.id@gmail.com>
To: grub-devel@gnu.org
Cc: jim945@mail.ru, glin@suse.com, dkiper@net-space.pl, dja@axtens.net,
 ps@pks.im, droidbittin@gmail.com, heinrich.schuchardt@canonical.com,
 langner.marcel@myiq.de, marcan@marcan.st,
 Zhang Boyang <zhangboyang.id@gmail.com>
Subject: [PATCH v2 1/1] mm: Better handling of adding new regions
Date: Tue, 13 Sep 2022 01:49:52 +0800
Message-Id: <20220912174952.3046-2-zhangboyang.id@gmail.com>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <20220912174952.3046-1-zhangboyang.id@gmail.com>
References: <20220912174952.3046-1-zhangboyang.id@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::433;
 envelope-from=zhangboyang.id@gmail.com; helo=mail-pf1-x433.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Mon, 12 Sep 2022 17:50:17 -0000

The code of dynamically adding new regions has two problems. First, it
always invalidate disk caches, which decreases performance severely.
Second, it request exactly "size" bytes for new region, ignoring region
management overheads.

This patch makes adding new regions more priority than disk cache
invalidating. This patch also use "size + align + GRUB_MM_HEAP_GROW" as
the size of new region. GRUB_MM_HEAP_GROW is set to 1MiB. This value can
address the region overheads, and it can also improve the performance of
small allocations when default heap is full.

Fixes: 887f98f0db43 (mm: Allow dynamically requesting additional memory regions)

Signed-off-by: Zhang Boyang <zhangboyang.id@gmail.com>
---
 grub-core/kern/mm.c | 27 +++++++++++++++------------
 include/grub/mm.h   |  2 ++
 2 files changed, 17 insertions(+), 12 deletions(-)

diff --git a/grub-core/kern/mm.c b/grub-core/kern/mm.c
index 75f6eacbe..0836b9538 100644
--- a/grub-core/kern/mm.c
+++ b/grub-core/kern/mm.c
@@ -410,18 +410,21 @@ grub_memalign (grub_size_t align, grub_size_t size)
 {
   grub_mm_region_t r;
   grub_size_t n = ((size + GRUB_MM_ALIGN - 1) >> GRUB_MM_ALIGN_LOG2) + 1;
+  grub_size_t grow;
   int count = 0;
 
   if (!grub_mm_base)
     goto fail;
 
-  if (size > ~(grub_size_t) align)
+  if (size > ~(grub_size_t) align ||
+      (size + align) > ~(grub_size_t) GRUB_MM_HEAP_GROW)
     goto fail;
 
   /* We currently assume at least a 32-bit grub_size_t,
-     so limiting allocations to <adress space size> - 1MiB
+     so limiting heap growth to <adress space size> - 1MiB
      in name of sanity is beneficial. */
-  if ((size + align) > ~(grub_size_t) 0x100000)
+  grow = size + align + GRUB_MM_HEAP_GROW;
+  if (grow > ~(grub_size_t) 0x100000)
     goto fail;
 
   align = (align >> GRUB_MM_ALIGN_LOG2);
@@ -443,22 +446,16 @@ grub_memalign (grub_size_t align, grub_size_t size)
   switch (count)
     {
     case 0:
-      /* Invalidate disk caches.  */
-      grub_disk_cache_invalidate_all ();
-      count++;
-      goto again;
-
-    case 1:
       /* Request additional pages, contiguous */
       count++;
 
       if (grub_mm_add_region_fn != NULL &&
-          grub_mm_add_region_fn (size, GRUB_MM_ADD_REGION_CONSECUTIVE) == GRUB_ERR_NONE)
+          grub_mm_add_region_fn (grow, GRUB_MM_ADD_REGION_CONSECUTIVE) == GRUB_ERR_NONE)
 	goto again;
 
       /* fallthrough  */
 
-    case 2:
+    case 1:
       /* Request additional pages, anything at all */
       count++;
 
@@ -468,12 +465,18 @@ grub_memalign (grub_size_t align, grub_size_t size)
            * Try again even if this fails, in case it was able to partially
            * satisfy the request
            */
-          grub_mm_add_region_fn (size, GRUB_MM_ADD_REGION_NONE);
+          grub_mm_add_region_fn (grow, GRUB_MM_ADD_REGION_NONE);
           goto again;
         }
 
       /* fallthrough */
 
+    case 2:
+      /* Invalidate disk caches.  */
+      grub_disk_cache_invalidate_all ();
+      count++;
+      goto again;
+
     default:
       break;
     }
diff --git a/include/grub/mm.h b/include/grub/mm.h
index f3bf87fa0..463096cd8 100644
--- a/include/grub/mm.h
+++ b/include/grub/mm.h
@@ -29,6 +29,8 @@
 # define NULL	((void *) 0)
 #endif
 
+#define GRUB_MM_HEAP_GROW 0x100000
+
 #define GRUB_MM_ADD_REGION_NONE        0
 #define GRUB_MM_ADD_REGION_CONSECUTIVE (1 << 0)
 
-- 
2.30.2


