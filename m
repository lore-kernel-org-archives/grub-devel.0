Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lLcqe-0004e9-2b
	for mharc-grub-devel@gnu.org; Sun, 14 Mar 2021 22:20:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40432)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lLcqa-0004Wt-R5
 for grub-devel@gnu.org; Sun, 14 Mar 2021 22:20:44 -0400
Received: from mail-ot1-x32c.google.com ([2607:f8b0:4864:20::32c]:39377)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lLcqX-00048O-Qc
 for grub-devel@gnu.org; Sun, 14 Mar 2021 22:20:44 -0400
Received: by mail-ot1-x32c.google.com with SMTP id x28so6353765otr.6
 for <grub-devel@gnu.org>; Sun, 14 Mar 2021 19:20:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=6jg7Dp4uB0MWmzk2G31pg0pWzHPmU/JfYU4ywzMAj+M=;
 b=dv/fdBbs8fpOev5rFtvSXgBHii94JQ2oLK4XNRUpgPjTRTFcrpa13Tzb63uEDJkgDP
 wkjAfrwp/gvJ/wA21EUuYVWQ0ETfcjKeye+c3ee/wZw3JnOmalLWHht4ROzUFmfTKNsz
 ZdYrcY2B1rpWCIK8Spuzkupl0pl4PsOZ0N0DsR59KJwSwLIN5i/XnHGKhVBJcQYGY1/t
 NLn74PnukMELJzpMSszt7j/J0Z0gwQXno+FTiuxdFxzVUJ8C2YAiuE6Rp5OXXjimq+Qv
 9wK1XVoq1/NzCtntYop9ObpTtyuQanVkhPNmWdpXL6jNSJamJoraEDBuGKBTur7+Sxk/
 u12A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=6jg7Dp4uB0MWmzk2G31pg0pWzHPmU/JfYU4ywzMAj+M=;
 b=nTWnFyEXmwGaVyKO8qL0eQGBTjV1VEbqrpghqZoeYumaITCIvtc6teRVjXN8LTUJdC
 deKiPtOUY8rLkEhtQ8hxHCLzUuCb8J05A5qNIBPn0tVW5v/KirRs+uAtqixlyoWYRpp+
 sQecPw1lBhY0vmmZctHEz17NmbfLia3M+SA+EDYN/8p2RbQLr3PkXGBnU9Z8cT1V6H3I
 hcayQXdjz2qLMVIsDKMdvFLapDzLzZTnAQB2wtg4FbYVstFaH1xND4icuMq11A9wD5Ft
 dqUyWO8zxnFoJd4BNjFVfnsF8zyuygWJV2w3Yh7dVHvIXC7dQgsAYXwYvm4iTHuBwJdC
 ZTKQ==
X-Gm-Message-State: AOAM530o1x2TWxR2ORzgdH1VMDI/Ur9ZO4YOKCeFXUooTGYEUtl6/8bi
 887qApx+xRsxskov8mN2zMvFoyfUn4wELg==
X-Google-Smtp-Source: ABdhPJzqoSn2CY8BUc56x6qyyBSLQFpa/kgPcvT18ozA5ubFQyads+I9QidyV8D15oDpiJbp1IbF+g==
X-Received: by 2002:a9d:114:: with SMTP id 20mr12457993otu.191.1615774840632; 
 Sun, 14 Mar 2021 19:20:40 -0700 (PDT)
Received: from localhost.localdomain
 ([2605:a601:aac5:3700:b5e5:83e3:99ae:e6e8])
 by smtp.gmail.com with ESMTPSA id t22sm6733206otl.49.2021.03.14.19.20.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 14 Mar 2021 19:20:40 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 8/8] tests: Use @BUILD_SHEBANG@ autoconf var instead of
 literal shell
Date: Sun, 14 Mar 2021 21:20:23 -0500
Message-Id: <1ce100fcb877de196de50f1f2388aa9afb7c2f8d.1615773047.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1615773047.git.development@efficientek.com>
References: <cover.1615773047.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::32c;
 envelope-from=development@efficientek.com; helo=mail-ot1-x32c.google.com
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
X-List-Received-Date: Mon, 15 Mar 2021 02:20:45 -0000

This bring this test in line with the rest of the test scripts.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 tests/f2fs_test.in | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tests/f2fs_test.in b/tests/f2fs_test.in
index 1ea77c826..8c415db61 100644
--- a/tests/f2fs_test.in
+++ b/tests/f2fs_test.in
@@ -1,4 +1,4 @@
-#!/bin/sh
+#!@BUILD_SHEBANG@
 
 set -e
 
-- 
2.27.0


