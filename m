Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kmlkv-00055g-S6
	for mharc-grub-devel@gnu.org; Tue, 08 Dec 2020 17:46:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:36914)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kmlkl-0004tq-Fa
 for grub-devel@gnu.org; Tue, 08 Dec 2020 17:46:39 -0500
Received: from mail-oo1-xc29.google.com ([2607:f8b0:4864:20::c29]:40242)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kmlkd-0000lo-BX
 for grub-devel@gnu.org; Tue, 08 Dec 2020 17:46:39 -0500
Received: by mail-oo1-xc29.google.com with SMTP id 9so1744064ooy.7
 for <grub-devel@gnu.org>; Tue, 08 Dec 2020 14:46:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=d/talYMaWhHAi3DOG+0j1zb3Hi+5RZp+8WYfJCujtjU=;
 b=Yj3QEG0csRFP8Vusqzrf5uxAyw1o1umfsrqalMQABU9xT9asI8a7ySqB/uHbiQ4L9H
 CITtQDRUmdYDRvVU5s5tV0j8ru3Ve3/j9wqSVxFtkm/gAE0JsK76nMikTX/4okgIuTYf
 PiKj8AUyxsSnWlF0hpSgtiv0zhOEQwMX2zs+44/QQapL+oLYs3FCY937nkyEpO8UJqv2
 EGmo4AxFRS+X54omY1DJKN4objj8A2YENPH6otrLJLeXqQ6JmrM1C/AOfOP4WWidsuNE
 CoISYclLdGGlovH8BuCvqD9Rvp5w5amCbEsvFF+uBPeqiBdHpEUd1REkl6dTWRny30wv
 Ynqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=d/talYMaWhHAi3DOG+0j1zb3Hi+5RZp+8WYfJCujtjU=;
 b=oQ6vL4oKY0mxsm9brjQ11ufOyxoEsQVtsyuQ9t1MWgltDW3jCDaCmJOx3bG9yH6PkC
 /485hQgeKFfPqxHcQ3ZHLTxKpsYWVztZDGoNZUo3T5DTXBffWM/38/jtiRSgZDYPvfuy
 zOjc5sitkhrG2z7USYD3TR931zvGtc+ogpWgxcLh6uAZ3AW+ZVdlSl1dhfh90NtJ2Zj+
 Oj6buVVErvfaS831RqICc5CifBc7597BSA+B/tQkAhpqgf47xJDCca6zDdoVy4U494Uv
 9yordAyb1csK688d/+GqtOGZZiqLEsrTiNebn3zdgEqviuzf2odTvykFA8jZuE6SERux
 cxnw==
X-Gm-Message-State: AOAM531CYkdMpHwAnJ6YFjf0kTgc5x37Rl2qXgcnOs3MruDYmP3SLDSV
 K2i/I9TepqfqjARWTsFrquOXpHKiLA1VVA==
X-Google-Smtp-Source: ABdhPJwxbgeGMgxYEbNcL1Z1w6yYW7V+rqR3UwZcJuE1iUF4k7mJc1uF6NGYIm53/eDO/f8a1hVwaw==
X-Received: by 2002:a4a:d396:: with SMTP id i22mr184278oos.55.1607467589268;
 Tue, 08 Dec 2020 14:46:29 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.attlocal.net ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id v8sm45538otp.10.2020.12.08.14.46.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2020 14:46:27 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Patrick Steinhardt <ps@pks.im>, Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v8 16/18] mips: Enable __clzdi2()
Date: Tue,  8 Dec 2020 16:45:47 -0600
Message-Id: <60e37ca9fffb22c31e5d7085345db8e31c8d9967.1607466704.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1607466704.git.development@efficientek.com>
References: <cover.1604723348.git.development@efficientek.com>
 <cover.1607466704.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::c29;
 envelope-from=development@efficientek.com; helo=mail-oo1-xc29.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 08 Dec 2020 22:46:39 -0000

This patch is similiar to commit 9dab2f51e (sparc: Enable __clzsi2() and
__clzdi2()) but for MIPS target and __clzdi2 only, __clzsi2 was already
enabled.

Signed-off-by: Glenn Washburn <development@efficientek.com>
Suggested-by: Daniel Kiper <dkiper@net-space.pl>
---
 grub-core/kern/compiler-rt.c | 2 +-
 include/grub/compiler-rt.h   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/grub-core/kern/compiler-rt.c b/grub-core/kern/compiler-rt.c
index a464200c6..2057c2e0c 100644
--- a/grub-core/kern/compiler-rt.c
+++ b/grub-core/kern/compiler-rt.c
@@ -448,7 +448,7 @@ __clzsi2 (grub_uint32_t val)
 }
 #endif
 
-#if defined(__riscv) || defined(__sparc__)
+#if defined(__mips__) || defined(__riscv) || defined(__sparc__)
 int
 __clzdi2 (grub_uint64_t val)
 {
diff --git a/include/grub/compiler-rt.h b/include/grub/compiler-rt.h
index 7591980b4..17828b322 100644
--- a/include/grub/compiler-rt.h
+++ b/include/grub/compiler-rt.h
@@ -115,7 +115,7 @@ int
 EXPORT_FUNC (__clzsi2) (grub_uint32_t val);
 #endif
 
-#if defined(__riscv) || defined(__sparc__)
+#if defined(__mips__) || defined(__riscv) || defined(__sparc__)
 int
 EXPORT_FUNC (__clzdi2) (grub_uint64_t val);
 #endif
-- 
2.27.0


