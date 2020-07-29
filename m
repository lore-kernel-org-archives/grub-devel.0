Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k0tzU-0002oP-4c
	for mharc-grub-devel@gnu.org; Wed, 29 Jul 2020 17:52:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50696)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k0tzO-0002iK-1k
 for grub-devel@gnu.org; Wed, 29 Jul 2020 17:51:54 -0400
Received: from mail-qk1-x734.google.com ([2607:f8b0:4864:20::734]:41738)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k0tzL-0006K5-MM
 for grub-devel@gnu.org; Wed, 29 Jul 2020 17:51:53 -0400
Received: by mail-qk1-x734.google.com with SMTP id l64so16997535qkb.8
 for <grub-devel@gnu.org>; Wed, 29 Jul 2020 14:51:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=UMIB/npAi/Y/wvBzb8orbeJofS7CE0/pLRIodM0EgqA=;
 b=nO0Yn3xPkbgL5o3Y8gB6mI2nRGRKiJyanwPWZnoDbqaNdBL5tvXU/GUzFJVSL/JhmX
 aOwi8nE+pklmzLciW89SpK19e3fv7XRlHjRWfaTifINTyDoGEoKTMTd59+Hu7PySA+JK
 4/hXeKDVDQ5hyaEvzA/O0wrvm7L/6ag3Zf0zMIrZpppMijIAthMQMpArPQUemeC91w5/
 2a0WLVSuvcFf5Mq8TQZN78iMiO0ms6Rkif8eyXDVdxYJ5hM4o9PB81E0YXVQCGKjmkNh
 9kR8lx1K9Kydi6j54zL0HHjhAi8Fr9YyN4mILbLcFuaemZE5noLnbQDnKx67NKnk7OoV
 99zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=UMIB/npAi/Y/wvBzb8orbeJofS7CE0/pLRIodM0EgqA=;
 b=oSdEHMkeCTRXfcfxIkghTUgaaRBWJtl6rP/fLyQ0Qp213VfbgZTATgRYY+C54amh0c
 9MdsspZSD3im8KbYdLFs3KhfQ9f556P5TLS0D43ZWJwRzBraKzehhCNU/hSC1mXXJuOx
 z6DSNeHftQKwqzwC+xjyuhKXbz2KNoDDmuJPiPYBxoiNEcBp3Ya/kqsxUziD7RnYod+D
 ksh5CGZNtFesx9SNRjc4tdkc9rMY1R25/qlmp0QFsG8kBpS5/7WzqCi1LQDCSTvkbDiq
 T9tXXtTX6kv3q48Fn/UM9njrFRtfi1aMuzaQM7tozRDylZ3HMWbRXtj1vSfe4yLPepow
 iEbQ==
X-Gm-Message-State: AOAM530/b52AOi1wZGjGUb+3kJ1kgShk2WbqSNdv8Trm2bo6fJ+sT2Go
 L2/jwNKJzlOogFliMhkDKspDxI8zD0iQ/Q==
X-Google-Smtp-Source: ABdhPJwtjtHA57a5T77yGDYBhvgViTdrcld2XmMw/vl0rtnJIi+mdU+q1oLRfB+2hjqwFkBslB6Cyg==
X-Received: by 2002:a37:4048:: with SMTP id n69mr33438232qka.421.1596059510633; 
 Wed, 29 Jul 2020 14:51:50 -0700 (PDT)
Received: from localhost.localdomain ([189.216.105.24])
 by smtp.gmail.com with ESMTPSA id n127sm2804165qke.29.2020.07.29.14.51.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 29 Jul 2020 14:51:50 -0700 (PDT)
From: development@efficientek.com
To: grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>, Patrick Steinhardt <ps@pks.im>
Subject: [PATCH 05/17] luks: Add support for LUKS2 in (proc)/luks_script
Date: Wed, 29 Jul 2020 16:50:10 -0500
Message-Id: <9eab0e91e2287186914c0d187162673565af592d.1596056714.git.development@efficientek.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1596056714.git.development@efficientek.com>
References: <cover.1596056714.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::734;
 envelope-from=development@efficientek.com; helo=mail-qk1-x734.google.com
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
X-List-Received-Date: Wed, 29 Jul 2020 21:51:54 -0000

From: Glenn Washburn <development@efficientek.com>

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/disk/cryptodisk.c | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
index c21be7d52..f6b6302e1 100644
--- a/grub-core/disk/cryptodisk.c
+++ b/grub-core/disk/cryptodisk.c
@@ -1210,12 +1210,14 @@ luks_script_get (grub_size_t *sz)
   *sz = 0;
 
   for (i = cryptodisk_list; i != NULL; i = i->next)
-    if (grub_strcmp (i->modname, "luks") == 0)
+    if (grub_strncmp (i->modname, "luks", 4) == 0)
       {
-	size += sizeof ("luks_mount ");
+	size += grub_strlen (i->modname);
+	size += sizeof ("_mount");
 	size += grub_strlen (i->uuid);
 	size += grub_strlen (i->cipher->cipher->name);
-	size += 54;
+	/* mode + mode_iv + spaces + offset + sector size + ??? + '\n' + NULL */
+	size += 5 + 8 + 5 + 20 + 4 + 16 + 1 + 1;
 	if (i->essiv_hash)
 	  size += grub_strlen (i->essiv_hash->name);
 	size += i->keysize * 2;
@@ -1228,16 +1230,16 @@ luks_script_get (grub_size_t *sz)
   ptr = ret;
 
   for (i = cryptodisk_list; i != NULL; i = i->next)
-    if (grub_strcmp (i->modname, "luks") == 0)
+    if (grub_strncmp (i->modname, "luks", 4) == 0)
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


