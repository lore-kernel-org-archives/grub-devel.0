Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lNONp-0000xB-8I
	for mharc-grub-devel@gnu.org; Fri, 19 Mar 2021 19:18:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52746)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lNONn-0000u5-Lf
 for grub-devel@gnu.org; Fri, 19 Mar 2021 19:18:19 -0400
Received: from mail-pg1-x52a.google.com ([2607:f8b0:4864:20::52a]:42764)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lNONm-0003br-0e
 for grub-devel@gnu.org; Fri, 19 Mar 2021 19:18:19 -0400
Received: by mail-pg1-x52a.google.com with SMTP id f8so1265225pgi.9
 for <grub-devel@gnu.org>; Fri, 19 Mar 2021 16:18:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=LycOobxSmSNWfzNCIPgcuED7z/cXXV7aV5qCGF1fBH8=;
 b=D8byBp9o5+u+TOk86PPFmkXQzz0uEH3wd/45VNa0t9e7wFFUmpQZHhODiHfInJBOb/
 7zTSOS3TJYZ/emEAdQra4g/nfz0RC+ThrQ6IqfSnium0scxmIWr6Fcg5jDovLCvVg5ax
 rV08x9puWWqvWikLpijB8Aj+bjQSgBTGy7Vmu3CCZPBrjliL7CzipbHYCTkhG0P2Evux
 1hI04uX8lSfm2VplR531H7PJ6p8x4qMfOXJpBCgrbNtj7Zuox2czy/nXGu116dlj6uWd
 C5BUq5rPlNTIhoL7+xiTB+XLLrGppmmyHp9ZIF3mEeDblAVTc7Y8eYR22yNh9jcPkE/l
 pENw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=LycOobxSmSNWfzNCIPgcuED7z/cXXV7aV5qCGF1fBH8=;
 b=oU4S9JJ+3gfpS1B3j2w9RfO8K4NWsDyH85YgE7p38sXGf8KN52U1T9leOd5VWCKQRg
 gcd4vtaQXIqTmAwWueiiDFyiv0QPLLSKFmWZyQZvh/WeaZS46VStduWaYb+2KqqNLozn
 PjAv5l8qpuIxYiixglBBzW2h8LVOU4fwHO8EbZ1DDsj2mb46izVeNvWyDnFKoh57N0G6
 lC6OJ47xWp+XFhOw8tCXPDoM4iFlnoYG3+xC07pmWDIDBGYt7ao61/0LHhSdrgZkb5w3
 O3Jz355JxvZMLdXNxr+KEAir0Z1vaDI8km2KWw9xgk/ZVAm0epfGGW9vRjdJgZGiSOUa
 eaFA==
X-Gm-Message-State: AOAM530i/CYC33qlKymX3ntinhIo21Ndxi03wIPp9yiPfwwEeVvJFVAB
 +9FMCAxe6BebUokNp3nOwcR/rr2ABkktgw==
X-Google-Smtp-Source: ABdhPJzxT0uRS4acSOkjZV2aMpvKgWq/DOx3aDKnx0vgOQAIxrBwE2V0vHsMLzvPEm1ttnpZ7SxZnA==
X-Received: by 2002:a65:4085:: with SMTP id t5mr13775303pgp.208.1616195896446; 
 Fri, 19 Mar 2021 16:18:16 -0700 (PDT)
Received: from localhost.localdomain
 ([2605:a601:ab16:db00:2328:d973:f35b:5c6b])
 by smtp.gmail.com with ESMTPSA id f27sm6477690pgm.81.2021.03.19.16.18.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 19 Mar 2021 16:18:16 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PROCFS 2/5] luks2: Add support for LUKS2 in (proc)/luks_script
Date: Fri, 19 Mar 2021 18:17:43 -0500
Message-Id: <7705ab60f5a56cfb17cf9b38c28241c2fe260d8a.1616194850.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1616194850.git.development@efficientek.com>
References: <cover.1616194850.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52a;
 envelope-from=development@efficientek.com; helo=mail-pg1-x52a.google.com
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
X-List-Received-Date: Fri, 19 Mar 2021 23:18:20 -0000

In addition, the sector size in bytes is added to each line and it is
allowed to be 4 decimal digits long, which covers the most common cases of
512 and 4096 byte sectors. The size allocation is updated to reflect this
additional field, allow up to 4 characters and 1 space added.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/disk/cryptodisk.c | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
index 90f82b2d3..bb9e1a946 100644
--- a/grub-core/disk/cryptodisk.c
+++ b/grub-core/disk/cryptodisk.c
@@ -1221,12 +1221,15 @@ luks_script_get (grub_size_t *sz)
   *sz = 0;
 
   for (i = cryptodisk_list; i != NULL; i = i->next)
-    if (grub_strcmp (i->modname, "luks") == 0)
+    if (grub_strcmp (i->modname, "luks") == 0 ||
+	grub_strcmp (i->modname, "luks2") == 0)
       {
-	size += sizeof ("luks_mount ");
+	size += grub_strlen (i->modname);
+	size += sizeof ("_mount");
 	size += grub_strlen (i->uuid);
 	size += grub_strlen (i->cipher->cipher->name);
-	size += 54;
+	/* mode + mode_iv + spaces + offset + sector size + ??? + '\n' */
+	size += 5 + 8 + 5 + 20 + 4 + 16 + 1;
 	if (i->essiv_hash)
 	  size += grub_strlen (i->essiv_hash->name);
 	size += i->keysize * 2;
@@ -1239,16 +1242,18 @@ luks_script_get (grub_size_t *sz)
   ptr = ret;
 
   for (i = cryptodisk_list; i != NULL; i = i->next)
-    if (grub_strcmp (i->modname, "luks") == 0)
+    if (grub_strcmp (i->modname, "luks") == 0 ||
+	grub_strcmp (i->modname, "luks2") == 0)
       {
 	unsigned j;
 	const char *iptr;
-	ptr = grub_stpcpy (ptr, "luks_mount ");
+	ptr = grub_stpcpy (ptr, i->modname);
+	ptr = grub_stpcpy (ptr, "_mount ");
 	ptr = grub_stpcpy (ptr, i->uuid);
 	*ptr++ = ' ';
-	grub_snprintf (ptr, 21, "%" PRIuGRUB_UINT64_T " ", i->offset_sectors);
-	while (*ptr)
-	  ptr++;
+	ptr += grub_snprintf (ptr, 21, "%" PRIuGRUB_UINT64_T " ",
+			      i->offset_sectors);
+	ptr += grub_snprintf (ptr, 6, "%d ", 1 << i->log_sector_size);
 	for (iptr = i->cipher->cipher->name; *iptr; iptr++)
 	  *ptr++ = grub_tolower (*iptr);
 	switch (i->mode)
-- 
2.27.0


