Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1npYfN-0001cS-Qc
	for mharc-grub-devel@gnu.org; Fri, 13 May 2022 13:01:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39776)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1npYfJ-0001Zm-2o
 for grub-devel@gnu.org; Fri, 13 May 2022 13:01:21 -0400
Received: from mail-vk1-xa34.google.com ([2607:f8b0:4864:20::a34]:35828)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1npYfG-0004wo-2T
 for grub-devel@gnu.org; Fri, 13 May 2022 13:01:20 -0400
Received: by mail-vk1-xa34.google.com with SMTP id e7so4511817vkh.2
 for <grub-devel@gnu.org>; Fri, 13 May 2022 10:01:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=n+BlmZmvSNCktsfaL59+lALfYSxcyUnUPaguqsfvPwk=;
 b=qZvSRbNF0sjj8sA6JI11Wz4Q1CTM6o7/Em6O1bHo3MkqMPM9fnNpaqPBslzchwEvI0
 uOFIzETTRfgqOUQ8IEoVDg2NOoOlDJoPvIBwhmxdJ0FCyb9j0Tz4t18p6ZSlKkpkLtd1
 qI1V5tydt6WhR9lorHOzys7W62+WBjZXtShOHkr6mOIyX1CdY4pPgzVVrrs9l/BtXy9v
 zoR4B1BW/34ISPpfunFpT0N+6GyrJrxpUIplKSwbjnKzI6HCQmqDeW3S1P/s4rTXQUVE
 j44o0hwJIuod3nEjkOAAlbd6KUnyY0qQtleinAY7Hcwnzc6Cq7M1sPOnE9wHuMiNRryO
 Pa3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=n+BlmZmvSNCktsfaL59+lALfYSxcyUnUPaguqsfvPwk=;
 b=uIVZsJBvUgYRlhwBIq+vMsEyvaJjcAqV+Ymsfl/fyA/8NXsSa4FYjcQ4lRYB7FHuPL
 /DzD8PbhseVOLyO6cwmSx+++Tx/MMeoT0jPwkXNVLg5NiuOdi8AnnRMk0r+NWdh/G8ki
 MyGn/QtFC+f4NYWMZKew5cltFffB2Skntqf0ksO5ZRbC95Fnpc4/P05pvzJWsL3Wef1T
 gO4w43F+06PVCKWpyYYWRJSCk2aDIGi5mvsHheaZgiYB4QFpa+bQMEZS4QYVQERCjmi9
 OrNhLOpiDRKmfGhPGGjB9DYtTuaFwWQJDNBLAwr9PQow5/A+vKPSRtbGEAQa2oNofcgN
 W/Yw==
X-Gm-Message-State: AOAM5320eCs9mVX+1UWtd8nDIZwYQp4yUJjcDL0pRlSfZCgRIBqUqQPz
 9WpS4V7NTxTLkxzjsw4vMNGsbvd97r7JKbdp
X-Google-Smtp-Source: ABdhPJzSh87OExIomyDUDrobNkWC4pATnJAN6bB7RbPUdhR+l8jUu7KR62j19FnMO5vN1BHw8mHIFQ==
X-Received: by 2002:a1f:bd54:0:b0:34d:62d9:f5c5 with SMTP id
 n81-20020a1fbd54000000b0034d62d9f5c5mr2502094vkf.10.1652461276975; 
 Fri, 13 May 2022 10:01:16 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 g4-20020a1fe904000000b0034e6f1fd03esm346323vkh.8.2022.05.13.10.01.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 13 May 2022 10:01:16 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>,
 Patrick Steinhardt <ps@pks.im>, John Lane <john@lane.uk.net>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 2/5] cryptodisk: geli: Unify grub_cryptodisk_dev function
 names
Date: Fri, 13 May 2022 12:00:48 -0500
Message-Id: <80a284dbe19c45b2563ab6b3c975a301c168856c.1652461132.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1652461132.git.development@efficientek.com>
References: <cover.1652461132.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::a34;
 envelope-from=development@efficientek.com; helo=mail-vk1-xa34.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 13 May 2022 17:01:24 -0000

From: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>

Signed-off-by: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>
Reviewed-by: Patrick Steinhardt <ps@pks.im>
Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/disk/geli.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/grub-core/disk/geli.c b/grub-core/disk/geli.c
index 445a66878..91eb10122 100644
--- a/grub-core/disk/geli.c
+++ b/grub-core/disk/geli.c
@@ -240,7 +240,7 @@ grub_util_get_geli_uuid (const char *dev)
 #endif
 
 static grub_cryptodisk_t
-configure_ciphers (grub_disk_t disk, grub_cryptomount_args_t cargs)
+geli_scan (grub_disk_t disk, grub_cryptomount_args_t cargs)
 {
   grub_cryptodisk_t newdev;
   struct grub_geli_phdr header;
@@ -395,7 +395,7 @@ configure_ciphers (grub_disk_t disk, grub_cryptomount_args_t cargs)
 }
 
 static grub_err_t
-recover_key (grub_disk_t source, grub_cryptodisk_t dev, grub_cryptomount_args_t cargs)
+geli_recover_key (grub_disk_t source, grub_cryptodisk_t dev, grub_cryptomount_args_t cargs)
 {
   grub_size_t keysize;
   grub_uint8_t digest[GRUB_CRYPTO_MAX_MDLEN];
@@ -567,8 +567,8 @@ recover_key (grub_disk_t source, grub_cryptodisk_t dev, grub_cryptomount_args_t
 }
 
 struct grub_cryptodisk_dev geli_crypto = {
-  .scan = configure_ciphers,
-  .recover_key = recover_key
+  .scan = geli_scan,
+  .recover_key = geli_recover_key
 };
 
 GRUB_MOD_INIT (geli)
-- 
2.34.1


