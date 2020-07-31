Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k1TkE-0006hI-R2
	for mharc-grub-devel@gnu.org; Fri, 31 Jul 2020 08:02:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45188)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k1TkC-0006ct-Su
 for grub-devel@gnu.org; Fri, 31 Jul 2020 08:02:36 -0400
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c]:34787)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k1TkB-0005Ul-5l
 for grub-devel@gnu.org; Fri, 31 Jul 2020 08:02:36 -0400
Received: by mail-pl1-x62c.google.com with SMTP id o1so17198073plk.1
 for <grub-devel@gnu.org>; Fri, 31 Jul 2020 05:02:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=6L+iWLET8e4LcGgkWnn9xKf82cJeYpPLv6CGJI9IKAE=;
 b=XXhCqiJPn0RwlY/b4FzSONPhFot8YQRgX69bO+GnRSbbdE3mNi2xbW9zuvqR8AS4EX
 3cLO2PLEDzqjZFndjK2rQCghXDRth4gvbVFYgTu7RYigBDpMiQ6Na9hj4Slr89wuKc9G
 B5+IstvXUasHQ9iISVNIWlTkmehWDkVlDZ+7YOD4zMBHv1R3ZS3GG/WGixd/rxao4QiX
 Svaii+1a4mv3S/MHtLwxzPn9WXpsiHL4NC2iHeywtXjmUpeyMQwjiio/7JX82qvCixuS
 NXIaODyTlVVy5xOZ/atCtHppSlWGU+yjNSpCFoMVsUVOOHzqJeOWSjiFSrLgztH893uS
 4mAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=6L+iWLET8e4LcGgkWnn9xKf82cJeYpPLv6CGJI9IKAE=;
 b=YdiuUMXk5kPxTPXd0u2VYK1rwAab/R3gvQq8Cg9iqYVl5bJtYR55BO6wE4idx7TgxA
 5J7C1YWZ9NAc7CtscLb64GQ7AdJHjJw9+YAWSDWipmfd+71NcgROsNKdS3+1YBXwRJpq
 KGzFQGVjbzeuZuwx+Pmmv8zqBMzISwm9RHaCf/bTEtjtN/WSuHS4hQOhsulM2AaqbDD4
 wRBsGDMoDVKQNS8ykVFSpLjjGzJEXmSJJQz4P2hdCgrPkqOknyktCdW6/eFu0E+EAcM+
 T/SP+FnURXo2D0+oUtj/Kspc0o+LgOtaL3I8Wl65FdkIo11rl2Rlf3Umt7ZJuR0TPSEv
 tqkw==
X-Gm-Message-State: AOAM5326+dKpIvuI3VPbcd2Hay4FI2SsSMV59NQRuhZXTAsGrudqyxs/
 E2cMsF5BNwrkGVpPLGLqD+UU5r+UOfY=
X-Google-Smtp-Source: ABdhPJyssbmve4b/LXwEKbFxqLnC8PL6OOuvCxlKPOkLC3aa6Vd8ToYBOq51kkSNf47qT2307EoB8w==
X-Received: by 2002:a63:444b:: with SMTP id t11mr3531158pgk.134.1596196953241; 
 Fri, 31 Jul 2020 05:02:33 -0700 (PDT)
Received: from localhost.localdomain ([189.216.105.24])
 by smtp.gmail.com with ESMTPSA id o4sm9781590pfd.25.2020.07.31.05.02.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 31 Jul 2020 05:02:32 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>, Patrick Steinhardt <ps@pks.im>
Subject: [CRYPTO-LUKS v1 04/19] cryptodisk: Add more verbosity when
 reading/writing cryptodisks.
Date: Fri, 31 Jul 2020 07:01:45 -0500
Message-Id: <5f5bd512648568065ccb2631628cc4ff4117bfbe.1596196383.git.development@efficientek.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1596196383.git.development@efficientek.com>
References: <cover.1596196383.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62c;
 envelope-from=development@efficientek.com; helo=mail-pl1-x62c.google.com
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
X-List-Received-Date: Fri, 31 Jul 2020 12:02:37 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/disk/cryptodisk.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
index 2791a4870..c21be7d52 100644
--- a/grub-core/disk/cryptodisk.c
+++ b/grub-core/disk/cryptodisk.c
@@ -753,8 +753,10 @@ grub_cryptodisk_read (grub_disk_t disk, grub_disk_addr_t sector,
 
   grub_dprintf ("cryptodisk",
 		"Reading %" PRIuGRUB_SIZE " sectors from sector 0x%"
-		PRIxGRUB_UINT64_T " with offset of %" PRIuGRUB_UINT64_T "\n",
-		size, sector, dev->offset);
+		PRIxGRUB_UINT64_T " with offset of %" PRIuGRUB_UINT64_T
+		" sectors and sector size of %u on disk (%s)\n",
+		size, sector, dev->offset, 1U << disk->log_sector_size,
+		dev->source_disk->name);
 
   err = grub_disk_read (dev->source_disk,
 			((sector + dev->offset) << (disk->log_sector_size
@@ -803,8 +805,10 @@ grub_cryptodisk_write (grub_disk_t disk, grub_disk_addr_t sector,
 
   grub_dprintf ("cryptodisk",
 		"Writing %" PRIuGRUB_SIZE " sectors to sector 0x%"
-		PRIxGRUB_UINT64_T " with offset of %" PRIuGRUB_UINT64_T "\n",
-		size, sector, dev->offset);
+		PRIxGRUB_UINT64_T " with offset of %" PRIuGRUB_UINT64_T
+		" sectors and sector size of %u on disk (%s)\n",
+		size, sector, dev->offset, 1U << disk->log_sector_size,
+		dev->source_disk->name);
 
   gcry_err = grub_cryptodisk_endecrypt (dev, (grub_uint8_t *) tmp,
 					size << disk->log_sector_size,
-- 
2.25.1


