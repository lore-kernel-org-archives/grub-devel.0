Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k0tzf-00036B-M2
	for mharc-grub-devel@gnu.org; Wed, 29 Jul 2020 17:52:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50844)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k0tzd-000304-Iz
 for grub-devel@gnu.org; Wed, 29 Jul 2020 17:52:09 -0400
Received: from mail-qt1-x842.google.com ([2607:f8b0:4864:20::842]:34279)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k0tzZ-0006Ld-Q6
 for grub-devel@gnu.org; Wed, 29 Jul 2020 17:52:09 -0400
Received: by mail-qt1-x842.google.com with SMTP id x12so10353940qtp.1
 for <grub-devel@gnu.org>; Wed, 29 Jul 2020 14:52:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=kJw5zU4GJFFZL8ndro+VBiFI9JRJPYEVYUOK97X767o=;
 b=YyKBO7aSYkyLvkSTuSrvu/3DnbzqAZfPcqePWG0ieeYZm9CvsKtzWvFyJjJEtDngAO
 NAGWWqgUBB+A10KwWCHPx/2xh0sJtdNI6Ed0hoDmMQhbN+6fzQZw3y6wXEpXjVembE8Z
 pe7iSyA262YIgGvDVDglSBx4UlmSaCh6+7pB4bsKw9mrOaHzFCRCL2msywDz8W1NPwB0
 ZBXlxeGbog9gwPM9zFF0UyyqswBTxHBPfSRwV8oSs0oEaRJBOXCbyeyUn+TavZnyoEGd
 F7KcK4Qi9uhIFeWM4d6TevZlbEwvrY7dgAJ9GLMBLHbmaEv4SqQO+tYGLpTGCj2X0TIV
 +CIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=kJw5zU4GJFFZL8ndro+VBiFI9JRJPYEVYUOK97X767o=;
 b=MME7vSU2OExHKYsppOHSxt7ir5Zay4unFyN1JbEeTEwzVgoYjP23zqBnU/JmLqnCMh
 5eb0m0qsAWTcqE3AlVpIPVp7UplqdBrXr60dK1DinYOQG+uZ1byfnJzl3CNcP5SMWymW
 UWwfEqO+TGC+Kd1ypvLEpyvfvy/S7trCd/RwJUrX8tw+7rke8enrX3/zwbNIorW5sGH1
 ACtXjRIKQnhRghM5peCZv3wT+YF/NaF4XsSXYiSYotrSmdZfvzXNEomvwiAi+Whhz4CK
 K8Tj+6hdNLxFQVS1Ar/OP/wTSMSLoqwQn8Kwe1o2Usv8XL8XHcyIKrOvHAwAJXg6YVb5
 ry5w==
X-Gm-Message-State: AOAM531u3/D6mOVATsuoaKgPzVClvXSGb4NUzzztjzyw9kfjuPSIeYg+
 eVe7bFbvAmznmdRgR/ES3t4v6fbimfEp4w==
X-Google-Smtp-Source: ABdhPJyIqX5bKiQJHu69VDWfoEUY6m140k0zAjDV5GOMkJ/RaAebrcdv20PJQoNNw7Xmv+DXYI5lQQ==
X-Received: by 2002:ac8:37ac:: with SMTP id d41mr26238qtc.294.1596059523587;
 Wed, 29 Jul 2020 14:52:03 -0700 (PDT)
Received: from localhost.localdomain ([189.216.105.24])
 by smtp.gmail.com with ESMTPSA id n127sm2804165qke.29.2020.07.29.14.52.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 29 Jul 2020 14:52:03 -0700 (PDT)
From: development@efficientek.com
To: grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>, Patrick Steinhardt <ps@pks.im>
Subject: [PATCH 14/17] cryptodisk: Add header line to procfs entry and crypto
 and source device names.
Date: Wed, 29 Jul 2020 16:50:19 -0500
Message-Id: <d1bb0f3d63e9c1a2b45eb48ad761e2835c7f94f2.1596056714.git.development@efficientek.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1596056714.git.development@efficientek.com>
References: <cover.1596056714.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::842;
 envelope-from=development@efficientek.com; helo=mail-qt1-x842.google.com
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
X-List-Received-Date: Wed, 29 Jul 2020 21:52:10 -0000

From: Glenn Washburn <development@efficientek.com>

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/disk/cryptodisk.c | 26 +++++++++++++++++++++-----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
index fc53ab491..acf87b6c8 100644
--- a/grub-core/disk/cryptodisk.c
+++ b/grub-core/disk/cryptodisk.c
@@ -1206,34 +1206,47 @@ hex (grub_uint8_t val)
 }
 
 /* Open a file named NAME and initialize FILE.  */
+#define STR(s) #s
+#define MAX_ID_PRINT 10000
 static char *
 luks_script_get (grub_size_t *sz)
 {
   grub_cryptodisk_t i;
   grub_size_t size = 0;
   char *ptr, *ret;
+  const char header[] = N_("<type> <devname> <source disk> <uuid> <sector "
+			   "offset> <sector size> <cipher> <key> <options>\n");
+  static char errmsg[] = N_("Can not list more than " STR(MAX_ID_PRINT)
+			    " crypto devices.\n");
 
   *sz = 0;
 
   for (i = cryptodisk_list; i != NULL; i = i->next)
-    if (grub_strncmp (i->modname, "luks", 4) == 0)
+    if (i->id >= MAX_ID_PRINT)
+      {
+	*sz = sizeof (errmsg);
+	return errmsg;
+      }
+    else if (grub_strncmp (i->modname, "luks", 4) == 0)
       {
 	size += grub_strlen (i->modname);
 	size += sizeof ("_mount");
+	size += sizeof ("crypto");
+	size += grub_strlen (i->source);
 	size += grub_strlen (i->uuid);
 	size += grub_strlen (i->cipher->cipher->name);
-	/* mode + mode_iv + spaces + offset + sector size + ??? + '\n' + NULL */
-	size += 5 + 8 + 5 + 20 + 4 + 16 + 1 + 1;
+	/* spaces + maxidlen + mode_iv + mode + offset + sector size + ??? + '\n' */
+	size += 4 + sizeof (STR(MAX_ID_PRINT)) + 8 + 5 + 20 + 4 + 16 + 1;
 	if (i->essiv_hash)
 	  size += grub_strlen (i->essiv_hash->name);
 	size += i->keysize * 2;
       }
 
-  ret = grub_malloc (size + 1);
+  ret = grub_malloc (sizeof (header) + size + 1);
   if (!ret)
     return 0;
 
-  ptr = ret;
+  ptr = grub_stpcpy (ret, header);
 
   for (i = cryptodisk_list; i != NULL; i = i->next)
     if (grub_strncmp (i->modname, "luks", 4) == 0)
@@ -1242,6 +1255,9 @@ luks_script_get (grub_size_t *sz)
 	const char *iptr;
 	ptr = grub_stpcpy (ptr, i->modname);
 	ptr = grub_stpcpy (ptr, "_mount ");
+	ptr += grub_snprintf (ptr, 8 + sizeof (STR(MAX_ID_PRINT)), "crypto%lu ", i->id);
+	ptr = grub_stpcpy (ptr, i->source);
+	*ptr++ = ' ';
 	ptr = grub_stpcpy (ptr, i->uuid);
 	*ptr++ = ' ';
 	ptr += grub_snprintf (ptr, 21, "%" PRIuGRUB_UINT64_T " ", i->offset);
-- 
2.25.1


