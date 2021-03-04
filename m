Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lHcog-0006Yx-31
	for mharc-grub-devel@gnu.org; Wed, 03 Mar 2021 20:30:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:35924)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lHcoZ-0006W0-WF
 for grub-devel@gnu.org; Wed, 03 Mar 2021 20:30:08 -0500
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436]:43215)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lHcoX-0001oG-LI
 for grub-devel@gnu.org; Wed, 03 Mar 2021 20:30:07 -0500
Received: by mail-pf1-x436.google.com with SMTP id q204so16599109pfq.10
 for <grub-devel@gnu.org>; Wed, 03 Mar 2021 17:30:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=9J4CRXx+kZ1WKiXR7Tb3xxkTnjb0z/htfbRB6+sax5g=;
 b=ExhKjmHC26nbJBMVEO16ekKdbNpXxu1gh3yJOpjQEZMS6V10Uof/9TFQRe6MYfyilL
 0L1aYqN+3UaOBBGuuM+mxIf3kPRZuE9zGMGrMMMJ2O+rHz3RMjg3WdREpLm9UkHzIT5e
 wXrWtg96xtxBUQSlaGptYxA6Jn7ockfJPTdsIvMf2Lw1l/MmdCQYvUKxsUA5OAxm8/Ol
 m1GMYcKWjuYyNc6UEzS/K4PC6+sNHbARcQxRsS1lPXs1v8Ti5o52RgEdTdX8QJBVXvVT
 quz9ns3azFC9f/qjYY0STThYunZLaT3wC6cqJfNEzCD3e+bfq1fglotB+iJaJ/5JymlZ
 XMtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=9J4CRXx+kZ1WKiXR7Tb3xxkTnjb0z/htfbRB6+sax5g=;
 b=eD+QVml4rlkTDNmoTlIbplQS4EkSz6qG+Z7FzHJs5m+KlBpFJgtmPIoXdxbqYwxQFf
 Yuw93wNYFPGhaXOnYo+LAGaJSBZSMGEDXBvuekPlAs3ZoAk5OYVKRhWF+cQE+RdavgK0
 rx5acKKb+M5yiBTCRUi2FklIe1Q8UV2kgDc2E5bDXPMi5dP0yS3UYtglCefD6vhkEYTM
 I95SBJKs6dqjxHfnioGMNQxp68odjTx+/VJl9E7pSa9CGFmFsB1BxgKmEN7ikEOP6iqB
 NnmWeGDl3//1yPlWNUrIFbE7jDetPktAO44kSA3fVIyuPRX/JUBJ0mQ5XZQJCzs9B1lP
 T6Lw==
X-Gm-Message-State: AOAM530pF1s/cFRfZCAcAxlzT1Gqr2UiRitquVMdmHR12xo+KgR/5Baa
 /p/aVb77ITYfPwZiZwj1p+1ewXJ989Cjvg==
X-Google-Smtp-Source: ABdhPJxdEiY/+wPkZt29GlvmPqcgaciOozSh93yf4hKSvwLZ3hES+vOwY8d0SBGHWkSDTXlVTy8VRg==
X-Received: by 2002:a62:2e83:0:b029:1db:8bd9:b8ad with SMTP id
 u125-20020a622e830000b02901db8bd9b8admr1613554pfu.74.1614821403968; 
 Wed, 03 Mar 2021 17:30:03 -0800 (PST)
Received: from localhost.localdomain
 ([2605:a601:aac5:3700:a76b:9596:1e1a:28ee])
 by smtp.gmail.com with ESMTPSA id c193sm318190pfc.180.2021.03.03.17.30.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 03 Mar 2021 17:30:03 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH v5 08/13] error: Use PRI* macros to get correct format string
 code across architectures
Date: Wed,  3 Mar 2021 19:29:13 -0600
Message-Id: <a743fa73c800b183e870f58fce28396a741e124c.1614820843.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1614820843.git.development@efficientek.com>
References: <cover.1613700218.git.development@efficientek.com>
 <cover.1614820843.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::436;
 envelope-from=development@efficientek.com; helo=mail-pf1-x436.google.com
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
X-List-Received-Date: Thu, 04 Mar 2021 01:30:09 -0000

Also remove casting of format string args so that the architecture dependent
type is preserved.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/loader/i386/pc/linux.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/grub-core/loader/i386/pc/linux.c b/grub-core/loader/i386/pc/linux.c
index 814988ab9..2a2995201 100644
--- a/grub-core/loader/i386/pc/linux.c
+++ b/grub-core/loader/i386/pc/linux.c
@@ -230,9 +230,10 @@ grub_cmd_linux (grub_command_t cmd __attribute__ ((unused)),
       && GRUB_LINUX_ZIMAGE_ADDR + grub_linux16_prot_size
       > grub_linux_real_target)
     {
-      grub_error (GRUB_ERR_BAD_OS, "too big zImage (0x%x > 0x%x), use bzImage instead",
-		  (char *) GRUB_LINUX_ZIMAGE_ADDR + grub_linux16_prot_size,
-		  (grub_size_t) grub_linux_real_target);
+      grub_error (GRUB_ERR_BAD_OS, "too big zImage (0x%" PRIxGRUB_SIZE
+		  " > 0x%" PRIxGRUB_ADDR "), use bzImage instead",
+		  GRUB_LINUX_ZIMAGE_ADDR + grub_linux16_prot_size,
+		  grub_linux_real_target);
       goto fail;
     }
 
-- 
2.27.0


