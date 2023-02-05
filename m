Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pOSrm-00060R-S9
	for mharc-grub-devel@gnu.org; Sat, 04 Feb 2023 19:26:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pOSrl-00060H-TH
 for grub-devel@gnu.org; Sat, 04 Feb 2023 19:26:45 -0500
Received: from mail-qt1-x834.google.com ([2607:f8b0:4864:20::834])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pOSrj-0001ZH-Uw
 for grub-devel@gnu.org; Sat, 04 Feb 2023 19:26:45 -0500
Received: by mail-qt1-x834.google.com with SMTP id g18so7168504qtb.6
 for <grub-devel@gnu.org>; Sat, 04 Feb 2023 16:26:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=wUYGVtpaSE+TxK8vmgioyqWBloDUh4nIiohoDlGZXXs=;
 b=NaWTNxCK6u6NcZeHXw5khcMDNLX13eGJ/Xb+O3cNc7sLib+CdFoKN+6FKlu/1FgsNj
 czTiiTUqFn2bKS+hmu8yMe8wR+Sn4ljTHGhlFS2OTsEC+SOB2UelagzGceDkEoz+Hqi2
 wKQGjJLZMyv6r88dZrutF9xFnBg7FrzekFDEt4qAJdYcaK5r5J9D7rRG6ZGjYEGdEq6p
 WNkT6JVy9ZKP8/0cWYqwzpLX8G4cEZMlzmd9PLRHCky/MvexkMvyk4wFuOCvjJn9o5z2
 Y0YC5d65QrZkgBd4DuIVD2LgXDTgt+ZAt7zuNffG+ku4svgCXQGhZ1sEdxk5Eyv7NF73
 aBRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=wUYGVtpaSE+TxK8vmgioyqWBloDUh4nIiohoDlGZXXs=;
 b=y0oE5/JXeQEfPtqtGUozikhAoHS0OHuhpc0tUKTtLBfycy283vYQrJ/pUYSNLMKo2N
 vcucQQYr6guwO3RIoePfgmi6JGKtt+MB02ePbOvsoykTOcD0RXyimg+6K8nAbELowU9G
 oUtlF4xoP8nHVNSZUG4NmxqCPxIoeJmre2IkYyfFs+gs+sxeeQM8L4yFva8k2d1LwpkC
 chuRHR2k+94nKbZ+fmUHw/TDO25eNx9mMKqKWdlD5IGM02M2XiKPfXSKhujEvp5x0+lp
 z2+ZUpV0G5b7YWcUnbTqAjuYrsB68PqIknSIiY07vdMn5vb9yO5rE9bXDi1B4ESQ13gL
 8IMA==
X-Gm-Message-State: AO0yUKXcMxvoaxExpq2kuZkmj/sIH9pqn8recZ72B2yu0jswUGSbNSyO
 4aQWx5PPliFkES5tASIjPGtweCzSZ0yoH9gf
X-Google-Smtp-Source: AK7set83MiczhGTti+YObDwa/rn349ba3Pu/evul3+RsMh8x/OHw+m0rfURN6H4NlNvGbO6qT0yCWg==
X-Received: by 2002:a05:622a:312:b0:3b7:ec1b:1fa7 with SMTP id
 q18-20020a05622a031200b003b7ec1b1fa7mr27756613qtw.43.1675556801771; 
 Sat, 04 Feb 2023 16:26:41 -0800 (PST)
Received: from localhost.localdomain ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 fg11-20020a05622a580b00b003b63b8df24asm4438964qtb.36.2023.02.04.16.26.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 04 Feb 2023 16:26:40 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH] tests/util/grub-fs-tester: Remove unused variable
Date: Sat,  4 Feb 2023 18:26:06 -0600
Message-Id: <20230205002607.1940581-1-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::834;
 envelope-from=development@efficientek.com; helo=mail-qt1-x834.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Sun, 05 Feb 2023 00:26:46 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 tests/util/grub-fs-tester.in | 2 --
 1 file changed, 2 deletions(-)

diff --git a/tests/util/grub-fs-tester.in b/tests/util/grub-fs-tester.in
index fd500ff8a0..064464eb2d 100644
--- a/tests/util/grub-fs-tester.in
+++ b/tests/util/grub-fs-tester.in
@@ -654,7 +654,6 @@ for LOGSECSIZE in $(range "$MINLOGSECSIZE" "$MAXLOGSECSIZE" 1); do
 	    PFIL="p.img"
 
 	    unset LODEVICES
-	    GENERATED=n
 	    LODEVICES=
 	    MOUNTDEVICE=
 	    
@@ -665,7 +664,6 @@ for LOGSECSIZE in $(range "$MINLOGSECSIZE" "$MAXLOGSECSIZE" 1); do
 		    | xrockridge_joliet_1999)
 		    MNTPOINTRW="$MASTER"
 		    MNTPOINTRO="$MASTER"
-		    GENERATED=y
 		    mkdir -p "$MASTER";;
 		    # No mkfs for GNU/Linux. Just unpack preformatted empty image
 		*)
-- 
2.34.1


