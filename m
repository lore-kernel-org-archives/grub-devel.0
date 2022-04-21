Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nhPJI-0004tz-Vd
	for mharc-grub-devel@gnu.org; Thu, 21 Apr 2022 01:24:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42644)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1nhPJD-0004ka-RS
 for grub-devel@gnu.org; Thu, 21 Apr 2022 01:24:53 -0400
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434]:43780)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1nhPJC-0005e1-6s
 for grub-devel@gnu.org; Thu, 21 Apr 2022 01:24:51 -0400
Received: by mail-pf1-x434.google.com with SMTP id y14so3190906pfe.10
 for <grub-devel@gnu.org>; Wed, 20 Apr 2022 22:24:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axtens.net; s=google;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=YIRgolzkKS7ufvo4SxnLWpo9t1xOn0sYbUgHlqkGmgc=;
 b=DxxiQ06V4Dd5PehZdhGjBsBhkvysOTk3YW9kIBoQZV9G8gzNqeN7OOKR1/Gca+8DCt
 3KhAu3FcayE9kvRQ9xt5mQg5SQENzgJlO6SkiXQsYI6QlWHaUueb/ZDa8u01nUoG1477
 npVc1reQo9Pc8/6BPQ/PrW3BfV7qBJLji2uf0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=YIRgolzkKS7ufvo4SxnLWpo9t1xOn0sYbUgHlqkGmgc=;
 b=A+3gYXLoxEQ7HRrG6M6VNTLQd6hmJuAuzg+WIyprojtltK5LIhMsBJIG+RfhakOua2
 wfPCq8zSNZ7Lmiu3EYkjNOimM9pZHzB1lVsgWDnbGuP91XVXjuaRtmwOdzgSUIf3Noks
 us6KMX4BgQFxSQNvXXKUldMCwhC4V5kkyMH/Sv+SbdLNt+jvhmC4Bhmc6/fX4WCFmggV
 /a6R6TDsKcPvMqdOXAMYhqZj70c1GEV6oXnga3/HLyWQiMDt83FjVw+hgFJP53SE7sq2
 iMtmIxM7rNHx97MVUuUEBrqRkwrlrEXxP+76SYb8Ei2fTl0vBdeG+kl4sV3+U2uO9Djy
 oGYA==
X-Gm-Message-State: AOAM533RH3Iw9gEBdkshXPl6Xb6wdTt/6wD0KjyzzwzhxyMRBqZu2wsO
 cazrst+luNNms87akj/S8jl6M6/KKfDIUg==
X-Google-Smtp-Source: ABdhPJyxvmZbeQlHo5Ojr7XbFyjMdwwhOVrha/xj5Ik1ynhSOGAzqi5mldeoNnTzON3f8oGSx69DHA==
X-Received: by 2002:a05:6a00:f87:b0:50a:ddef:f1bf with SMTP id
 ct7-20020a056a000f8700b0050addeff1bfmr1004423pfb.48.1650518688660; 
 Wed, 20 Apr 2022 22:24:48 -0700 (PDT)
Received: from localhost ([2001:4479:e000:e400:4260:be14:52a8:8c94])
 by smtp.gmail.com with ESMTPSA id
 y68-20020a623247000000b0050acc1def3csm4178345pfy.203.2022.04.20.22.24.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 20 Apr 2022 22:24:48 -0700 (PDT)
From: Daniel Axtens <dja@axtens.net>
To: grub-devel@gnu.org
Cc: leif@nuviainc.com, stefanb@linux.ibm.com, ps@pks.im, dkiper@net-space.pl,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v3 04/15] mm: debug support for region operations
Date: Thu, 21 Apr 2022 15:24:16 +1000
Message-Id: <20220421052427.1389987-5-dja@axtens.net>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20220421052427.1389987-1-dja@axtens.net>
References: <20220421052427.1389987-1-dja@axtens.net>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::434;
 envelope-from=dja@axtens.net; helo=mail-pf1-x434.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-List-Received-Date: Thu, 21 Apr 2022 05:24:53 -0000

This is handy for debugging. Enable with `set debug=regions`.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/kern/mm.c | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/grub-core/kern/mm.c b/grub-core/kern/mm.c
index 6e4e8f325a05..a1f47c0616a2 100644
--- a/grub-core/kern/mm.c
+++ b/grub-core/kern/mm.c
@@ -115,9 +115,8 @@ grub_mm_init_region (void *addr, grub_size_t size)
   grub_mm_header_t h;
   grub_mm_region_t r, *p, q;
 
-#if 0
-  grub_printf ("Using memory for heap: start=%p, end=%p\n", addr, addr + (unsigned int) size);
-#endif
+  grub_dprintf ("regions", "Using memory for heap: start=%p, end=%p\n",
+                addr, (char *) addr + (unsigned int) size);
 
   /* Exclude last 4K to avoid overflows. */
   /* If addr + 0x1000 overflows then whole region is in excluded zone.  */
@@ -142,8 +141,14 @@ grub_mm_init_region (void *addr, grub_size_t size)
        * addr                          q
        *   |----size-----|-q->pre_size-|<q region>|
        */
+      grub_dprintf ("regions", "Can we extend into region above?"
+		    " %p + %" PRIxGRUB_SIZE " + %" PRIxGRUB_SIZE " ?=? %p\n",
+		    (grub_uint8_t *) addr, size, q->pre_size, (grub_uint8_t *) q);
       if ((grub_uint8_t *) addr + size + q->pre_size == (grub_uint8_t *) q)
         {
+	  grub_dprintf ("regions", "Yes: extending a region: (%p -> %p) -> (%p -> %p)\n",
+			q, (grub_uint8_t *) q + sizeof (*q) + q->size,
+			addr, (grub_uint8_t *) q + sizeof (*q) + q->size);
           /*
            * Yes, we can merge the memory starting at addr into the
            * existing region from below. Align up addr to GRUB_MM_ALIGN
@@ -185,9 +190,15 @@ grub_mm_init_region (void *addr, grub_size_t size)
        *   q                       addr
        *   |<q region>|-q->post_size-|----size-----|
        */
+      grub_dprintf ("regions", "Can we extend into region below?"
+                    " %p + %" PRIxGRUB_SIZE " + %" PRIxGRUB_SIZE " + %" PRIxGRUB_SIZE " ?=? %p\n",
+                    (grub_uint8_t *) q, sizeof(*q), q->size, q->post_size, (grub_uint8_t *) addr);
       if ((grub_uint8_t *)q + sizeof(*q) + q->size + q->post_size ==
 	  (grub_uint8_t *) addr)
 	{
+	  grub_dprintf ("regions", "Yes: extending a region: (%p -> %p) -> (%p -> %p)\n",
+			q, (grub_uint8_t *) q + sizeof (*q) + q->size,
+			q, (grub_uint8_t *) addr + size);
 	  /*
 	   * Yes! Follow a similar pattern to above, but simpler.
 	   * Our header starts at address - post_size, which should align us
@@ -206,6 +217,8 @@ grub_mm_init_region (void *addr, grub_size_t size)
 	}
     }
 
+  grub_dprintf ("regions", "No: considering a new region at %p of size %" PRIxGRUB_SIZE "\n",
+		addr, size);
   /* Allocate a region from the head.  */
   r = (grub_mm_region_t) ALIGN_UP ((grub_addr_t) addr, GRUB_MM_ALIGN);
 
-- 
2.32.0


