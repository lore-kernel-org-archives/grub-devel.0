Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nK2hT-0006aR-6J
	for mharc-grub-devel@gnu.org; Tue, 15 Feb 2022 13:37:19 -0500
Received: from eggs.gnu.org ([209.51.188.92]:57028)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nK2hR-0006Vu-HA
 for grub-devel@gnu.org; Tue, 15 Feb 2022 13:37:17 -0500
Received: from [2607:f8b0:4864:20::82a] (port=41951
 helo=mail-qt1-x82a.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nK2hN-0006vH-IG
 for grub-devel@gnu.org; Tue, 15 Feb 2022 13:37:17 -0500
Received: by mail-qt1-x82a.google.com with SMTP id q20so347084qtw.8
 for <grub-devel@gnu.org>; Tue, 15 Feb 2022 10:37:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=FKnDjWSxykIfCnFDYoh0gysamua2sa33M8PmZZEqRq0=;
 b=mWzC/w57zk6eBDHOMtWAiR3M0UJddoV4YB9aPvfjSxvHe0lRQv0SzvYc5bUpcZQT8h
 G5sUOYHC21qxxBz0LaR4Mqc3DK2sVIRqVHzOw1f36KoN1sehZiEdITidhTQ0FX9T7IFH
 5KVRaNlML23NET4363z8Q+JeRVnG9qYH74SnkUMJGp0eqDn0vOcj6BNDSmos3XP+8/VP
 6xytMKkZbGKkqkx59P+PL+Fkr7eM9cLA/WWirgg+f2M5CSGP5pK73KPXR+evtLpNNvYT
 IGSuDQmbnNj9N9ybnEu9/tEKAq5gUPC972I/3H1ZoPSWuJB6aMENKsdt9cNmY9z0GtTW
 QQwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=FKnDjWSxykIfCnFDYoh0gysamua2sa33M8PmZZEqRq0=;
 b=uXVFcglarzNPpLI5Rub1NT3zrOF0tQXF/unMGuzThM67wYwH5brE6HVgs646pPLaYa
 f4aLVYvJHzgnzzArTMuLEtyb3JkshBlRNzJACTq08R1VeDYdioIbg7XsTYh7hJqtexua
 KK7caeuTNbNBNdFf2hSNh0Q0gmUYz7aY85+nS75y70dJ3vr4IoNWOgAHUpC8RlQJDsF+
 QHtnFKq9QSGFiPIKUiWZWgB8zqjS6eIRJjJK2/uZmM3VN0pR4hNTlKpdB+6j/o/VHC2E
 v08ruEiMz4xb2bKwIZGYgD4MDHkOgvWfgj20XRNf5HNPRtp+z2hJFA4Wfxji3OwYqpUQ
 QfWw==
X-Gm-Message-State: AOAM532Be7VmU27HHM8XeyyMpKSYDa7kR1IizVwxb6ijEanPSCqDqFaR
 ZdO0IiHcnXGIy4yFtO1MP+yrOA==
X-Google-Smtp-Source: ABdhPJwljLm1e36KjLJ/SCACS/MAALm4ITJzhs9tf40fLIt2uK3BBolCBGyPvXShqMHasaF+Ff9XQg==
X-Received: by 2002:a05:622a:30e:: with SMTP id
 q14mr370543qtw.48.1644950225549; 
 Tue, 15 Feb 2022 10:37:05 -0800 (PST)
Received: from localhost.localdomain (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id w10sm21320714qtj.73.2022.02.15.10.37.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Feb 2022 10:37:05 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>,
	grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 2/3] mm: Export grub_mm_dump and grub_mm_dump_free
Date: Tue, 15 Feb 2022 12:36:42 -0600
Message-Id: <9cb149cfeb82b477df0147e4c35560fb3e15253f.1644949742.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1644949742.git.development@efficientek.com>
References: <cover.1644949742.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::82a
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::82a;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82a.google.com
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
X-List-Received-Date: Tue, 15 Feb 2022 18:37:17 -0000

These functions may be useful within modules as well. Export them so that
modules can use them.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 include/grub/mm.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/grub/mm.h b/include/grub/mm.h
index 9c38dd3ca5..44fde7cb90 100644
--- a/include/grub/mm.h
+++ b/include/grub/mm.h
@@ -46,8 +46,8 @@ void grub_mm_check_real (const char *file, int line);
 /* Set this variable to 1 when you want to trace all memory function calls.  */
 extern int EXPORT_VAR(grub_mm_debug);
 
-void grub_mm_dump_free (void);
-void grub_mm_dump (unsigned lineno);
+void EXPORT_FUNC(grub_mm_dump_free) (void);
+void EXPORT_FUNC(grub_mm_dump) (unsigned lineno);
 
 #define grub_calloc(nmemb, size)	\
   grub_debug_calloc (GRUB_FILE, __LINE__, nmemb, size)
-- 
2.27.0


