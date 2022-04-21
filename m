Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nhRXv-0003OW-6Q
	for mharc-grub-devel@gnu.org; Thu, 21 Apr 2022 03:48:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36602)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1nhRXb-0003Bo-OJ
 for grub-devel@gnu.org; Thu, 21 Apr 2022 03:47:53 -0400
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f]:34612)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1nhRXY-0001CN-G2
 for grub-devel@gnu.org; Thu, 21 Apr 2022 03:47:49 -0400
Received: by mail-pl1-x62f.google.com with SMTP id n8so4105267plh.1
 for <grub-devel@gnu.org>; Thu, 21 Apr 2022 00:47:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axtens.net; s=google;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=fK6iWUQ3czcMe6+rlmKCSGEuTrTjtJlFDskR4hrJ0q4=;
 b=Ye/kXWoLmKxFWh7RFiMDCIq4psOsv/tebGgeRCn6FK15SLrJ1q41VrVYz4XhUPjIoG
 08yoL2oXidE84fB3pbHv/DdTACf/2ZBYYAOeVILxB1lhVCKQ+AXSGI7wF5iaNoIDKm7E
 jOWK2OWUcMhUPdYrNYInP4YLcH2c+lgGOf1Nc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=fK6iWUQ3czcMe6+rlmKCSGEuTrTjtJlFDskR4hrJ0q4=;
 b=qfAxfUKPu1o4rGx74G4I43JX0KpNNP/vndlwnfH4v3uR+266FCaUn/lJpX+DJCWsBR
 dwkmVC+cILBq2rMUOfIF/x4t6z+fKQ699FZc0T2pPxEcQFn26wGqQr+TpGmvrxo8pwOj
 iBwskgwaV88IdLqpTBs5bKMnt3KgEB1t1Q5Y26M1hCAyRlxDq+2wYZnXaqSIocRW1eAp
 9+i839EYcB9JOO5tbf8r7NBvtCJ57fqVD4vtW0SBK10vDUg+NSnBx9fyrdHAD7HI2fR2
 X5YqK4EeuH4BJd4/Y6xweTWH6btUR/YeEtfxcoQTU7BVgzyrzkFtNzfZdmeLzgCxXR3c
 /wLw==
X-Gm-Message-State: AOAM531h90j45KrCzuc6EozPvK6Ze6L3+laDT0KgbDRnHe58W812idSu
 yba85/i80SBa/UVZRkR0ZeGRmC6p9W84Ig==
X-Google-Smtp-Source: ABdhPJxw7NqI9G32uanL7yDUoY49ouzWi5NKOtL6/txobLUX9hDial8bqRwT2ir2NwM5CZTmV1TH2w==
X-Received: by 2002:a17:902:f789:b0:156:5f56:ddff with SMTP id
 q9-20020a170902f78900b001565f56ddffmr24900734pln.116.1650527263764; 
 Thu, 21 Apr 2022 00:47:43 -0700 (PDT)
Received: from localhost ([2001:4479:e000:e400:4260:be14:52a8:8c94])
 by smtp.gmail.com with ESMTPSA id
 u7-20020aa78487000000b00505d9277cb3sm21927135pfn.38.2022.04.21.00.47.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 21 Apr 2022 00:47:43 -0700 (PDT)
From: Daniel Axtens <dja@axtens.net>
To: grub-devel@gnu.org
Cc: rashmica.g@gmail.com, alastair@d-silva.org, nayna@linux.ibm.com,
 sudhakar@linux.ibm.com, Daniel Axtens <dja@axtens.net>,
 Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH v3 07/19] posix_wrap: tweaks in preparation for libtasn1
Date: Thu, 21 Apr 2022 17:47:02 +1000
Message-Id: <20220421074714.1561049-8-dja@axtens.net>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20220421074714.1561049-1-dja@axtens.net>
References: <20220421074714.1561049-1-dja@axtens.net>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62f;
 envelope-from=dja@axtens.net; helo=mail-pl1-x62f.google.com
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
X-List-Received-Date: Thu, 21 Apr 2022 07:47:58 -0000

 - Define SIZEOF_UNSIGNED_LONG_INT, it's the same as
   SIZEOF_UNSIGNED_LONG.

 - Define WORD_BIT, the size in bits of an int. This is a defined
   in the Single Unix Specification and in gnulib's limits.h. gnulib
   assumes it's 32 bits on all our platforms, including 64 bit
   platforms, so we also use that value.

 - Provide strto[u]l[l] preprocessor macros that resolve to
   grub_strto[u]l[l]. To avoid gcrypt redefining strtoul, we
   also define HAVE_STRTOUL here.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Stefan Berger <stefanb@linux.ibm.com>
---
 grub-core/lib/posix_wrap/limits.h    | 1 +
 grub-core/lib/posix_wrap/stdlib.h    | 8 ++++++++
 grub-core/lib/posix_wrap/sys/types.h | 1 +
 3 files changed, 10 insertions(+)

diff --git a/grub-core/lib/posix_wrap/limits.h b/grub-core/lib/posix_wrap/limits.h
index 26918c8a01bc..4be7b4080633 100644
--- a/grub-core/lib/posix_wrap/limits.h
+++ b/grub-core/lib/posix_wrap/limits.h
@@ -41,5 +41,6 @@
 #define LONG_MAX GRUB_LONG_MAX
 
 #define CHAR_BIT 8
+#define WORD_BIT 32
 
 #endif
diff --git a/grub-core/lib/posix_wrap/stdlib.h b/grub-core/lib/posix_wrap/stdlib.h
index 148e9d94bde0..e5093a9ee545 100644
--- a/grub-core/lib/posix_wrap/stdlib.h
+++ b/grub-core/lib/posix_wrap/stdlib.h
@@ -58,4 +58,12 @@ abs (int c)
   return (c >= 0) ? c : -c;
 }
 
+#define strtol grub_strtol
+
+/* for libgcrypt */
+#define HAVE_STRTOUL
+#define strtoul grub_strtoul
+
+#define strtoull grub_strtoull
+
 #endif
diff --git a/grub-core/lib/posix_wrap/sys/types.h b/grub-core/lib/posix_wrap/sys/types.h
index eeda543c47e2..2f3e865495ae 100644
--- a/grub-core/lib/posix_wrap/sys/types.h
+++ b/grub-core/lib/posix_wrap/sys/types.h
@@ -50,6 +50,7 @@ typedef grub_uint8_t byte;
 typedef grub_addr_t uintptr_t;
 
 #define SIZEOF_UNSIGNED_LONG GRUB_CPU_SIZEOF_LONG
+#define SIZEOF_UNSIGNED_LONG_INT GRUB_CPU_SIZEOF_LONG
 #define SIZEOF_UNSIGNED_INT 4
 #define SIZEOF_UNSIGNED_LONG_LONG 8
 #define SIZEOF_UNSIGNED_SHORT 2
-- 
2.32.0


