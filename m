Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nK2hQ-0006V0-NL
	for mharc-grub-devel@gnu.org; Tue, 15 Feb 2022 13:37:16 -0500
Received: from eggs.gnu.org ([209.51.188.92]:57002)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nK2hP-0006Tl-I5
 for grub-devel@gnu.org; Tue, 15 Feb 2022 13:37:15 -0500
Received: from [2607:f8b0:4864:20::f2b] (port=35731
 helo=mail-qv1-xf2b.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nK2hN-0006vS-Fa
 for grub-devel@gnu.org; Tue, 15 Feb 2022 13:37:15 -0500
Received: by mail-qv1-xf2b.google.com with SMTP id d7so18425873qvk.2
 for <grub-devel@gnu.org>; Tue, 15 Feb 2022 10:37:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=m9PRlX9yvgt/ogwTbxX0+BiTa2U1b3wbbnWsvtt/gI4=;
 b=h8q+KeAsZ7W7Xh+l2GjBTRJD5aHgn0ASCTQEhwkx1lQMJfA1rH/jf54cuMA/WRh89p
 uqfqjR/7/P8BfIVcX17vJImvfA5S7Rao4Uu1bKMFxQ07kuD3eQxmw5ujQNBmueQtEp41
 j1GoNxKlxgrakNhzO8+T23H5t13/pTobAq7Ed5V5LI1yW6oAOLdZu0f0y5DRa+yBUJRM
 PfSOFjvmJVmNZQsH7AkOm88Tww5xUi92w28ABKJBx7wSe1k8NLIKWLs06hrjElgJA6OE
 UEEbE20ltpIVomDZ6T+bVvKRNxF8JWB4iS+r/geYj1gS2bri96y+ptV0L63FjBLNPfrn
 P1AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=m9PRlX9yvgt/ogwTbxX0+BiTa2U1b3wbbnWsvtt/gI4=;
 b=yMS1XZ3ZmmnvT6BDxglia8z7lgI7irPsx/Zyd7NQxJSJdrfJPfhPDDEb3vM3uvDZWx
 iBi8rTeFTqwcgjt/ne0BMME+n2tIDybLpJ7wdTtLLHLKzl7uQKmCdvlq/ufSl1s8dvw7
 KcEJnWo9ea/LYVst/+sGLqb8o2E7GwHk33By7lq7md2GeBbmi+m+wHsLK7Dk2Oc8LYf1
 xN2du3whnT383nflcCRP8WDnHWK9E5oUf83wMBdfHqCDdC+NydPrh9MBUUmC0iBG8JuP
 xJ4m8tpDwtiEy+TFnbU6DGtKsuIdMRuqooo8elsqdN0PiujQxleeiG3S7hwjuhM0SFI3
 56Xg==
X-Gm-Message-State: AOAM533263pBTQKS/vZFt4XJ40XTMil0wycbyLrELXBIWpEEmtwU1/of
 dn/HSetIR1EyFFkmWtSTYxXvPw==
X-Google-Smtp-Source: ABdhPJz6l9Kdm4arvYPAJC42zdv+TXsuOA30TiN5K4OQ0R7sYQffj39V7QtVb+b6Gcmj2vtBdTFcUw==
X-Received: by 2002:a0c:ed23:: with SMTP id u3mr361146qvq.74.1644950228319;
 Tue, 15 Feb 2022 10:37:08 -0800 (PST)
Received: from localhost.localdomain (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id w10sm21320714qtj.73.2022.02.15.10.37.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Feb 2022 10:37:08 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>,
	grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 3/3] mm: Temporarily disable grub_mm_debug while calling
 grub_vprintf in grub_printf
Date: Tue, 15 Feb 2022 12:36:43 -0600
Message-Id: <9b525cde86794af0049cbb6341363978291e565a.1644949742.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1644949742.git.development@efficientek.com>
References: <cover.1644949742.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::f2b
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2b;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf2b.google.com
X-Spam_score_int: -1
X-Spam_score: -0.2
X-Spam_bar: /
X-Spam_report: (-0.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.904, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Tue, 15 Feb 2022 18:37:16 -0000

To prevent infinite recursion when grub_mm_debug is on, disable it when
calling grub_vprintf. One such call loop is:
  grub_vprintf -> parse_printf_args -> parse_printf_arg_fmt
    -> grub_debug_calloc -> grub_printf -> grub_vprintf

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/kern/misc.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/grub-core/kern/misc.c b/grub-core/kern/misc.c
index de40f566d6..cd6f460a21 100644
--- a/grub-core/kern/misc.c
+++ b/grub-core/kern/misc.c
@@ -113,10 +113,29 @@ grub_printf (const char *fmt, ...)
   va_list ap;
   int ret;
 
+#if defined(MM_DEBUG) && !defined(GRUB_UTIL) && !defined (GRUB_MACHINE_EMU)
+  /*
+   * To prevent infinite recursion when grub_mm_debug is on, disable it
+   * when calling grub_vprintf. One such call loop is:
+   *   grub_vprintf -> parse_printf_args -> parse_printf_arg_fmt
+   *     -> grub_debug_calloc -> grub_printf -> grub_vprintf
+   */
+  int grub_mm_debug_save = 0;
+  if (grub_mm_debug)
+    {
+      grub_mm_debug_save = grub_mm_debug;
+      grub_mm_debug = 0;
+    }
+#endif
+
   va_start (ap, fmt);
   ret = grub_vprintf (fmt, ap);
   va_end (ap);
 
+#if defined(MM_DEBUG) && !defined(GRUB_UTIL) && !defined (GRUB_MACHINE_EMU)
+  grub_mm_debug = grub_mm_debug_save;
+#endif
+
   return ret;
 }
 
-- 
2.27.0


