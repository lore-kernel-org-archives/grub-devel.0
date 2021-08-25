Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mImy0-0002f3-Qk
	for mharc-grub-devel@gnu.org; Wed, 25 Aug 2021 03:04:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54526)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mImxz-0002eb-2v
 for grub-devel@gnu.org; Wed, 25 Aug 2021 03:04:55 -0400
Received: from mail-qk1-x732.google.com ([2607:f8b0:4864:20::732]:42929)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mImxx-0002Xw-AY
 for grub-devel@gnu.org; Wed, 25 Aug 2021 03:04:54 -0400
Received: by mail-qk1-x732.google.com with SMTP id t4so11646758qkb.9
 for <grub-devel@gnu.org>; Wed, 25 Aug 2021 00:04:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=GhKkhfj5xzdinNc0LmLGLbUc24VE/KbeI4dWAdvXAyY=;
 b=iGlmB7PPuZOoOGp7Gy+u2NGNYL/YL+khYLkVWjLpbQ4CMQ/L80KG9G3bR34TXUhF6j
 OmhHJH5H+H+biQ0XSDRMTa/Ig8Q5TtXuxE2pK/svG/gpEknGeRtIQ2HqkHmKqajzuTLa
 aKY++58XinNmiwtUljiOWj87Q0uYmJdWSuosmHSPeJk3zvmSpPbgL+hQTBw9ooo2j7Jn
 P7zSfH3WfvKHeFSP9pHy41kiEzkysXVyukvV2SAPWB1EoTNhmQ3A2sdRUIs2FtT6ueNz
 IVFeaeWTIR4ljAi3FCi2FiYFNdxwlE+w3zuQUlto+14jAd4hQ6xGws/nvh1H7B9Dt8rZ
 se5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=GhKkhfj5xzdinNc0LmLGLbUc24VE/KbeI4dWAdvXAyY=;
 b=TKEF8AXNuyLZxfGVtag/JfiWZOA2t/xDQIDwLBdYiyYkQ2y5KBwH3T9NgnMMrROzQ1
 IzikoIDY1imkiHX41uQF/3mRUIsGmATwV+sX0S94M5IcOiWLHwkz91NmcVV86NyqgwCP
 D94q53Rgey0FTTD0ALdARouAYc5c8VRa5WJLb696VXRVXycAvaEzBuzLLYai04HA9zjV
 jZio80xNcnrBhKhqYLKeyv/rZYQyru9K1SjGl8i6QLrU9/wxyBPJ1xImdfc83FzKSGH3
 Qt9sZC1kxW6e66GKNdkK0nN6id6t1WIRdAyq0Y4LO0dKe4bzF7o5y0PEFIZVKYwZ0Xhq
 IDnA==
X-Gm-Message-State: AOAM530fiHZuwdxbI+YJxPhfvb/6cXQBp3HOmstXunsZiRSvPlY1jH3f
 9kpYGDo31RAQ7ltfccgegRoJXBmJHWTIF1ee
X-Google-Smtp-Source: ABdhPJzS87Ds+48vZjJmX4Ipz1lEor3zbLRfue/PgMO+rQTqv3E0kb04hslh/q0kYXDbNKK6Aimp8w==
X-Received: by 2002:a37:8f44:: with SMTP id r65mr31134739qkd.20.1629875091637; 
 Wed, 25 Aug 2021 00:04:51 -0700 (PDT)
Received: from localhost.localdomain ([199.58.83.11])
 by smtp.gmail.com with ESMTPSA id g1sm12444585qkd.89.2021.08.25.00.04.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 25 Aug 2021 00:04:51 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 2/8] tests: Fix partmap_test for arm*-efi,
 disk numbering has changed
Date: Wed, 25 Aug 2021 02:03:56 -0500
Message-Id: <62ed781c88e60aee1048737e4e06557476f9659f.1629874373.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1629874373.git.development@efficientek.com>
References: <cover.1629874373.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::732;
 envelope-from=development@efficientek.com; helo=mail-qk1-x732.google.com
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
X-List-Received-Date: Wed, 25 Aug 2021 07:04:55 -0000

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


