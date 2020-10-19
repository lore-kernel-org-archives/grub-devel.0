Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kUeKd-0000Yn-Tn
	for mharc-grub-devel@gnu.org; Mon, 19 Oct 2020 19:12:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40652)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kUeKV-0000Uy-Dw
 for grub-devel@gnu.org; Mon, 19 Oct 2020 19:12:40 -0400
Received: from mail-ot1-x342.google.com ([2607:f8b0:4864:20::342]:44201)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kUeKP-0007Tv-AC
 for grub-devel@gnu.org; Mon, 19 Oct 2020 19:12:39 -0400
Received: by mail-ot1-x342.google.com with SMTP id e20so1453391otj.11
 for <grub-devel@gnu.org>; Mon, 19 Oct 2020 16:12:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=Cj+AmP+LFKIWzNN6bgn9WM/cImIWYs2jAZqOmVlRrVs=;
 b=rqMlNZJUajvPb9BTfCKJTUi84/8e4bPneMd37vQkRvgrZynD2ezLLIAF3nQt5dc/cH
 huNfd1ddi5FrYmM07r9e13sSRYyElQRzL8WJKpKtQBz+CaOkTlhEAsFziDttzjPdwHRA
 rQhcpWuKk9I06FTJ8VORrt050YeedNoTn135RrE9PFQLSXQ5jgL/YQ2ZnZk8RKLhkSYP
 siqBjCKa+iXidfm835uP4/5mcMLu45FluAlIqDHktI9MmIlaY4wcRR3v8wCMdglZK4bV
 IszLpQ1BsoKI9hqzyVBq/AbimR985mYZQcQUPvWiFvKLkvdmR+MAZyN/6KNhQ3UXR8XM
 iPEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=Cj+AmP+LFKIWzNN6bgn9WM/cImIWYs2jAZqOmVlRrVs=;
 b=VPy0fPcxY4gzQqAD+m2MyK733bjsldI/1Xk4+aVIgyA8i26PEdXRhehCO8FF7GjKMC
 +J/SdLoAE0Ata+Vyzsta6d1NySPRA4wbeS2VmWUkPOflNfQUAyM8XhtfUOsyEm6Y/vWV
 9RssBQ5IkjFzMM+DD454319lXatE/fO/TiU6T+v7hSh0OYzKKBj88ZzXH2N5qK9DczaQ
 PDil1gSL0ROS3KWX1zvvVBVGba/GS7/osoXE2ap8U2EFVQbXmg+1rTKR/vNSmvUz8typ
 SAw/Wn5KTbq52Jy4CwIoiCYKMSUlnaP9W7XMXLYI2mmIrPnNPhs5Mwz5asXLktfEa0p8
 qkgQ==
X-Gm-Message-State: AOAM531TX2PHAHBRs6klHCC9mKUaOA9CaHqUedZWELm9NF0y2bG0KspV
 4Lw7CUYgybGTJfzZ8DC5M9XPTIB6shz7tQ==
X-Google-Smtp-Source: ABdhPJx8JVPT/heKtp9HkMDt8fYK2Y9+QA3pCCdD0gp131gQZ3Jz8rmXVZhrWWL3Li7Pp8KxrEJUuQ==
X-Received: by 2002:a9d:223:: with SMTP id 32mr1608731otb.285.1603149151217;
 Mon, 19 Oct 2020 16:12:31 -0700 (PDT)
Received: from localhost.localdomain
 (47-218-232-180.bcstcmtk03.res.dyn.suddenlink.net. [47.218.232.180])
 by smtp.gmail.com with ESMTPSA id d27sm310848otc.6.2020.10.19.16.12.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 19 Oct 2020 16:12:30 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Patrick Steinhardt <ps@pks.im>, Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v3 01/10] luks2: Fix use of incorrect index and some
 grub_error() messages.
Date: Mon, 19 Oct 2020 18:09:49 -0500
Message-Id: <80dd653c989818e86f219cbfc83be9115c06ccd2.1603148099.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1603148098.git.development@efficientek.com>
References: <20201009100122.GH2088@tanuki>
 <cover.1603148098.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::342;
 envelope-from=development@efficientek.com; helo=mail-ot1-x342.google.com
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
X-List-Received-Date: Mon, 19 Oct 2020 23:12:41 -0000

When looping over the digests and segments, the loop variable is j, but the
variable i is used to index in the the digests and segments json array. The
variable i is the keyslot index. Similarly, there are several grub_error()
statements using the wrong index in constructing the error string.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/disk/luks2.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
index 31d7166fc..2241e0312 100644
--- a/grub-core/disk/luks2.c
+++ b/grub-core/disk/luks2.c
@@ -275,34 +275,34 @@ luks2_get_keyslot (grub_luks2_keyslot_t *k, grub_luks2_digest_t *d, grub_luks2_s
     return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not get digests");
   for (j = 0; j < size; j++)
     {
-      if (grub_json_getchild (&digest, &digests, i) ||
+      if (grub_json_getchild (&digest, &digests, j) ||
           grub_json_getchild (&digest, &digest, 0) ||
           luks2_parse_digest (d, &digest))
-	return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not parse digest %"PRIuGRUB_SIZE, i);
+	return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not parse digest %"PRIuGRUB_SIZE, j);
 
       if ((d->keyslots & (1 << idx)))
 	break;
     }
   if (j == size)
-      return grub_error (GRUB_ERR_FILE_NOT_FOUND, "No digest for keyslot %"PRIuGRUB_SIZE);
+      return grub_error (GRUB_ERR_FILE_NOT_FOUND, "No digest for keyslot %"PRIuGRUB_SIZE, i);
 
   /* Get segment that matches the digest. */
   if (grub_json_getvalue (&segments, root, "segments") ||
       grub_json_getsize (&size, &segments))
     return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not get segments");
-  for (j = 0; j < size; j++)
+  for (i = j, j = 0; j < size; j++)
     {
-      if (grub_json_getchild (&segment, &segments, i) ||
+      if (grub_json_getchild (&segment, &segments, j) ||
 	  grub_json_getuint64 (&idx, &segment, NULL) ||
 	  grub_json_getchild (&segment, &segment, 0) ||
           luks2_parse_segment (s, &segment))
-	return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not parse segment %"PRIuGRUB_SIZE, i);
+	return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not parse segment %"PRIuGRUB_SIZE, j);
 
       if ((d->segments & (1 << idx)))
 	break;
     }
   if (j == size)
-    return grub_error (GRUB_ERR_FILE_NOT_FOUND, "No segment for digest %"PRIuGRUB_SIZE);
+    return grub_error (GRUB_ERR_FILE_NOT_FOUND, "No segment for digest %"PRIuGRUB_SIZE, i);
 
   return GRUB_ERR_NONE;
 }
-- 
2.27.0


