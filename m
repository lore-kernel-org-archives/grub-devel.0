Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k0tza-0002v1-BS
	for mharc-grub-devel@gnu.org; Wed, 29 Jul 2020 17:52:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50768)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k0tzW-0002r6-GR
 for grub-devel@gnu.org; Wed, 29 Jul 2020 17:52:02 -0400
Received: from mail-qk1-x744.google.com ([2607:f8b0:4864:20::744]:46573)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k0tzQ-0006Km-3R
 for grub-devel@gnu.org; Wed, 29 Jul 2020 17:52:02 -0400
Received: by mail-qk1-x744.google.com with SMTP id d14so23764874qke.13
 for <grub-devel@gnu.org>; Wed, 29 Jul 2020 14:51:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=cPQxN6t/NEF0V2CLPNyHV2Q3TiglsBCY57CzOtxO5PA=;
 b=cs9vz+r0datuPEgrqb67+qpwST43V5iWaoYeo2C65B7Qv0lPKXLOx0M3YAr3YCz1UV
 LruNqCAFaypk9liRLuiEl8tqTEcGCkMhoNXVrNOZsxGGII/f8M3nNb8KPHEvL1iXD0rC
 Cce/QuRXR1envnsTXTUKPqUahntXEUCHIUTvDNPK0SPKjrvAtAPPMFhRTfaUe0GCqdPM
 XXf6s/xKtXtiSJqunU0TAOUSc7QA8m7FT4VI1+xwWxVPB/fbkBKIHk9f2D4udRr3NUKZ
 boaZxkZ5siRiO8anUsHyMbKrafZnv22pqwa9HhMNmwOnqhYaMwCM44f8m4XYIN4irbWq
 KjcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=cPQxN6t/NEF0V2CLPNyHV2Q3TiglsBCY57CzOtxO5PA=;
 b=VJue/PzwdSMynVLvuLvOi0QI5SpKIQoVfje7IP2RaWWdG34emwTYd4icc/D1dGcJyI
 k16QPJ84qPp64rK6G+4Ym7jK9n677vOZVD59Rj15G/A9hhgdWYtD2VNg9ZLnFdeGW70L
 359Tjx2RDHmRISsgp8YoO9iYs6FW1ik7CNic8OUNZTmTFmIISiWp1DyfXUzISknOBdIS
 7Om+qDZ5J9wGPfYn0E+UUFhQmOlkSw7Wr5d7WSb8GX8Cr0Is+lA59F+lTDJkPJ0epMBM
 belcETtbB65Tsins6/0G74Quezbkum8q6xKDrNrijo5y3WNs8YyyPNp6Ns01kflwZPKJ
 17ZA==
X-Gm-Message-State: AOAM533nTfEvarbaZ22nFc1DDkGDpS4xnfaD6eDk1wQblo3EcGuLcFAp
 ie2vwGScgSGxxG5PWf723LmqKJITJUZ1VQ==
X-Google-Smtp-Source: ABdhPJzGoARtgxq0Tk3QQEhQCQUXrQw4+TfNeGi7+iZkC4LGwWQvw6au8Qz43PaxQmKx2m8cf/tjPw==
X-Received: by 2002:ae9:ebd0:: with SMTP id
 b199mr33236456qkg.294.1596059514763; 
 Wed, 29 Jul 2020 14:51:54 -0700 (PDT)
Received: from localhost.localdomain ([189.216.105.24])
 by smtp.gmail.com with ESMTPSA id n127sm2804165qke.29.2020.07.29.14.51.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 29 Jul 2020 14:51:54 -0700 (PDT)
From: development@efficientek.com
To: grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>, Patrick Steinhardt <ps@pks.im>
Subject: [PATCH 08/17] cryptodisk: Unregister cryptomount command when
 removing module.
Date: Wed, 29 Jul 2020 16:50:13 -0500
Message-Id: <a0426d2dcda5921fe071864161fe6a71f2cd16f5.1596056714.git.development@efficientek.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1596056714.git.development@efficientek.com>
References: <cover.1596056714.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::744;
 envelope-from=development@efficientek.com; helo=mail-qk1-x744.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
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
X-List-Received-Date: Wed, 29 Jul 2020 21:52:02 -0000

From: Glenn Washburn <development@efficientek.com>

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/disk/cryptodisk.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
index f460ab838..bc38687e4 100644
--- a/grub-core/disk/cryptodisk.c
+++ b/grub-core/disk/cryptodisk.c
@@ -1317,5 +1317,6 @@ GRUB_MOD_FINI (cryptodisk)
 {
   grub_disk_dev_unregister (&grub_cryptodisk_dev);
   cryptodisk_cleanup ();
+  grub_unregister_extcmd (cmd);
   grub_procfs_unregister (&luks_script);
 }
-- 
2.25.1


