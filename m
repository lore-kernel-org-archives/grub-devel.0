Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lHcoT-0006Ry-9V
	for mharc-grub-devel@gnu.org; Wed, 03 Mar 2021 20:30:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:35832)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lHcoO-0006PI-F7
 for grub-devel@gnu.org; Wed, 03 Mar 2021 20:29:56 -0500
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634]:39914)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lHcoK-0001gx-RD
 for grub-devel@gnu.org; Wed, 03 Mar 2021 20:29:56 -0500
Received: by mail-pl1-x634.google.com with SMTP id j6so1576602plx.6
 for <grub-devel@gnu.org>; Wed, 03 Mar 2021 17:29:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=FjNrzWyCD1wqzzwLDmSBuyy/UksqukrZdVlB1Gvc2Xw=;
 b=BZAOw5VSwzfgXC6PO6dx3BpRiPQnYJN0SCRKi7VBOt5Wzg04II2L+7hShG8bZIF5DU
 M14J4NRZzKGykmWu0pV0tYRupXoHKjk5iecblUQ3HMFbVCUI1oQZk5nOrTcCm6OW7L6l
 p8t9Smu/ah1rws5dJZkl2Ku3EmHCdI4JKdUoho9elHRz7QqeJej2fVPUwW33iz+N4LXZ
 hUKDaooVxsvR6Ln9je2FJ3LkhHnR0WLks8WMSqD0+qzhcz8ioLBuoA8dIAyGgL1OKUM/
 +fnNEecRx6pyEhBu2wkjNl6a2Q985pdFCNTm5EkVO2bZslSVBSsqY0O7Dx5BrJ88C8cY
 6L/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=FjNrzWyCD1wqzzwLDmSBuyy/UksqukrZdVlB1Gvc2Xw=;
 b=IAgfOSBScd0Lf1A7o9uKqt51qxW3SmdviignaJoJ0sXF7pc9XdPOJ2HOp3IHEEpNGx
 jpy/8t8F5r+n4yJifPwgzq/E0sLEDpml1pJZRs8fKxvIEriXqYdN6r9cfjk3si/L5foF
 S+aN7Rrnx1o3L9oxxU9HBVEMwHb8GGEvhtcptwx+ToxY9gz/Z2SJoApv3vbVD/8b1YSk
 Omy8K4TCMs+DBQWVwjwHFd+1FVMN3fBoghUn/rHQconYXlwyBbGgNBCwJbzs1uFfUjHY
 Ye4E9iept9MBqXvIsNybtJa/TFDlqXsZq/VyKpxWNyK20lEPCRM+KenY3+C+hZAE9kMK
 kjaQ==
X-Gm-Message-State: AOAM531YOMuEN6hjC7DOpRpX8eHo0XWDshuQSjDfG1/4vebbGnU1qrHm
 OpezRBmVuf8jiAq1/UVhtF/DsuIWNNii/g==
X-Google-Smtp-Source: ABdhPJwZIyxjA5s3yCnxlzLJfv5rmQccoUqzV9+xQ0PJmHkbk3Nt+ds22Ot6Ck4315/+XNCr9BTSIg==
X-Received: by 2002:a17:902:7897:b029:e2:c149:cbe6 with SMTP id
 q23-20020a1709027897b02900e2c149cbe6mr1659118pll.68.1614821390658; 
 Wed, 03 Mar 2021 17:29:50 -0800 (PST)
Received: from localhost.localdomain
 ([2605:a601:aac5:3700:a76b:9596:1e1a:28ee])
 by smtp.gmail.com with ESMTPSA id c193sm318190pfc.180.2021.03.03.17.29.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 03 Mar 2021 17:29:50 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH v5 03/13] error: grub_error format string add missing format
 code
Date: Wed,  3 Mar 2021 19:29:08 -0600
Message-Id: <34ef75b20148c5643a4b57ac83ec6c23dfd3dcee.1614820843.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1614820843.git.development@efficientek.com>
References: <cover.1613700218.git.development@efficientek.com>
 <cover.1614820843.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::634;
 envelope-from=development@efficientek.com; helo=mail-pl1-x634.google.com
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
X-List-Received-Date: Thu, 04 Mar 2021 01:29:58 -0000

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


