Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k1TkG-0006jh-1f
	for mharc-grub-devel@gnu.org; Fri, 31 Jul 2020 08:02:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45202)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k1TkE-0006g7-CZ
 for grub-devel@gnu.org; Fri, 31 Jul 2020 08:02:38 -0400
Received: from mail-pj1-x1044.google.com ([2607:f8b0:4864:20::1044]:38037)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k1TkC-0005VC-HT
 for grub-devel@gnu.org; Fri, 31 Jul 2020 08:02:38 -0400
Received: by mail-pj1-x1044.google.com with SMTP id e22so7614000pjt.3
 for <grub-devel@gnu.org>; Fri, 31 Jul 2020 05:02:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=Bd/FZvUZzamXKKmY43KK2zQBhAlmj8MUe+BiysGX8NU=;
 b=1PX/Se7yMjFoU5WoiW8h5t0SE8xDdpKu0UL3Y7gGzc9RbG6ztFT5bYwmbKo8COpMYl
 Rzc8sElZZIT2+Ilsm9ad+7Dr+7KueiG673z+D602t0nm0BkZTgL5Hvgn+BJ+2K/C81A6
 d8ERn0DVOEiKeJvMGyKAeAGYCn6DX4s1Iq3+apYMoo+WjIL57SdVgabbMfvfYZ12YEuG
 INx1D9kotVtOm+PulbNKmFuiSu7AduvREhz8Yf2V6Cv6DyZhEMftEopz0U1tIyHMfkj2
 apvA8eLUkvk95wOC2qyfYaBGpsIi5sbC3tG8N4Sf0cTnIj/rB1fROVFZnxXvBYVyKbju
 xSaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=Bd/FZvUZzamXKKmY43KK2zQBhAlmj8MUe+BiysGX8NU=;
 b=MihedxMYfjQiQAqxhsfeiXLCDem2gs/2RdZx+0u7+lhyQHSKU/XY1vpOnsSzHbaehP
 SBGED6EP4eFyNj/lp6qFwd76OwaImVsYQioeolMoq1s6u+xi5PYrazfx9PUZe6T67V50
 V6G21mwvLtLfFh8Fu8PlmxI48e/zOZtiCNkPJqHRrMuW3636YY3PbowZVHsZ42Bxu0Vq
 P20L0I0fTdpzDC3qMpSJGDDDfXSWC3oi23yigrWPLoFwXGvjqgLWPcQJ1tEOG9gf2dih
 k8UyD8udMgxpvzkjUZh2wJinq+CIYpqSjk/nEklGncKEOExDGtQh2M8m+cyFyJZlgca6
 I8AA==
X-Gm-Message-State: AOAM530lUe/F61OpwMow2t64ogocOT8iUwcEL3XeZ95XWUYZChuWBpA5
 xj2jNKQH6a3klv3GWi2JYU0kirEchfM=
X-Google-Smtp-Source: ABdhPJxemKefxycQzvhXH5huOGiXLK7xXeoreLhedGyC1lfQ7hSJgZOnfRi7BFFE765feAJ+gi6Xpg==
X-Received: by 2002:a63:1a0c:: with SMTP id a12mr3382870pga.24.1596196954821; 
 Fri, 31 Jul 2020 05:02:34 -0700 (PDT)
Received: from localhost.localdomain ([189.216.105.24])
 by smtp.gmail.com with ESMTPSA id o4sm9781590pfd.25.2020.07.31.05.02.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 31 Jul 2020 05:02:34 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>, Patrick Steinhardt <ps@pks.im>
Subject: [CRYPTO-LUKS v1 05/19] luks2: Add support for LUKS2 in
 (proc)/luks_script
Date: Fri, 31 Jul 2020 07:01:46 -0500
Message-Id: <9eea35677ce3a95171a91b85ae0eec23951651fd.1596196383.git.development@efficientek.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1596196383.git.development@efficientek.com>
References: <cover.1596196383.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1044;
 envelope-from=development@efficientek.com; helo=mail-pj1-x1044.google.com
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
X-List-Received-Date: Fri, 31 Jul 2020 12:02:38 -0000

The sector size in bytes is added to each line and it is allowed to be 4
decimal digits long, which covers the most common cases of 512 and 4096 byte
sectors. The size allocation is updated to reflect this additional field,
allow up to 4 characters and 1 space added.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/disk/cryptodisk.c | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
index c21be7d52..847337072 100644
--- a/grub-core/disk/cryptodisk.c
+++ b/grub-core/disk/cryptodisk.c
@@ -1210,12 +1210,15 @@ luks_script_get (grub_size_t *sz)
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
@@ -1228,16 +1231,17 @@ luks_script_get (grub_size_t *sz)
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
-	grub_snprintf (ptr, 21, "%" PRIuGRUB_UINT64_T " ", i->offset);
-	while (*ptr)
-	  ptr++;
+	ptr += grub_snprintf (ptr, 21, "%" PRIuGRUB_UINT64_T " ", i->offset);
+	ptr += grub_snprintf (ptr, 6, "%d ", 1 << i->log_sector_size);
 	for (iptr = i->cipher->cipher->name; *iptr; iptr++)
 	  *ptr++ = grub_tolower (*iptr);
 	switch (i->mode)
-- 
2.25.1


