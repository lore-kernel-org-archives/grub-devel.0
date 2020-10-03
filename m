Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kOqSA-0007gO-L2
	for mharc-grub-devel@gnu.org; Sat, 03 Oct 2020 18:56:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54780)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kOqRw-0007eK-4m
 for grub-devel@gnu.org; Sat, 03 Oct 2020 18:56:21 -0400
Received: from mail-ot1-x343.google.com ([2607:f8b0:4864:20::343]:45668)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kOqRk-0000Fp-4C
 for grub-devel@gnu.org; Sat, 03 Oct 2020 18:56:18 -0400
Received: by mail-ot1-x343.google.com with SMTP id f37so1568756otf.12
 for <grub-devel@gnu.org>; Sat, 03 Oct 2020 15:56:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=jYG13T6cj7rcHcGiIyues1iqtm4Bgs9ZMGZUTsxjngE=;
 b=qCu9MI/519oIQshRyWb5Rb8zv5Ok3RTzqm6G/KQE+MezBs7nR/gkNfrYFbSa1vmRH0
 Hudtailp5W654jy9VasjpzkEZfgnCM/VIpmA733OxiIsDuAFU58NkBEy38SjUWa65wkH
 C63YoNjMqihbDbZs2E+CFUYo+10KI3k7rcNOso2h2DO8E1rabARgh/6tFT5Yr89Wz5XC
 EGKm0oqQ9AF5Hgp1pEHNpV5m56pSbuhbTFBvxTiYDDuDGuqEgDLirj2sAfT62PobtegP
 NO9wUMH9OWpSUhVihV/RoEl/5qkLViGM/5+F1StiQ6XFDI3emYVl1uyNAP7nuJx3IW3n
 tLuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=jYG13T6cj7rcHcGiIyues1iqtm4Bgs9ZMGZUTsxjngE=;
 b=Ydb5EMDx5517sJYzoojRCm97Qb/pC6Mu7glxJpcZhItcvkmQEQ1cRIOURJcKii5Kxd
 gNl2NwhGwrBoiEWXcodsZ8JyddZop37o0EKqU+1yJA0jcqgkDgKaERLNyWBx5OeX4by0
 opYbOnJRHSd9VoYDwnfv9upINF3SaIuOQMssGz3M5w6RFSd95EAIa7CQ1kD2gXxpYglC
 D02J4ILSLFXl2DaBEZkwbgcYHosuCjWmcF6ugqRygEFAfT3epTeLjjWqp5LNwCSBZEVL
 ylwS6qsn2KNQGt6EBeaamInPwJoKfR11UB3sYnvvvZ+XQbkUgzaCxCnb2AILyJBvpg85
 waVQ==
X-Gm-Message-State: AOAM5321opPArpoH8xF/X3F7GBxtLkrWw/u+Rb7urA7V+6q0cY11IcDn
 Z3SY8AaWHuvSMOvMxCGlABEpPQQMyY6Acw==
X-Google-Smtp-Source: ABdhPJxxkDFUUNwRIc+ZyRq/+TdJMENhXKQ2ZpHC8xQ8t4cmiNhnlCG9L0pxAKeb79F2ZG3oh4T67Q==
X-Received: by 2002:a9d:8d2:: with SMTP id 76mr6300033otf.270.1601765766961;
 Sat, 03 Oct 2020 15:56:06 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2.lan ([136.49.44.103])
 by smtp.gmail.com with ESMTPSA id d17sm1524580oth.73.2020.10.03.15.56.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 03 Oct 2020 15:56:06 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Patrick Steinhardt <ps@pks.im>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 07/10] cryptodisk: Replace some literals with constants in
 grub_cryptodisk_endecrypt.
Date: Sat,  3 Oct 2020 17:55:31 -0500
Message-Id: <b33733199f07a22f3de2f9ffb4e2e4eba7faa2b7.1601765266.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1601765266.git.development@efficientek.com>
References: <cover.1601765266.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::343;
 envelope-from=development@efficientek.com; helo=mail-ot1-x343.google.com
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
X-List-Received-Date: Sat, 03 Oct 2020 22:56:25 -0000

This should improve readability of code by providing clues as to what the
value represents.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/disk/cryptodisk.c | 12 +++++++-----
 include/grub/types.h        |  3 +++
 2 files changed, 10 insertions(+), 5 deletions(-)

diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
index 623f0f396..1a91c2d55 100644
--- a/grub-core/disk/cryptodisk.c
+++ b/grub-core/disk/cryptodisk.c
@@ -297,19 +297,21 @@ grub_cryptodisk_endecrypt (struct grub_cryptodisk *dev,
 	  }
 	  break;
 	case GRUB_CRYPTODISK_MODE_IV_BYTECOUNT64:
-	  iv[1] = grub_cpu_to_le32 (sector >> (32 - log_sector_size));
+	  /* The IV is the 64 bit byte offset of the sector. */
+	  iv[1] = grub_cpu_to_le32 (sector >> (GRUB_TYPE_BIT(iv[0])
+					       - log_sector_size));
 	  iv[0] = grub_cpu_to_le32 ((sector << log_sector_size)
-				    & 0xFFFFFFFF);
+				    & GRUB_TYPE_MAX(iv[0]));
 	  break;
 	case GRUB_CRYPTODISK_MODE_IV_BENBI:
 	  {
 	    grub_uint64_t num = (sector << dev->benbi_log) + 1;
-	    iv[sz - 2] = grub_cpu_to_be32 (num >> 32);
-	    iv[sz - 1] = grub_cpu_to_be32 (num & 0xFFFFFFFF);
+	    iv[sz - 2] = grub_cpu_to_be32 (num >> GRUB_TYPE_BIT(iv[0]));
+	    iv[sz - 1] = grub_cpu_to_be32 (num & GRUB_TYPE_MAX(iv[0]));
 	  }
 	  break;
 	case GRUB_CRYPTODISK_MODE_IV_ESSIV:
-	  iv[0] = grub_cpu_to_le32 (sector & 0xFFFFFFFF);
+	  iv[0] = grub_cpu_to_le32 (sector & GRUB_TYPE_MAX(iv[0]));
 	  err = grub_crypto_ecb_encrypt (dev->essiv_cipher, iv, iv,
 					 dev->cipher->cipher->blocksize);
 	  if (err)
diff --git a/include/grub/types.h b/include/grub/types.h
index 035a4b528..8b4267ebd 100644
--- a/include/grub/types.h
+++ b/include/grub/types.h
@@ -319,4 +319,7 @@ static inline void grub_set_unaligned64 (void *ptr, grub_uint64_t val)
 
 #define GRUB_CHAR_BIT 8
 
+#define GRUB_TYPE_BIT(type) (sizeof(type) * GRUB_CHAR_BIT)
+#define GRUB_TYPE_MAX(type) ((2 * ((1ULL << (GRUB_TYPE_BIT(type) - 1)) - 1)) + 1)
+
 #endif /* ! GRUB_TYPES_HEADER */
-- 
2.27.0


