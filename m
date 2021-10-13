Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1maSKB-0006Jk-7s
	for mharc-grub-devel@gnu.org; Tue, 12 Oct 2021 20:40:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36700)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1maSK0-0005wT-8A
 for grub-devel@gnu.org; Tue, 12 Oct 2021 20:40:41 -0400
Received: from mail-qt1-x836.google.com ([2607:f8b0:4864:20::836]:33454)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1maSJy-0000d1-6P
 for grub-devel@gnu.org; Tue, 12 Oct 2021 20:40:39 -0400
Received: by mail-qt1-x836.google.com with SMTP id w2so1158296qtn.0
 for <grub-devel@gnu.org>; Tue, 12 Oct 2021 17:40:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=6jg7Dp4uB0MWmzk2G31pg0pWzHPmU/JfYU4ywzMAj+M=;
 b=c98B/fUdvZB/2gxZy2XqvXGznwdnG/LDYHqkKJ1vF8/2oCo9n5Q60LQJ4heVsx2Ioe
 bTYb+tX3PFHiJHkEn6asIN1SIS8e4IaJqTteH0o3kzFOBj7YdLitV+ef6Wzf71Qy5cJ7
 BNLu0fzN0elEdMYbCyXeN8k5E+Difht+s9KcUaEu3kuNIIUX5R7QBZQMmTNxbrS8m0aL
 otlN7dvZrvMBGepNH8HROMi2Iwisoq+UZ236RfemKG7PcCF6zUX8PkvPYCSGifvWK6E8
 vsWs48uuUnr5xa2pKPyJjXwNMRP05zh4c+yxG4PYFr0y/rM9V7l+tKfVXdJg+Zkrjwxz
 BJtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=6jg7Dp4uB0MWmzk2G31pg0pWzHPmU/JfYU4ywzMAj+M=;
 b=OutTIMfEAuSD5AXU9OA4IMx3e0R21FFpCvYFq7apFyyNdTVL7P19AcZq08hvS3qrLX
 tag6rTxcMGNI44zCGqndLpL958/kbJ0/3QB8W3OGvqUH2AJbspTVqBEo317CWbFsVmRX
 R7rVep/5z52hRJbmK0Fj9Y9Gsm6+8uMIkEthI7/BVrCR1apOkASvGVCrWbJzqGSxuNzR
 T59oIPynBx2hUzAV0qTPFaiWRh//sTF4yZBofXEhsPNIanVnFhJoEtm7hm3pe/jO3tZ1
 3cTEG2gl3D9Ks1RNIfEXhyxGvcJ5GO3wUpPIzPn1lTRMQvn5KtfwV+bQi3lCr6nBzDd+
 6hmw==
X-Gm-Message-State: AOAM530u5lN+mf0ld7DUI82hH4DyEUlbPE2HF1nB4uQDkbujDbfHjW0l
 ePflU+gZj0Db2AtfWzoF/k5+pk3/J77OMw==
X-Google-Smtp-Source: ABdhPJzxSIbKx1fwRSM5TaOe3DXKO1n9PfYzS6fvUP3trzqxLCzjwIc2+K8lEczsZVuVM3f+jNW97A==
X-Received: by 2002:ac8:58d6:: with SMTP id u22mr22660199qta.7.1634085637290; 
 Tue, 12 Oct 2021 17:40:37 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id x18sm6682367qkx.94.2021.10.12.17.40.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 12 Oct 2021 17:40:36 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH v4 9/9] tests: Use @BUILD_SHEBANG@ autoconf var instead of
 literal shell
Date: Tue, 12 Oct 2021 19:40:03 -0500
Message-Id: <a7119dfc443be0e8d1151d0c4bf1e0ade230ebcf.1634084103.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1634084103.git.development@efficientek.com>
References: <cover.1634084103.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::836;
 envelope-from=development@efficientek.com; helo=mail-qt1-x836.google.com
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
X-List-Received-Date: Wed, 13 Oct 2021 00:40:42 -0000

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


