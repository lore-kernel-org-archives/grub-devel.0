Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mRMuL-0005b5-EN
	for mharc-grub-devel@gnu.org; Fri, 17 Sep 2021 19:04:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59234)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mRMuJ-0005Vy-08
 for grub-devel@gnu.org; Fri, 17 Sep 2021 19:04:35 -0400
Received: from mail-io1-xd33.google.com ([2607:f8b0:4864:20::d33]:44877)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mRMuH-0005ob-1c
 for grub-devel@gnu.org; Fri, 17 Sep 2021 19:04:34 -0400
Received: by mail-io1-xd33.google.com with SMTP id y197so488601iof.11
 for <grub-devel@gnu.org>; Fri, 17 Sep 2021 16:04:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=ETz/sYzQHXgfEmGfTYW46roDMn2ACbFzAaIiaMIYnm0=;
 b=rARyC96Zb7qoLjBdKG8gruqBcP4K+F0zskY8TMcVZKyW3rdf+zZiqkatFv+Lks4Iv5
 ZvGb0lcBcR1S+K/TKmAoH9eYbQkjMXVD8mvwQKV+abZg9ILWmaOTYZV3ifk6XCq8WMXD
 SyttMj65dPbbEaBZ1kJbK4ybgaYIwEdEYJK7w3BsbSD5MMXGeyJjBJ4j0UR66VNDSpr0
 z9liFFrsre6tji+THQ/iPq1uscK1UZOmlsLhQN53sFdJFyC8bV+E/u8nS6lXvpFs/HRd
 vck5i7JueP4VMjkGqRF6NYmCQCXIqWH2zChXby3XHXMoFXQgEpyOeH9X7h8NTFQjnmuP
 iQBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=ETz/sYzQHXgfEmGfTYW46roDMn2ACbFzAaIiaMIYnm0=;
 b=rTM7oYrfYYDjmzSr7HUwenzNwKIqP72uJlZ0UUiaNThr3K9/wiMc+NSByUgDjcssLV
 p2HUO4woxNPr5FNYv7y848kMkXfZllAkgj6ruMcY0kTX0uUKjIAjom35oJJyuAfTovKU
 nm5roO+wdWcXbncoGPpLZM6j7Qg2RFl3+tGGxj7q0qF2tVyZ++shxjxvlRDUS6n8IrKV
 SEwobb2I9JqS9eoTrYgs/qiEzyE2tKVGFRL5K7BpkA9gAlz9LpM1erVMHXkUl3p3Wu49
 2nhHa90v6Shhs7xsVHdHYHmlrhi2Rc3NaeXj0GUbvpdT1b8AO+X3RVLsSvT+2OWoIWul
 ErRg==
X-Gm-Message-State: AOAM531O5JTksjxebQCk/cQSAOfbsBwk7yxrFcUSgs/yMLx9qxzlPWUP
 eA6+2qolwIOS6pLt3U3qs0+7sn57H+oTSR4O
X-Google-Smtp-Source: ABdhPJxD2QnGNoIkAo4ZcsoWRkYjvNTI7wBoOq9TRgMCmJRTXmnhTbrZEdIAyg65DlK+i5ilsJljhg==
X-Received: by 2002:a6b:c3cb:: with SMTP id t194mr10518762iof.50.1631919871689; 
 Fri, 17 Sep 2021 16:04:31 -0700 (PDT)
Received: from localhost.localdomain ([2806:103e:1d:2421:9e05:7c55:51:e84b])
 by smtp.gmail.com with ESMTPSA id s7sm4218127ioc.42.2021.09.17.16.04.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 17 Sep 2021 16:04:31 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH 02/10] tests: mkreiserfs only supports 4096 block size
Date: Fri, 17 Sep 2021 23:03:56 +0000
Message-Id: <20210917230404.1587915-3-development@efficientek.com>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20210917230404.1587915-1-development@efficientek.com>
References: <20210917230404.1587915-1-development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::d33;
 envelope-from=development@efficientek.com; helo=mail-io1-xd33.google.com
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
X-List-Received-Date: Fri, 17 Sep 2021 23:04:35 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 tests/util/grub-fs-tester.in | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/tests/util/grub-fs-tester.in b/tests/util/grub-fs-tester.in
index 9f6f26f26..ab58a96c8 100644
--- a/tests/util/grub-fs-tester.in
+++ b/tests/util/grub-fs-tester.in
@@ -126,8 +126,10 @@ for LOGSECSIZE in $(range "$MINLOGSECSIZE" "$MAXLOGSECSIZE" 1); do
 	    MAXBLKSIZE=4096
 	    ;;
 	xreiserfs*)
-	    MINBLKSIZE=512
-		# OS LIMITATION: 8192 isn't supported.
+	    # OS LIMITATION: mkreiserfs says block sizes smaller than 4k are
+	    # not supported and bails. Its been this way since at least 2014.
+	    MINBLKSIZE=4096
+	    # OS LIMITATION: 8192 isn't supported.
 	    MAXBLKSIZE=4096
 	    ;;
 	x"mdraid"*)
-- 
2.32.0


