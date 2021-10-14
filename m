Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mb7oD-0004Oj-CJ
	for mharc-grub-devel@gnu.org; Thu, 14 Oct 2021 16:58:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36540)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mb7oC-0004La-Cs
 for grub-devel@gnu.org; Thu, 14 Oct 2021 16:58:36 -0400
Received: from mail-ot1-x332.google.com ([2607:f8b0:4864:20::332]:41521)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mb7oA-0000Ga-QW
 for grub-devel@gnu.org; Thu, 14 Oct 2021 16:58:36 -0400
Received: by mail-ot1-x332.google.com with SMTP id
 v2-20020a05683018c200b0054e3acddd91so9957293ote.8
 for <grub-devel@gnu.org>; Thu, 14 Oct 2021 13:58:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=PclT/a36odjfg+Lf60M6dfXF0HSLJclZ6JKqJGRfRZg=;
 b=5gc1MqMjC+CdQzuOBZUlKWQpuKy2B9hBcSGaIPVYbeXxnDmIv73ryNA02N+uPQ2/SN
 3jkCsA4GCnAxdBAL30mMUr7xwS4XVrgLB04nJ/82v9Hxek4/r4ASgmT61/ekGHfA2/7+
 jJBCqjykLn+eREqNxLwXhZfTAMGeO6Qv3i9rt4KVG4vwb1TRh110KoNwtdWgMqCRSn34
 pbhwJr2WqFVBg6JkqBI2uXhwLFitgClHH/HYZ6nm9D+Ph2LAsoDyMSxeGAAoT3/YNnrQ
 ZzGL1CJky+y9ePdxmI7gSxbzq0hS2nT3UMK52bK4nL3rjFC5BHVqD6FoXIzte1eZmPTR
 GQtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=PclT/a36odjfg+Lf60M6dfXF0HSLJclZ6JKqJGRfRZg=;
 b=4cs39ETSqqTs0ypleuUwsNVKVXu62XQIqezDitcv57NkJnZEoB+1rkzrOVom6bKDB/
 vAI9GvG45Aodzg5dHfpZ6sMQyKAHxrx43XYV+26nzAteS2g15dX2iR+7kpEOYZZj/I0p
 6TG17pT9ugvoJlO/FCqob5aw/fGZ07rdSx/iTjGmzqd9CBuHhSABHEDiT1DbNY9oLUtp
 WYk9IFb0cMbsMqZR93yzh4w556VVhKyrI/QTbL7dtwSQ/8GTVIhS/5blnbMFCPwgW6/a
 HB24haBM+kU2hSACR+/2KxUQvfg599+8BuM3pwti+AH2PHCTDEb8MFPJCv2Vz0fNRcky
 LnTw==
X-Gm-Message-State: AOAM532GxDrXTNUvWCzKsMBqJ6jbofUdnKPW+EmxnmIEyIM04DNNcR8q
 BYiP80XgYcDG69TEgZVXfo+hh6pv3jz7fQ==
X-Google-Smtp-Source: ABdhPJy9/+o+KEXi+nTiBI6IexzLbWxvRsOAjLN1nzp/VQr9OvfDYgWgBFqmlGXQWUCZoOjq7tCDiw==
X-Received: by 2002:a9d:458d:: with SMTP id x13mr4301712ote.290.1634245113521; 
 Thu, 14 Oct 2021 13:58:33 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id e2sm648255ooa.20.2021.10.14.13.58.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 14 Oct 2021 13:58:33 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 2/2] tests: In partmap_test,
 use ${parted} variable when checking for binary
Date: Thu, 14 Oct 2021 15:58:08 -0500
Message-Id: <d1aefde55548460d05768eb526a51cdef3c7ced3.1634244868.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1634244868.git.development@efficientek.com>
References: <cover.1634244868.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::332;
 envelope-from=development@efficientek.com; helo=mail-ot1-x332.google.com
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
X-List-Received-Date: Thu, 14 Oct 2021 20:58:36 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 tests/partmap_test.in | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tests/partmap_test.in b/tests/partmap_test.in
index bc2be78aa..a73c473b0 100644
--- a/tests/partmap_test.in
+++ b/tests/partmap_test.in
@@ -96,8 +96,8 @@ case "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in
 	;;
 esac
 
-if ! which parted >/dev/null 2>&1; then
-   echo "parted not installed; cannot test partmap"
+if ! which ${parted} >/dev/null 2>&1; then
+   echo "${parted} not installed; cannot test partmap"
    exit 99
 fi
 
-- 
2.27.0


