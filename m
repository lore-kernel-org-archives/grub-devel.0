Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kqZGd-0006Ys-7H
	for mharc-grub-devel@gnu.org; Sat, 19 Dec 2020 05:15:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:45438)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kqZGY-0006WX-Pb
 for grub-devel@gnu.org; Sat, 19 Dec 2020 05:15:11 -0500
Received: from mail-io1-xd34.google.com ([2607:f8b0:4864:20::d34]:36534)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kqZGW-0001zA-Lm
 for grub-devel@gnu.org; Sat, 19 Dec 2020 05:15:10 -0500
Received: by mail-io1-xd34.google.com with SMTP id z136so4465638iof.3
 for <grub-devel@gnu.org>; Sat, 19 Dec 2020 02:15:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=GhKkhfj5xzdinNc0LmLGLbUc24VE/KbeI4dWAdvXAyY=;
 b=qNGg4NjPVRECvw1KL86JGeIuSF1V4WTYsrr+KPziCR/7xOznlqf4trc6EwErQcPC9W
 fDOrScWkM+ylOMyMMCVnKFFDAP+AJAjTi1GMLUFZvp32gUgk+EgFafwk7lDN+JB7RwpO
 2ll2OstYCur8fIEJdZWNkvyCFtrgvYjcF9SK3DpPPVZ+x7pTB+uLxqv4oSqufmLr1Mo3
 rhML3X7N+Rlb8T184PnyWo8kh/KQfAvwYHpiZw4QnECYw+JiGXTATd6tQKT7qcjpNaxq
 0mwhtPFXhgx0uBoTt2xPFLTOHSd23dtmeMpvfqATsJQUoqCgTk9fBnX7MLY2cOkdckci
 fezg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=GhKkhfj5xzdinNc0LmLGLbUc24VE/KbeI4dWAdvXAyY=;
 b=tXhTcCubqqeEdmH+fYx8AggKpByYzxPD6nFEgvN/2b8FnarR4qZfRdAyziFZStS68t
 Ix2jgC5EByKpp3/7rnIPMTzJEVriFjDtPcykS7sYZ6RVMsp5rpPBk1MUNqYVrV8yKs8X
 QyXm38W1qUOomHKX2oP6fCAo+2Goj2p1Q9tiEId4oqxXHQRMQPBbiDolRManMPuPGLeJ
 BQQqfJVQY4W9go1wtSP+Mek6crcscXdDdmY1F6bBSn6LMCf6l5jatM0H/CxP2wkSlyiS
 5NBD3CVX39b2QANqzx8T5UxpJfGASgEGDS0gZN73QBz333H37SiWU4caFquaun1D5z/f
 GFow==
X-Gm-Message-State: AOAM5339l5CfWKP94kU5vSxx4TkT4j64nxKJivl2ynPLu3RSFQ7Kf6X5
 yFpOuaLJ6t+f2Lj0yv9xFwyVLnmeWTY20g==
X-Google-Smtp-Source: ABdhPJw8jBeXi/RbNa4tNxB38JXsfi814iD9371XDRQPlU7qO1YLzE0veEo1LXA/rMunsVaszti/nw==
X-Received: by 2002:a02:9f8b:: with SMTP id a11mr7770766jam.108.1608372907578; 
 Sat, 19 Dec 2020 02:15:07 -0800 (PST)
Received: from localhost.localdomain ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id o195sm8821542ila.38.2020.12.19.02.15.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2020 02:15:07 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH 4/5] tests: Fix partmap_test for arm*-efi,
 disk numbering has changed
Date: Sat, 19 Dec 2020 04:14:39 -0600
Message-Id: <dbc8f54891174cb3c0d863d39a8e0b58287c949d.1608372033.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1608372033.git.development@efficientek.com>
References: <cover.1608372033.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::d34;
 envelope-from=development@efficientek.com; helo=mail-io1-xd34.google.com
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
X-List-Received-Date: Sat, 19 Dec 2020 10:15:11 -0000

Perhaps using a newer UEFI firmware is the reason for the created test disk
showing up as hd2 instead of hd3.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 tests/partmap_test.in | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tests/partmap_test.in b/tests/partmap_test.in
index 6ef518b0a..7353dc70e 100644
--- a/tests/partmap_test.in
+++ b/tests/partmap_test.in
@@ -89,7 +89,7 @@ case "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in
 	disk=arc/scsi0/disk0/rdisk0
 	;;
     arm*-efi)
-	disk=hd3
+	disk=hd2
 	;;
     *)
 	disk=hd0
-- 
2.27.0


