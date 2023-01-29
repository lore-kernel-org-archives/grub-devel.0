Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pM6C4-0003Vx-MK
	for mharc-grub-devel@gnu.org; Sun, 29 Jan 2023 06:49:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1pM6C2-0003Ui-BE
 for grub-devel@gnu.org; Sun, 29 Jan 2023 06:49:54 -0500
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1pM6Bz-0002DY-MW
 for grub-devel@gnu.org; Sun, 29 Jan 2023 06:49:53 -0500
Received: by mail-pl1-x629.google.com with SMTP id z1so1448807plg.6
 for <grub-devel@gnu.org>; Sun, 29 Jan 2023 03:49:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=JG2v6zBqM4GUjA59mvkOAjh1KWvAo2mC8OkSXSwAbb0=;
 b=MjNUvn2kEC/Izb/71+3zhOfiViruz650H0zujDmVL9xg2KvrH4KKNcJjD2LAylG3B+
 eQUzyeHVUr2XzQgkycYtQDZbsE8Lg1+3yL+rqnJJ8xYpq5OGS7SXmBPL9BQzGwgIScOL
 ftN+uZ8ZK9PLZQXB15uzAfdtwPx/JHyvtXR/gVfe6AvlyvOZHIdW/j2WX8k9+9+7MYQK
 QLP9mLVVeYkTamcK4xd5qh/6m/i7f6EubxEP7qPgiKwXWL4wWZsBU0o/WVA4zSMygQJR
 caqjDwj+bDttiCgJ6ei/otlte8AjNuk2H9Tj7dxryCr1WhUcJ2yAe+gtcJ/SqvMlThHX
 p5Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=JG2v6zBqM4GUjA59mvkOAjh1KWvAo2mC8OkSXSwAbb0=;
 b=8GNW4gSHrp0XmaZAZcEe7HMii9zdagvtz7vMY847eZdfIEK3XsirL9XBgpWh+73L5r
 vIwzhvqzOy7KgJmPD0Do1Sbgx1AQevIdPjViosbdEtSfW7xo6+7q+rnS88VpKXVyC+bO
 j/CNwav8Z/P4kuK/L0Wh6xsSQk5vk16yiLyLpFsF+asa/jMIVpjeTmfwInsTe2CCbpTM
 1KXPpQQX2GnrpX3dD4//ixAQpeFW2a9Qs9af7p6xpSecvmKG80BJO/9zeJGtBP00wRZf
 LJJhz25VaqpcVzY5cp2DbHNKjsemtXEBNV4e2zrGVbyGl/WoKzCcEmbHT0lNhJlz+Evb
 pTZw==
X-Gm-Message-State: AO0yUKUF2MEleUcAsl9Bvejg6WXIaaWPTvnoryncJ1P3iY3wZLGhLtb4
 IAYHc61NqOcoDoNz9xTZjF8RAAN483o=
X-Google-Smtp-Source: AK7set8rz5cmKpkVHB9wJexNW3eDm8jA78goK0LC2OLHkzTIFijmZYsCPW7jR7jHcdAkzU0sCzRrkw==
X-Received: by 2002:a17:90a:1a10:b0:22c:23b5:4977 with SMTP id
 16-20020a17090a1a1000b0022c23b54977mr13538186pjk.14.1674992990395; 
 Sun, 29 Jan 2023 03:49:50 -0800 (PST)
Received: from localhost.localdomain
 (ec2-13-113-80-70.ap-northeast-1.compute.amazonaws.com. [13.113.80.70])
 by smtp.gmail.com with ESMTPSA id
 md24-20020a17090b23d800b0022c1fa729e6sm6019685pjb.7.2023.01.29.03.49.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Jan 2023 03:49:50 -0800 (PST)
From: Zhang Boyang <zhangboyang.id@gmail.com>
To: grub-devel@gnu.org
Cc: Zhang Boyang <zhangboyang.id@gmail.com>
Subject: [PATCH v5 2/3] mm: Preallocate some space when adding new regions
Date: Sun, 29 Jan 2023 19:49:32 +0800
Message-Id: <20230129114933.192259-3-zhangboyang.id@gmail.com>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <20230129114933.192259-1-zhangboyang.id@gmail.com>
References: <20230129114933.192259-1-zhangboyang.id@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::629;
 envelope-from=zhangboyang.id@gmail.com; helo=mail-pl1-x629.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Sun, 29 Jan 2023 11:49:54 -0000

When grub_memalign() encounters out-of-memory, it will try
grub_mm_add_region_fn() to request more memory from system firmware.
However, it doesn't preallocate memory space for future allocation
requests. In extreme cases, it requires one call to
grub_mm_add_region_fn() for each memory allocation request. This can be
very slow.

This patch introduces GRUB_MM_HEAP_GROW_EXTRA, the minimal heap growth
granularity. The new region size is now set to the bigger one of its
original value and GRUB_MM_HEAP_GROW_EXTRA. Thus, it will result in some
memory space preallocated if current allocations request is small.

The value of GRUB_MM_HEAP_GROW_EXTRA is set to 1MB. If this value is
smaller, the cost of small memory allocations will be higher. If this
value is larger, more memory will be wasted and it might cause
out-of-memory on machines with small amount of RAM.

Signed-off-by: Zhang Boyang <zhangboyang.id@gmail.com>
---
 grub-core/kern/mm.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/grub-core/kern/mm.c b/grub-core/kern/mm.c
index 6efd59840..c3d96e2b0 100644
--- a/grub-core/kern/mm.c
+++ b/grub-core/kern/mm.c
@@ -123,6 +123,9 @@
 /* The size passed to grub_mm_add_region_fn() is aligned up by this value. */
 #define GRUB_MM_HEAP_GROW_ALIGN	4096
 
+/* Minimal heap growth granularity when existing heap space is exhausted. */
+#define GRUB_MM_HEAP_GROW_EXTRA	0x100000
+
 grub_mm_region_t grub_mm_base;
 grub_mm_add_region_func_t grub_mm_add_region_fn;
 
@@ -471,6 +474,9 @@ grub_memalign (grub_size_t align, grub_size_t size)
   if (grub_add (size + align, GRUB_MM_MGMT_OVERHEAD, &grow))
     goto fail;
 
+  /* Preallocate some extra space if heap growth is small. */
+  grow = grub_max (grow, GRUB_MM_HEAP_GROW_EXTRA);
+
   /* Align up heap growth to make it friendly to CPU/MMU. */
   if (grow > ~(grub_size_t) (GRUB_MM_HEAP_GROW_ALIGN - 1))
     goto fail;
-- 
2.30.2


