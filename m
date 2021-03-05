Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lHyFl-0004TL-Dc
	for mharc-grub-devel@gnu.org; Thu, 04 Mar 2021 19:23:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:51682)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lHyFW-0004KH-CE
 for grub-devel@gnu.org; Thu, 04 Mar 2021 19:23:23 -0500
Received: from mail-qk1-x731.google.com ([2607:f8b0:4864:20::731]:41602)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lHyFJ-0006ON-W7
 for grub-devel@gnu.org; Thu, 04 Mar 2021 19:23:21 -0500
Received: by mail-qk1-x731.google.com with SMTP id x10so333453qkm.8
 for <grub-devel@gnu.org>; Thu, 04 Mar 2021 16:23:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=FjNrzWyCD1wqzzwLDmSBuyy/UksqukrZdVlB1Gvc2Xw=;
 b=AK4VZgpF8ztm3MONxGCMwxsXL+Z2lPvQFyf6PBJvTM684ZY/fMAAIJxwp4HaGvcAv7
 AZSun6UUDu+5vX1yS/TZhAlAvwQzhmqTU82K4MOptTvp6Cp2LuQQRRX1ocmuYjJsCLO9
 JAZla9xqX/i5YwfBjObyiLx+jEHgWSUlb/6yJ6XA+RY6NMxIYjppD64/gY0xdf8ZdnX1
 UYuUXOhkq++UtbJdQFnuDekiUEHL/i642gxTSpqrYTo0gC/Nioduckx+NSBi9o6EILEO
 Lr3V5hIhMoh6A5d5vh/JN8BvIhDEnfiCJcpyJu3lVnym4HH0IwU3WD3oH0XQimifCE72
 paaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=FjNrzWyCD1wqzzwLDmSBuyy/UksqukrZdVlB1Gvc2Xw=;
 b=O4lOzYWyh4ndO1Mnj8fxvEwdKgNyHyVhJlALVYA8LyAL/00+6MObdFa2NQdgdfB5r6
 AvVl8deyN7SvYgpxaiy4UR8W+B5W/AwidpzGCTUmZ10Fp/MfoIKY/wSFo02l3y5VuaS0
 NaVyM1joeMEQyS0T9blL9gJpbG8KeqMJOVJGAVAApqoq0FPbas5B3blzb42QTSXt7Kva
 LMsfCu7ErgM/8OLi/Mv02nbKGOmHEHsXTY0gZVUOEhVsgxt6TtXFT7k6hQQ3y6fCgJ/u
 /3CY2AXfSXPNOgPbByqF/e3iDHJMBTAK06kCtIW53yQD6Xn8Fc71/ubIsVfp0RiWnwxH
 HmrQ==
X-Gm-Message-State: AOAM530KXXV6NzY2OlchEnmapmXdUMhStDNhWpeTweCh+HDpA/ibGX5a
 frD7fYdlAl1Y4Oe2oIXi/RmL/b5Y9cj4Sg==
X-Google-Smtp-Source: ABdhPJwo3jvOpNAyIAf2ZaAxhNma3LawZ3WbHK/OhCIQIO+bVCX6qz5Z0CMylvIbys1oZuAjCOtkhw==
X-Received: by 2002:a05:620a:1323:: with SMTP id
 p3mr6669879qkj.175.1614903788895; 
 Thu, 04 Mar 2021 16:23:08 -0800 (PST)
Received: from localhost.localdomain
 ([2605:a601:aac5:3700:9763:81c2:19e4:8a8f])
 by smtp.gmail.com with ESMTPSA id 75sm674558qkd.114.2021.03.04.16.23.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 04 Mar 2021 16:23:08 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH v6 03/14] error: grub_error format string add missing format
 code
Date: Thu,  4 Mar 2021 18:22:34 -0600
Message-Id: <e714b2edbba5692827e00c6161bde6b1edebe902.1614903653.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1614903653.git.development@efficientek.com>
References: <cover.1613700218.git.development@efficientek.com>
 <cover.1614903653.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::731;
 envelope-from=development@efficientek.com; helo=mail-qk1-x731.google.com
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
X-List-Received-Date: Fri, 05 Mar 2021 00:23:23 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/video/bochs.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/grub-core/video/bochs.c b/grub-core/video/bochs.c
index 7a249eb21..30ea1bd82 100644
--- a/grub-core/video/bochs.c
+++ b/grub-core/video/bochs.c
@@ -249,11 +249,11 @@ grub_video_bochs_setup (unsigned int width, unsigned int height,
     }
 
   if (width > BOCHS_MAX_WIDTH)
-    return grub_error (GRUB_ERR_IO, "width must be at most",
+    return grub_error (GRUB_ERR_IO, "width must be at most %d",
 		       BOCHS_MAX_WIDTH);
 
   if (height > BOCHS_MAX_HEIGHT)
-    return grub_error (GRUB_ERR_IO, "height must be at most",
+    return grub_error (GRUB_ERR_IO, "height must be at most %d",
 		       BOCHS_MAX_HEIGHT);
 
   if (width & (BOCHS_WIDTH_ALIGN - 1))
-- 
2.27.0


