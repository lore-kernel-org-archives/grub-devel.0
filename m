Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k1TkA-0006X4-6Q
	for mharc-grub-devel@gnu.org; Fri, 31 Jul 2020 08:02:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45142)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k1Tk8-0006UV-Ni
 for grub-devel@gnu.org; Fri, 31 Jul 2020 08:02:32 -0400
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634]:44131)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k1Tk7-0005U3-1D
 for grub-devel@gnu.org; Fri, 31 Jul 2020 08:02:32 -0400
Received: by mail-pl1-x634.google.com with SMTP id w17so17174918ply.11
 for <grub-devel@gnu.org>; Fri, 31 Jul 2020 05:02:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=UMR5Crdm197rLZJMjl3YCvOtBFJdo+NHZJD8dYYs3N0=;
 b=gpDVNojFccuWOrRh/6+WhQNRfNTx+wLy1jEBk6IZKG7+aPHThpkCPSx3DmK64uGcRT
 lun028ckWyofNCGQchPugIGhsYGgNG81WsZxOAoRdevLgNC+c+OKiXh5BBkMRCkMnyTO
 BNxqsie/WuFcF24mkJaNUZ7xV1UlN7SwwSMcrJeSk5IdfdHgK/qS5ruL7VxQskWsd+w9
 4pG6pi26CZjr47XQvYpiV3pyVo02stUN4m0sMiDB/vMcl1ycO4LgPc3Ln1ohUBJctSlr
 FKvk0ZnVH++Yilx4/n1zxrfgJbVve822tFiZYLXcxgXgIQz2GT2y9pg1qp6feqG02tCQ
 mGCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=UMR5Crdm197rLZJMjl3YCvOtBFJdo+NHZJD8dYYs3N0=;
 b=DVWMm3LqNMAgod1WjJ8kbzzn3OViW9T+ZmPjHfBrIC+/cYssb8J2fc9GbMXAOpS47e
 Kj88tI606e4Qd4SEZCxUt0jAO1en8qb1pJIx1e1f5oyBE+1knRFWXWGgdywb34nWNcKS
 g6Mc7I6MUaA4ChJjaYmsEQgjO/qp6uTvs7H89J4V8R1Qdw/D+++nuTQacDk6cqisV4iT
 v2Ddrc6a+9ug6hZjvz33e9w9TWEnoCV/pJoQHq7F1b/+lGR2EQICZfR+siI1r3csYgOr
 mSx4QqEMK+8YabLCW7mP/JhVeZXKrsAI7+0b7SDih8CmSd8Gx379LtpweKRXctoZLzos
 nTxA==
X-Gm-Message-State: AOAM5303ZEQIQuPRGMMgXwO6u6+0v3lLy4yMHYRc4cMOL+HNMWEBdnKw
 MqHOLeoc506Da9EgkmtokWfga6KkhCU=
X-Google-Smtp-Source: ABdhPJzwo73ta+4cjme/8QFt5UP2FAgssAHj2fvev1WSMZwUis7kfs0RROJrGbsOpPYXYcdEnxlc9w==
X-Received: by 2002:a62:8782:: with SMTP id i124mr3327602pfe.267.1596196949239; 
 Fri, 31 Jul 2020 05:02:29 -0700 (PDT)
Received: from localhost.localdomain ([189.216.105.24])
 by smtp.gmail.com with ESMTPSA id o4sm9781590pfd.25.2020.07.31.05.02.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 31 Jul 2020 05:02:28 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>, Patrick Steinhardt <ps@pks.im>
Subject: [CRYPTO-LUKS v1 02/19] cryptodisk: Fix cipher IV mode 'plain64'
 always being set as 'plain'.
Date: Fri, 31 Jul 2020 07:01:43 -0500
Message-Id: <a78e8bbcc898a58d8ff5a962d4ef155eca5e6122.1596196383.git.development@efficientek.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1596196383.git.development@efficientek.com>
References: <cover.1596196383.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::634;
 envelope-from=development@efficientek.com; helo=mail-pl1-x634.google.com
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
X-List-Received-Date: Fri, 31 Jul 2020 12:02:32 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/disk/cryptodisk.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
index 1897acc4b..d8f66e9ef 100644
--- a/grub-core/disk/cryptodisk.c
+++ b/grub-core/disk/cryptodisk.c
@@ -501,10 +501,10 @@ grub_cryptodisk_setcipher (grub_cryptodisk_t crypt, const char *ciphername, cons
 
   if (cipheriv == NULL)
       ;
-  else if (grub_memcmp (cipheriv, "plain", sizeof ("plain") - 1) == 0)
-      mode_iv = GRUB_CRYPTODISK_MODE_IV_PLAIN;
   else if (grub_memcmp (cipheriv, "plain64", sizeof ("plain64") - 1) == 0)
       mode_iv = GRUB_CRYPTODISK_MODE_IV_PLAIN64;
+  else if (grub_memcmp (cipheriv, "plain", sizeof ("plain") - 1) == 0)
+      mode_iv = GRUB_CRYPTODISK_MODE_IV_PLAIN;
   else if (grub_memcmp (cipheriv, "benbi", sizeof ("benbi") - 1) == 0)
     {
       if (cipher->cipher->blocksize & (cipher->cipher->blocksize - 1)
-- 
2.25.1


