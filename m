Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1klEmW-0000Y8-A9
	for mharc-grub-devel@gnu.org; Fri, 04 Dec 2020 12:22:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:40116)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1klEi5-0008Nz-6f
 for grub-devel@gnu.org; Fri, 04 Dec 2020 12:17:45 -0500
Received: from mail-io1-xd42.google.com ([2607:f8b0:4864:20::d42]:36895)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1klEgQ-0008LE-4E
 for grub-devel@gnu.org; Fri, 04 Dec 2020 12:17:09 -0500
Received: by mail-io1-xd42.google.com with SMTP id p187so6489314iod.4
 for <grub-devel@gnu.org>; Fri, 04 Dec 2020 09:14:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=ru6bfKnE8Kdam8YZrnfTUvpFXT5pM4sXor+no8O3oXY=;
 b=IWaSUYrptxktn+JJ29Mx+L0tM3V336SU2X5fvcqYP7+YVSs/aieyEmrZ4wnEJN3yVw
 IENh2mZUO9zfifgYsC4a3Ghs18QGwOkyGFa3m2mWPSDblWditlMp5MG7WmASdLvEe+t6
 8bC+FbZrjJZgsNaJ9GPHmDutkU7lCxlfs32YymSpJyQWUV/Q2k/hnRMQuCvt3bWOSnzy
 ufeiFbTaxqTFbRBtiRRI/QV7P6xVdbsN3dBQlGb3x6eaRHypCagqnwUeTTo/0KGUQqJO
 97XEvPKyEwFZAwjXWgZDQ5CHdLUm3TY99QdQ2W0oqWPysd75GD1SIsdcdUg91MuAYxXN
 c8yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=ru6bfKnE8Kdam8YZrnfTUvpFXT5pM4sXor+no8O3oXY=;
 b=ZwykhFu84aWRQM5YyP4eqzDoxNLxFJE/7PvP8QRdl0RL5EYiNbSDQWzPokp2/Xlh1k
 h76JkdAERctaCmsODAeJnvnGOquurIq1zEc++SMlxFW+5N33ZIhqqmja8CCumsBvisxW
 09z/tdTjmibJ+9zXbO5fJG35+NhOMeLL8J2Y4fVFPO4pyLGl2VIGfsSETKoeI/8zsSz6
 oiZTGIj17tvkLXAvroc873ZM1pVMT68BK6wEgb/P6VKEuLmGWb0HAD7KkHJ04xgVVQB6
 ahollwAMeJ32xFhNrthrgTSGgP4z3/q9qORVzqZpnu982uEWC6d/z4JQbePLxOSmz1rc
 AqRA==
X-Gm-Message-State: AOAM530z6kSOj7q9i5w+VRPfrUunhhE+UhiMHQXp9JSiLRjKCRxNW8pz
 HSJbV9U9tecvR+7d2kxV1t+MJXDW0Gowaw==
X-Google-Smtp-Source: ABdhPJzUrh/yejsETbDv9zgr5P5YoDtlgLVvGYHvx4apcIiCQ96uvh0uofR7M5KeTjsI5F5W9BpaEw==
X-Received: by 2002:a02:5e81:: with SMTP id h123mr7719661jab.36.1607100254749; 
 Fri, 04 Dec 2020 08:44:14 -0800 (PST)
Received: from localhost.localdomain ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id w3sm1754909iol.9.2020.12.04.08.44.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2020 08:44:14 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Patrick Steinhardt <ps@pks.im>, Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v7 03/17] luks2: Remove unused argument in grub_error
Date: Fri,  4 Dec 2020 10:43:32 -0600
Message-Id: <d1a36aa790e3c67b885564c84defb696774e6ea2.1607098915.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1607098915.git.development@efficientek.com>
References: <cover.1604723348.git.development@efficientek.com>
 <cover.1607098915.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::d42;
 envelope-from=development@efficientek.com; helo=mail-io1-xd42.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-List-Received-Date: Fri, 04 Dec 2020 17:18:21 -0000

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/disk/luks2.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
index d96764a02..bdb90e4b6 100644
--- a/grub-core/disk/luks2.c
+++ b/grub-core/disk/luks2.c
@@ -200,7 +200,7 @@ luks2_parse_segment (grub_luks2_segment_t *out, const grub_json_t *segment)
       grub_json_getstring (&out->size, segment, "size") ||
       grub_json_getstring (&out->encryption, segment, "encryption") ||
       grub_json_getint64 (&out->sector_size, segment, "sector_size"))
-    return grub_error (GRUB_ERR_BAD_ARGUMENT, "Missing segment parameters", type);
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, "Missing segment parameters");
 
   return GRUB_ERR_NONE;
 }
@@ -228,7 +228,7 @@ luks2_parse_digest (grub_luks2_digest_t *out, const grub_json_t *digest)
 
   if (grub_json_getsize (&size, &segments))
     return grub_error (GRUB_ERR_BAD_ARGUMENT,
-		       "Digest references no segments", type);
+		       "Digest references no segments");
 
   for (i = 0; i < size; i++)
     {
@@ -240,7 +240,7 @@ luks2_parse_digest (grub_luks2_digest_t *out, const grub_json_t *digest)
 
   if (grub_json_getsize (&size, &keyslots))
     return grub_error (GRUB_ERR_BAD_ARGUMENT,
-		       "Digest references no keyslots", type);
+		       "Digest references no keyslots");
 
   for (i = 0; i < size; i++)
     {
-- 
2.27.0


