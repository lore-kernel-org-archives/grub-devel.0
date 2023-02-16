Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pSYUK-0004R1-MM
	for mharc-grub-devel@gnu.org; Thu, 16 Feb 2023 02:15:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pSYUH-0004LG-U4
 for grub-devel@gnu.org; Thu, 16 Feb 2023 02:15:26 -0500
Received: from mail-qt1-x831.google.com ([2607:f8b0:4864:20::831])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pSYUG-0005dw-3s
 for grub-devel@gnu.org; Thu, 16 Feb 2023 02:15:25 -0500
Received: by mail-qt1-x831.google.com with SMTP id g18so1250323qtb.6
 for <grub-devel@gnu.org>; Wed, 15 Feb 2023 23:15:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=DCNQ8k/PY9DaTM+loxQaBTzE33sk8a1OBn4Iez1of+Q=;
 b=KdIxm7zr+WGaHRMtO3lGB667PBHL+IsZ0Oo0ZBb6k54xj0DK4Vk1SFW0h//3y53MZk
 gkCemg2jVeDZEuURK/XRo4k4FBPdlhBxP+ENuqhR/Z9K6PLVunvv/MYgAh+//Q5IZr8s
 9CAEvmtMX94/pyolltA7xO/j4la1gbq6jq4ksh4SIxSv4eN56+1/wORAgybBVEu46Ci3
 eygSbGY9jt/OhHj8aCotSeTf8JzAu+xfj3XwclBBZy1am4YYuPdgPV/aeze8EfKdRGVz
 Ddcpg0zOLYiZQq5zXoVrPzOSX3SY1BRAwYYBOZDQTki4C7bwh/XkHF+ih9Qh+Wi3Ufvo
 yRHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=DCNQ8k/PY9DaTM+loxQaBTzE33sk8a1OBn4Iez1of+Q=;
 b=tcbbRQqfr5j/cBiUVyTlK3gntbXTl1M54trWrQMCSeHxlC2R+kdWMjagwYGeQY3pnG
 pPY6PSzXw/rL/irXXBdyJkLBPVBoJbDSz8TgfGlpc6p85fYzIraSVl/X3zLRBL16+WJz
 tjK3h9A1wAIEBi+dRKzbN5c1SIEoxdgZckyMTTHlBjeYzeSGUbTGsEe6auQ6Aw6z4XtN
 PIyeGAu9IXcJiAFKFxXWiyQaRcFKZeEScrGTe0TRgHLsofLedJQExYZ81iOkAdeOmsJk
 77CWZrAJaT+tD+686UoJFGm/to/9dlacdxhkcro3iEPY8O1a04fbFXtb8XVHC5Q8rJTb
 nrMQ==
X-Gm-Message-State: AO0yUKX1gTPvl1sg/WJnq4SxUvYeCALLkAdFuirX6/py65AzBH1OJdVj
 Y+m/hWubjBXgursdLN4kk3/EyzTeRW+BRlFL
X-Google-Smtp-Source: AK7set8aZbL1ObhVd/QqKKT6g/sMcpW1xq3rH/8fFs8hFkKFLQl43DHTAHM1B3Z4fgxbPZd2394Maw==
X-Received: by 2002:a05:622a:c5:b0:3b9:d1c1:6da6 with SMTP id
 p5-20020a05622a00c500b003b9d1c16da6mr9085761qtw.7.1676531722727; 
 Wed, 15 Feb 2023 23:15:22 -0800 (PST)
Received: from localhost.localdomain ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 d15-20020ac8614f000000b003b6953fbb8fsm775971qtm.32.2023.02.15.23.15.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 15 Feb 2023 23:15:21 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Thomas Schmitt <scdbackup@gmx.net>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH 2/2] docs: Document that the functional test requires the
 package xfonts-unifont
Date: Thu, 16 Feb 2023 01:15:01 -0600
Message-Id: <bdc156866475e12adb2576185024750501f2d856.1676531227.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1676531227.git.development@efficientek.com>
References: <cover.1676531227.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::831;
 envelope-from=development@efficientek.com; helo=mail-qt1-x831.google.com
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
X-List-Received-Date: Thu, 16 Feb 2023 07:15:26 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 INSTALL | 1 +
 1 file changed, 1 insertion(+)

diff --git a/INSTALL b/INSTALL
index 620dcceb48..d1d5a6b88a 100644
--- a/INSTALL
+++ b/INSTALL
@@ -70,6 +70,7 @@ Prerequisites for make-check:
 * xorriso 1.2.9 or later, for grub-mkrescue and grub-shell
 * wamerican, for grub-fs-tester
 * mtools, FAT tools for EFI platforms
+* xfonts-unifont, for the functional tests
 
 * If running a Linux kernel the following modules must be loaded:
   - fuse, loop
-- 
2.34.1


