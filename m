Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kbG8l-0000Ap-FB
	for mharc-grub-devel@gnu.org; Fri, 06 Nov 2020 23:47:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:45422)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kbG8j-00005w-TE
 for grub-devel@gnu.org; Fri, 06 Nov 2020 23:47:49 -0500
Received: from mail-ot1-x32d.google.com ([2607:f8b0:4864:20::32d]:39816)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kbG8i-0002sp-6w
 for grub-devel@gnu.org; Fri, 06 Nov 2020 23:47:49 -0500
Received: by mail-ot1-x32d.google.com with SMTP id z16so3329411otq.6
 for <grub-devel@gnu.org>; Fri, 06 Nov 2020 20:47:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=rPThNa7pyS1COPzon/4zO8iaUTOTu2sPfUDFaGEQ9Cw=;
 b=KhYiLYiVmgf6mXPeIw45JLJpAs6xvOIKIFg3iqx5zUB2Hpzjkla6gP38j3TE/eaBit
 0s7EE9JtNBH/acq0ZIEqcnzkqCFzxJD5bcffIhn6J7ScQyVqHBuOa13t1CzZnBDvumWi
 XSRz2fnC/0VCaH2815tsFGsurS7CWULmFVpJ+AnxADySrPMrQ1Ze7T+xWG6ubD8osu0r
 SkAzU9WwtM9DoZysyibSikR0B3h1bRMI7pwziHSLh58xMJYyZL2OoCk5leMbIaqlu5Xm
 QcOMytga7nkV9/jkWxyL0PRMJ3rCteN//bdT9lgW/ch5bByECMo0iObshDcBoYuzKZwA
 Jcew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=rPThNa7pyS1COPzon/4zO8iaUTOTu2sPfUDFaGEQ9Cw=;
 b=pkKrr3HfGZVRQLtoaSt4jysx59DQBgjssgkDh8sg7FI+Fw7qzDfB3UUW+HzFak6bqx
 TsXjrjorLWj0l9rxZY/QqySPyWBMGpv5GNDKzbyxXy8S49HTIVbiUcawlBkRg+qWgImL
 1A4CHL8WRzu2odL1phyLAThociXo7cO0EEhwIT+MVuStMtVHg96x4OUuscJ/FItUpb3I
 c+Kg4+e+JBjpKMIVj93XLSJ2vzUaWZZ0fZnOdJ/2W0f6LFTfmWYDtPda3eyM/zkOq6Xp
 nboYcEv8rl/ZhThF62b3sXjsq2LbHA5MSmV1E3piAHxq66F6SqIS7ytSeS0s02SJJb+a
 MniQ==
X-Gm-Message-State: AOAM530s83U3eby9p9+OLOpPsnNzN7EDwhQxqsYP5lSCubplXxOm5sMk
 zWJJVJfsJJIvLAeLayS7eTaOrb3O8mZ1f9Vj
X-Google-Smtp-Source: ABdhPJy/ADLkexeuu5GUJBhUit0O13/mc5KStAfRbswGqouZCnefh4MKJqNkC/QiDURWDZH+rrUXWA==
X-Received: by 2002:a9d:bec:: with SMTP id 99mr3480582oth.103.1604724466931;
 Fri, 06 Nov 2020 20:47:46 -0800 (PST)
Received: from localhost.localdomain ([136.49.44.103])
 by smtp.gmail.com with ESMTPSA id x25sm836888oie.17.2020.11.06.20.47.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 06 Nov 2020 20:47:46 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Patrick Steinhardt <ps@pks.im>, Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v4 09/15] luks2: Improve error messages in luks2_get_keyslot.
Date: Fri,  6 Nov 2020 22:44:29 -0600
Message-Id: <8ac7af9194177c3d5bd6d3c4c6d483bc9735ea24.1604723348.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1604723348.git.development@efficientek.com>
References: <cover.1603148098.git.development@efficientek.com>
 <cover.1604723348.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::32d;
 envelope-from=development@efficientek.com; helo=mail-ot1-x32d.google.com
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
X-List-Received-Date: Sat, 07 Nov 2020 04:47:50 -0000

Error messages now distinguish between indexes and keys.  The former
include "index" in the error string, and the later are surrounded in quotes.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/disk/luks2.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
index 1a4034f28..9b171bf9d 100644
--- a/grub-core/disk/luks2.c
+++ b/grub-core/disk/luks2.c
@@ -267,7 +267,7 @@ luks2_get_keyslot (grub_luks2_keyslot_t *k, grub_luks2_digest_t *d, grub_luks2_s
       grub_json_getuint64 (&keyslot_key, &keyslot, NULL) ||
       grub_json_getchild (&keyslot, &keyslot, 0) ||
       luks2_parse_keyslot (k, &keyslot))
-    return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not parse keyslot %"PRIuGRUB_SIZE, keyslot_idx);
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not parse keyslot index %"PRIuGRUB_SIZE, keyslot_idx);
 
   /* Get digest that matches the keyslot. */
   if (grub_json_getvalue (&digests, root, "digests") ||
@@ -279,13 +279,13 @@ luks2_get_keyslot (grub_luks2_keyslot_t *k, grub_luks2_digest_t *d, grub_luks2_s
 	  grub_json_getuint64 (&digest_key, &digest, NULL) ||
           grub_json_getchild (&digest, &digest, 0) ||
           luks2_parse_digest (d, &digest))
-	return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not parse digest %"PRIuGRUB_SIZE, i);
+	return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not parse digest index %"PRIuGRUB_SIZE, i);
 
       if ((d->keyslots & (1 << keyslot_key)))
 	break;
     }
   if (i == size)
-      return grub_error (GRUB_ERR_FILE_NOT_FOUND, "No digest for keyslot %"PRIuGRUB_SIZE, keyslot_idx);
+      return grub_error (GRUB_ERR_FILE_NOT_FOUND, "No digest for keyslot \"%"PRIuGRUB_UINT64_T"\"", keyslot_key);
 
   /* Get segment that matches the digest. */
   if (grub_json_getvalue (&segments, root, "segments") ||
@@ -297,13 +297,13 @@ luks2_get_keyslot (grub_luks2_keyslot_t *k, grub_luks2_digest_t *d, grub_luks2_s
 	  grub_json_getuint64 (&segment_key, &segment, NULL) ||
 	  grub_json_getchild (&segment, &segment, 0) ||
           luks2_parse_segment (s, &segment))
-	return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not parse segment %"PRIuGRUB_SIZE, i);
+	return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not parse segment index %"PRIuGRUB_SIZE, i);
 
       if ((d->segments & (1 << segment_key)))
 	break;
     }
   if (i == size)
-    return grub_error (GRUB_ERR_FILE_NOT_FOUND, "No segment for digest %"PRIuGRUB_SIZE);
+    return grub_error (GRUB_ERR_FILE_NOT_FOUND, "No segment for digest \"%"PRIuGRUB_UINT64_T"\"", digest_key);
 
   return GRUB_ERR_NONE;
 }
-- 
2.27.0


