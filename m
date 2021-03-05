Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lHyFn-0004Zp-IE
	for mharc-grub-devel@gnu.org; Thu, 04 Mar 2021 19:23:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:51806)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lHyFj-0004OP-24
 for grub-devel@gnu.org; Thu, 04 Mar 2021 19:23:35 -0500
Received: from mail-qk1-x72a.google.com ([2607:f8b0:4864:20::72a]:42835)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lHyFS-0006SZ-2d
 for grub-devel@gnu.org; Thu, 04 Mar 2021 19:23:34 -0500
Received: by mail-qk1-x72a.google.com with SMTP id z190so326718qka.9
 for <grub-devel@gnu.org>; Thu, 04 Mar 2021 16:23:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=Wpjo9P3OSVV8jcDNqlqGgv+xdJOjhtk3itrzO0oY1eE=;
 b=YaG7BKIRd1u48YHLnt4xrdUzB8WEC17x+noWIjJRCH4o5EbClceAoYnRaI0Cntwraf
 RsFs0K3NL4Df9ldxKmSd/8uslKfr+rbL8oKZ1amkp1WT1p+ZNlCwkEAu5PnDF1ITYY6a
 PLet2rG8GGJL8MSoyAXGVqySj2OH/flapqjMVGqzRqRsTZValCj+8D5rfWhPwrjkDKBl
 sXAZmyj0n8LdLfAnsQIH0BoAaH1OfHnF8x9HKANS/oqI9sQUKUwQktXKSEZIW+uMUE2Z
 ImYutNRG+b60WKW9KwiqwOkx4luo6WHZb7/51y+5cQ9Kf4azOzBpZoZu0RbdRA/fGtBz
 5/Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=Wpjo9P3OSVV8jcDNqlqGgv+xdJOjhtk3itrzO0oY1eE=;
 b=owNGsMf0JvpnOtqg8T3FZ/K8+dQ5TLKGLKVThssd5geOoQZxl+i5D2uc00l0xA6GSR
 foDt2rEkKR6ln6NBSR/qQFj9v5ARMns+t6EM/gFwNU9PIet1Zj3SGetgHTBwrM8B9/L/
 fIiUiJtzOQZsY3jAB57C9BO33yVBLyMc/aO6FWR6ncz3qINPUekwlwl7tkE6DoQ0sAZR
 nG5md5z2A+s0zDgqGNmCLsMIoRPAQPz15Tqd/HEEkIMK5OxwD3prG7K6KtEUPMsTk2hx
 qDk14C8Wj9TwkyzJJ7X349wcEk8lP8bVQv9Hmd4tb/UKQyRrwNDPynywq9tWIuKkvo7d
 +PyA==
X-Gm-Message-State: AOAM533YRSjBvk+ecvzVGmd1Jp11qHtc+cANGsj5ZLIlCVfQ53tCVcZs
 CGpyLBCihMMzbuPcxAfh2jrM6ka5juge/Q==
X-Google-Smtp-Source: ABdhPJyyvCuFzRH7hqbnRTQxmYdD+v7pg0NwQ/1tsDZxTmG5VZKyhlpbKE1F3mMySmoDuf4BZg2O5Q==
X-Received: by 2002:a37:4641:: with SMTP id t62mr6484010qka.147.1614903797030; 
 Thu, 04 Mar 2021 16:23:17 -0800 (PST)
Received: from localhost.localdomain
 ([2605:a601:aac5:3700:9763:81c2:19e4:8a8f])
 by smtp.gmail.com with ESMTPSA id 75sm674558qkd.114.2021.03.04.16.23.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 04 Mar 2021 16:23:16 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH v6 11/14] error: Use format code PRIuGRUB_UINT64_T for 64-bit
 typed fileblock in grub_error
Date: Thu,  4 Mar 2021 18:22:42 -0600
Message-Id: <bacdaf296d63e7f696c4a03049b8b2e2776af3eb.1614903653.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1614903653.git.development@efficientek.com>
References: <cover.1613700218.git.development@efficientek.com>
 <cover.1614903653.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::72a;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72a.google.com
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
X-List-Received-Date: Fri, 05 Mar 2021 00:23:36 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/fs/hfsplus.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/grub-core/fs/hfsplus.c b/grub-core/fs/hfsplus.c
index 361e5be49..2a69055c7 100644
--- a/grub-core/fs/hfsplus.c
+++ b/grub-core/fs/hfsplus.c
@@ -199,7 +199,8 @@ grub_hfsplus_read_block (grub_fshelp_node_t node, grub_disk_addr_t fileblock)
 	  || !nnode)
 	{
 	  grub_error (GRUB_ERR_READ_ERROR,
-		      "no block found for the file id 0x%x and the block offset 0x%x",
+		      "no block found for the file id 0x%x and the block"
+		      " offset 0x%" PRIuGRUB_UINT64_T,
 		      node->fileid, fileblock);
 	  break;
 	}
-- 
2.27.0


