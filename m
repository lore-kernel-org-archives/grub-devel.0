Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kpJnO-0000eS-M4
	for mharc-grub-devel@gnu.org; Tue, 15 Dec 2020 18:31:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:54452)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kpJnJ-0000bZ-CZ
 for grub-devel@gnu.org; Tue, 15 Dec 2020 18:31:50 -0500
Received: from mail-qk1-x742.google.com ([2607:f8b0:4864:20::742]:33953)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kpJnG-00014D-Q8
 for grub-devel@gnu.org; Tue, 15 Dec 2020 18:31:48 -0500
Received: by mail-qk1-x742.google.com with SMTP id c7so20985657qke.1
 for <grub-devel@gnu.org>; Tue, 15 Dec 2020 15:31:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=ZHhECD24/j+lM52gT3PbSOecuP2XN0EyW7eZGPWTDl8=;
 b=yEvUI1NAmSXlO7AR2ET1UKx7lcLQhf7U6x5lRLE4VNbpW0dd4xGB9xdBQjr9sYzeKu
 62Ug1VtvVZra7lf1jti9LZ2or/t3RSK1disXgsE+kvAOzsTl4nVRSHF6Do1ET9Em2aG0
 fVShqOTgwE8BNZGqWOlwYRm0x/17fQ4JcshHfH2F7dVyHBL7KQMNgJiDieaclsKUcpxx
 Zvr8rbvQjwQinHgRhdDmydh2esVp6x2Sq0fKN3MIy+T7ORorozHMN/e1YZP4jd8iOQ2M
 fX3XIsJaW7MYrU1OwUEadQCWA/gFOwzdc4pJok6sc5uIGgd9x5LksvnkE7R1D/vF7tdO
 nRZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=ZHhECD24/j+lM52gT3PbSOecuP2XN0EyW7eZGPWTDl8=;
 b=O0L2NvVXak1vyJAhz90zWpMk58IOZAYKUE5ITM72RQze4z1m4O3H5ftbCdpvHUsx9Z
 AET1GzqOQl1OhEsFxCMNV5GmPFhnBMoPtS7qKzF4Ep2Vuu1RxP8yF3rj2w4wTuRtm7Di
 uTdFbo3eGp36dWw7ORlW1WdSXvXEieN3H5/P3PHCW9XGKOQx1l4e7QAtry4I7jebKGEW
 4verXPThPL5lX/meaJCG3gD+4gKeB5Kez8pWE/dUKeHX0AMQypmqq3spjZgngXgVWAtG
 w5fB2lhOogzLNMHtXqinnZMr8ecZ/bpNjqxmWazZPUcGV00ecwZ/iU5DwjwmqXk2xilJ
 oZ1A==
X-Gm-Message-State: AOAM533i5TTw25NMurEfz7D/Z8SxbzupdWa+W83TQXKZ5BUiDEYWpa6o
 uNt0IzfJi8PU7sS/bzA3/OBbpA0tMmZ+Qw==
X-Google-Smtp-Source: ABdhPJx3DSsjyeZ8zbzgXsDahWP6bfFECnwlRD6Zoni9mhAZ8C0PgsKp3tF6drawhOL93X7ML0q2nA==
X-Received: by 2002:ae9:ef12:: with SMTP id d18mr42454286qkg.473.1608075105869; 
 Tue, 15 Dec 2020 15:31:45 -0800 (PST)
Received: from localhost.localdomain ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id x49sm45583qtx.6.2020.12.15.15.31.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2020 15:31:45 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Patrick Steinhardt <ps@pks.im>, Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v9 6/6] luks2: Use grub_log2ull to calculate log_sector_size
 and improve readability
Date: Tue, 15 Dec 2020 17:31:11 -0600
Message-Id: <30dfc9ee59a290c41e971c7b255045c58547ec36.1608074337.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1608074336.git.development@efficientek.com>
References: <cover.1608074336.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::742;
 envelope-from=development@efficientek.com; helo=mail-qk1-x742.google.com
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
X-List-Received-Date: Tue, 15 Dec 2020 23:31:50 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/disk/luks2.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
index 0e5061243..1ff89089e 100644
--- a/grub-core/disk/luks2.c
+++ b/grub-core/disk/luks2.c
@@ -642,8 +642,7 @@ luks2_recover_key (grub_disk_t source,
 
       /* Set up disk according to keyslot's segment. */
       crypt->offset_sectors = grub_divmod64 (segment.offset, segment.sector_size, NULL);
-      crypt->log_sector_size = sizeof (unsigned int) * 8
-		- __builtin_clz ((unsigned int) segment.sector_size) - 1;
+      crypt->log_sector_size = grub_log2ull (segment.sector_size);
       /* Set to the source disk/partition size, which is the maximum we allow. */
       max_crypt_sectors = grub_disk_native_sectors(source);
       max_crypt_sectors = grub_convert_sector(max_crypt_sectors,
-- 
2.27.0


