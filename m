Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kiZg9-0004eG-IS
	for mharc-grub-devel@gnu.org; Fri, 27 Nov 2020 04:04:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:32884)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kiZg8-0004c0-Ez
 for grub-devel@gnu.org; Fri, 27 Nov 2020 04:04:32 -0500
Received: from mail-lf1-x144.google.com ([2a00:1450:4864:20::144]:37726)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kiZg6-0005RM-NM
 for grub-devel@gnu.org; Fri, 27 Nov 2020 04:04:32 -0500
Received: by mail-lf1-x144.google.com with SMTP id s30so6047394lfc.4
 for <grub-devel@gnu.org>; Fri, 27 Nov 2020 01:04:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=v3yaceqryIZxpTvcvBa4zxuEM4Fe6oR6DhPpou5H0LM=;
 b=uqhUr8fTHxRtZSc8LtaYd+aHZ6zSjRfv66cTcvfjNTJdKIrQO/fr+YkEzDr8vV5FB+
 1716HGp3bId4K0meiL227Yxh5TO9RaJpJKqT3oKQffpTpDVvmgQHkHY0Fg4zVZni4BEt
 xsXs/qRkjHARGnIDb5T5Zf2jM/6NCki/JUkOsz9XXoYXVEcyCz6KKGXUf/bNrK6cnpmB
 8eXReh7KHNb4y+Monv+7M0OptSb1uwnStlXrdRxhqvDxkcp072yDQ0uEo6B7VkXlRiaC
 v/YlaeUCCfv+ZTqrI6IpT/bR9EJtc1ruySnBbjAlCrqamvvBk3os2iu1EtRn736n/vCW
 dQuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=v3yaceqryIZxpTvcvBa4zxuEM4Fe6oR6DhPpou5H0LM=;
 b=TSBZmWLw9TheT3Jr+xY19yjYysCEuOu4s45jE3lmMRLMA5bb0r/JBQR0ox7hj/sg5t
 lLYo7TvUZ8ZQ1Lw6+aUppwhQOcY39RNmRzJti3qm4yG/ZWzMZj7vvrgz/duC4akM5Guf
 wjiNcZ3QvpWtsdztnZCfyBhpvSdCy3/ZnzXtZNtVzaoYIxS8oBLUk7+MwnPd12TP7kH4
 HTEspD1qqRjZUstfMq0w4nHVy4w9qceojt+Dr/R5KEE0/HlXAiawCenXFjT6leO6VNso
 ndW8EsbFLBMM1e4Ppz1R9/+f30bnaCn4wcWMt5ryagHH2b0ky85fCeQrD2epXFUn6PmD
 3w0w==
X-Gm-Message-State: AOAM531i9qhfGli4vVkrjiIlZwv24CG4YfnnSaur5ZDcyg07/uXuQ6Zn
 9RkR5OKSqbCmu0XNgKqnkb8fgavJJWsEYA==
X-Google-Smtp-Source: ABdhPJxBXuP6r31Stn62Sr4C1qseXhBP9gi+GSEMdkZmsHO1V5y2+m/AvwXpXWFT27iEU5XUvUe4tA==
X-Received: by 2002:a19:4f0e:: with SMTP id d14mr2969666lfb.530.1606467868769; 
 Fri, 27 Nov 2020 01:04:28 -0800 (PST)
Received: from localhost.localdomain ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id g2sm880675lja.87.2020.11.27.01.04.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 27 Nov 2020 01:04:28 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Patrick Steinhardt <ps@pks.im>, Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v6 03/12] luks2: Remove unused argument in grub_error
Date: Fri, 27 Nov 2020 03:03:35 -0600
Message-Id: <8527be145fcccf8b8acd155102cd66248141c794.1606467382.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1606467382.git.development@efficientek.com>
References: <cover.1604723348.git.development@efficientek.com>
 <cover.1606467382.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::144;
 envelope-from=development@efficientek.com; helo=mail-lf1-x144.google.com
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
X-List-Received-Date: Fri, 27 Nov 2020 09:04:32 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/disk/luks2.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
index c390ea3e6..619e57aad 100644
--- a/grub-core/disk/luks2.c
+++ b/grub-core/disk/luks2.c
@@ -203,7 +203,7 @@ luks2_parse_segment (grub_luks2_segment_t *out, const grub_json_t *segment)
       grub_json_getstring (&out->size, segment, "size") ||
       grub_json_getstring (&out->encryption, segment, "encryption") ||
       grub_json_getint64 (&out->sector_size, segment, "sector_size"))
-    return grub_error (GRUB_ERR_BAD_ARGUMENT, "Missing segment parameters", type);
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, "Missing segment parameters");
 
   return GRUB_ERR_NONE;
 }
@@ -231,7 +231,7 @@ luks2_parse_digest (grub_luks2_digest_t *out, const grub_json_t *digest)
 
   if (grub_json_getsize (&size, &segments))
     return grub_error (GRUB_ERR_BAD_ARGUMENT,
-		       "Digest references no segments", type);
+		       "Digest references no segments");
 
   for (i = 0; i < size; i++)
     {
@@ -243,7 +243,7 @@ luks2_parse_digest (grub_luks2_digest_t *out, const grub_json_t *digest)
 
   if (grub_json_getsize (&size, &keyslots))
     return grub_error (GRUB_ERR_BAD_ARGUMENT,
-		       "Digest references no keyslots", type);
+		       "Digest references no keyslots");
 
   for (i = 0; i < size; i++)
     {
-- 
2.27.0


