Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nhPJD-0004kL-Pr
	for mharc-grub-devel@gnu.org; Thu, 21 Apr 2022 01:24:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42604)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1nhPJ6-0004h2-DX
 for grub-devel@gnu.org; Thu, 21 Apr 2022 01:24:45 -0400
Received: from mail-pg1-x52a.google.com ([2607:f8b0:4864:20::52a]:39737)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1nhPJ4-0005cS-ST
 for grub-devel@gnu.org; Thu, 21 Apr 2022 01:24:44 -0400
Received: by mail-pg1-x52a.google.com with SMTP id q19so3723456pgm.6
 for <grub-devel@gnu.org>; Wed, 20 Apr 2022 22:24:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axtens.net; s=google;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=GU7oxMhqJ4n34LRdSTE5rLVPpdRPNbcfTUOzPGRvA7M=;
 b=jGqUg4glzMvIywKpCqY1nAGJbqD04F7MRzoAJl7gEgOSQA6BFFkP6j/CW1yv2Bwqc2
 x1TcwNDQgajOyeVfRmwaO60BkpbetS7A4AR7uqbMFxC9dKCZoAIAeryA9JL08fci1gXR
 /hgNJ12oi4TTI+10zu+GOFWxnKYZZhr9vKqyU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=GU7oxMhqJ4n34LRdSTE5rLVPpdRPNbcfTUOzPGRvA7M=;
 b=B4a69DWWTnLB0IlWEngDgIDB4Vmn//V0cPS8wwgi9uRzhdQXrhHxnF1F+YcqoeILXd
 5FAi+zhabSFvOd4YAyar4ZGBFtQNZRoEsz7TKK8nOQdoICiQFolBOwVzDOmCHa3KbbYk
 I8B/bAcSKNR7LBLXlI/z/9KcHRmL7qP0xlLJAHY4pfc/GCutaNJtUOIi523Y+rga6gnb
 AOu6qIE7mfxI51D58zfQ3uTO79zv4RnjCxSIibK7RGfqFbonBYUyPiqSFKqhKzVWndce
 WKkwuokg/lj6Sn84qyjyeDLdFqgBxLParxXdu+UManQu8JtE3s2HCn+oZ3rPh9uWAebC
 at4A==
X-Gm-Message-State: AOAM533z+XSxlyOhOxFBLFhQ79DvI465uXK47etEhETz4lace09idlSU
 EAeO1w8rJwnd85549TsLUMXNBDWVlSTzYg==
X-Google-Smtp-Source: ABdhPJx5Wgs76i4i7T6VpQSwTufudNacJKSKDdc303/b3sbnlvdN/Sny7F5WTTE3rEh468iSJTpN2Q==
X-Received: by 2002:a63:e952:0:b0:382:65eb:257 with SMTP id
 q18-20020a63e952000000b0038265eb0257mr22465407pgj.465.1650518681334; 
 Wed, 20 Apr 2022 22:24:41 -0700 (PDT)
Received: from localhost ([2001:4479:e000:e400:4260:be14:52a8:8c94])
 by smtp.gmail.com with ESMTPSA id
 j10-20020a17090a94ca00b001cd4989fed7sm1014633pjw.35.2022.04.20.22.24.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 20 Apr 2022 22:24:41 -0700 (PDT)
From: Daniel Axtens <dja@axtens.net>
To: grub-devel@gnu.org
Cc: leif@nuviainc.com, stefanb@linux.ibm.com, ps@pks.im, dkiper@net-space.pl,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v3 02/15] mm: assert that we preserve header vs region
 alignment
Date: Thu, 21 Apr 2022 15:24:14 +1000
Message-Id: <20220421052427.1389987-3-dja@axtens.net>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20220421052427.1389987-1-dja@axtens.net>
References: <20220421052427.1389987-1-dja@axtens.net>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52a;
 envelope-from=dja@axtens.net; helo=mail-pg1-x52a.google.com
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
X-List-Received-Date: Thu, 21 Apr 2022 05:24:46 -0000

grub_mm_region_init() does:

  h = (grub_mm_header_t) (r + 1);

where h is a grub_mm_header_t and r is a grub_mm_region_t.

Cells are supposed to be GRUB_MM_ALIGN aligned, but while grub_mm_dump
ensures this vs the region header, grub_mm_region_init() does not.

It's better to be explicit than implicit here: rather than changing
grub_mm_region_init() to ALIGN_UP(), require that the struct is
explictly a multiple of the header size.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

---
v2: Thanks Daniel K for feedback.
---
 include/grub/mm_private.h | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/include/grub/mm_private.h b/include/grub/mm_private.h
index 203533cc3d42..d3f2321e14fb 100644
--- a/include/grub/mm_private.h
+++ b/include/grub/mm_private.h
@@ -20,6 +20,7 @@
 #define GRUB_MM_PRIVATE_H	1
 
 #include <grub/mm.h>
+#include <grub/misc.h>
 
 /* For context, see kern/mm.c */
 
@@ -89,4 +90,17 @@ typedef struct grub_mm_region
 extern grub_mm_region_t EXPORT_VAR (grub_mm_base);
 #endif
 
+static inline void
+grub_mm_size_sanity_check (void) {
+  /* Ensure we preserve alignment when doing h = (grub_mm_header_t) (r + 1) */
+  COMPILE_TIME_ASSERT ((sizeof (struct grub_mm_region) %
+		        sizeof (struct grub_mm_header)) == 0);
+
+  /*
+   * GRUB_MM_ALIGN is supposed to represent cell size, and a mm_header is
+   * supposed to be 1 cell.
+   */
+  COMPILE_TIME_ASSERT (sizeof (struct grub_mm_header) == GRUB_MM_ALIGN);
+}
+
 #endif
-- 
2.32.0


