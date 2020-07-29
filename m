Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k0tzS-0002nQ-O4
	for mharc-grub-devel@gnu.org; Wed, 29 Jul 2020 17:51:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50712)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k0tzP-0002kv-Ba
 for grub-devel@gnu.org; Wed, 29 Jul 2020 17:51:55 -0400
Received: from mail-qk1-x742.google.com ([2607:f8b0:4864:20::742]:44395)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k0tzN-0006KJ-LR
 for grub-devel@gnu.org; Wed, 29 Jul 2020 17:51:54 -0400
Received: by mail-qk1-x742.google.com with SMTP id j187so23756122qke.11
 for <grub-devel@gnu.org>; Wed, 29 Jul 2020 14:51:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=J3fxOuWTplJglD8odikCduiZzUV1yAvvjdPhARFoKW8=;
 b=pxHaXElVrllhx4ixTkQb9hVcjR3mWm6y16neo59GvDRBJj2ZmD888YVj/6JSmpPHwB
 6YzfA7j4YbqTpNtYzd+I2DBzyCYYDmjUTWPnpc2UF22Ad8lmcvUfEMEUcuhXxaSAlMj7
 Ftye9Q2QCL7Gbk5C6IHPXylSfGx7AAaKm5uHQVW/VK9JbQOFjd6ZIeHmabiOlT7gZjxF
 R3XKnf5NmvIwI9JjRHrkqD0kdXhh9DPecZFVfkFSiyT3XVcqHjL4Wxz1s7IaSPIfvnRm
 zoP4DIurRlf6Lf5Nh9zHihGiT47H0NFpoVMXBX4El4dgfOBCWtptMhRF0wV1o2zUpBCS
 N/IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=J3fxOuWTplJglD8odikCduiZzUV1yAvvjdPhARFoKW8=;
 b=XP/gS9vlMGtmwNJhvj8xAiIvHQ6jipBFOSpIRivRuLRePgHosF+mWZGOTqpbkFAm2J
 hkkZTndQ0yzFjT9F5BJH2Kol1MrCFrCgECnty+w7d3EydEVfbiMoJWoKgRERt6RSOf7Y
 Cs70aX3L8YFG89xO2vcNluHsiajTKINI5ayMEkR7x997QpgZrXJ3Sr0drqP3V1MaARll
 EJrRPyCtTWDtqc8B0zbjKYMNuxAdhVkvGqs5cZJmOVUR4Jp0j1xhJ7llFFRYPpbA7ox7
 1RVH4zVgzmIJwtAFOt6MUUhu3WiZV099HPqsaIhbZyo0zoJuUBpJRq9CHoqHrNruvXXy
 12pw==
X-Gm-Message-State: AOAM533GTdMp8QJLGm/G60FjarXwVtYJT+A36voDQWYg9EouDcCCYMMt
 weie9MoxqiRywb4mQ1YnGLLUOJWKauitfQ==
X-Google-Smtp-Source: ABdhPJz9JNvTXDjqPGmxxLs5U5WdPwYDFYXCZuKYpRqvFKzRwdFzr33iCEVkYbm1wE70CkxlQZ1fxg==
X-Received: by 2002:a37:5b46:: with SMTP id p67mr35977798qkb.346.1596059512202; 
 Wed, 29 Jul 2020 14:51:52 -0700 (PDT)
Received: from localhost.localdomain ([189.216.105.24])
 by smtp.gmail.com with ESMTPSA id n127sm2804165qke.29.2020.07.29.14.51.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 29 Jul 2020 14:51:51 -0700 (PDT)
From: development@efficientek.com
To: grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>, Patrick Steinhardt <ps@pks.im>
Subject: [PATCH 06/17] luks2: grub_cryptodisk_t->total_length is the max
 number of device native sectors.
Date: Wed, 29 Jul 2020 16:50:11 -0500
Message-Id: <1435ab49fdbac61ad4c189982724f8ef25c533a2.1596056714.git.development@efficientek.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1596056714.git.development@efficientek.com>
References: <cover.1596056714.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::742;
 envelope-from=development@efficientek.com; helo=mail-qk1-x742.google.com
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
X-List-Received-Date: Wed, 29 Jul 2020 21:51:55 -0000

From: Glenn Washburn <development@efficientek.com>

The total_length field is named confusingly because length usually refers to
bytes, whereas in this case its really the total number of sectors on the
device. Also counter-intuitively, grub_disk_get_size returns the total
number of device native sectors sectors. We need to convert the sectors from
the size of the underlying device to the cryptodisk sector size. And
segment.size is in bytes which need to be converted to cryptodisk sectors.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/disk/luks2.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
index e3ff7c83d..632309e3c 100644
--- a/grub-core/disk/luks2.c
+++ b/grub-core/disk/luks2.c
@@ -416,7 +416,7 @@ luks2_decrypt_key (grub_uint8_t *out_key,
   grub_uint8_t salt[GRUB_CRYPTODISK_MAX_KEYLEN];
   grub_uint8_t *split_key = NULL;
   grub_size_t saltlen = sizeof (salt);
-  char cipher[32], *p;;
+  char cipher[32], *p;
   const gcry_md_spec_t *hash;
   gcry_err_code_t gcry_ret;
   grub_err_t ret;
@@ -602,9 +602,10 @@ luks2_recover_key (grub_disk_t disk,
       crypt->log_sector_size = sizeof (unsigned int) * 8
 		- __builtin_clz ((unsigned int) segment.sector_size) - 1;
       if (grub_strcmp (segment.size, "dynamic") == 0)
-	crypt->total_length = grub_disk_get_size (disk) - crypt->offset;
+	crypt->total_length = (grub_disk_get_size (disk) >> (crypt->log_sector_size - disk->log_sector_size)) 
+			       - crypt->offset;
       else
-	crypt->total_length = grub_strtoull (segment.size, NULL, 10);
+	crypt->total_length = grub_strtoull (segment.size, NULL, 10) >> crypt->log_sector_size;
 
       ret = luks2_decrypt_key (candidate_key, disk, crypt, &keyslot,
 			       (const grub_uint8_t *) passphrase, grub_strlen (passphrase));
-- 
2.25.1


