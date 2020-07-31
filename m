Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k1TkV-0007N5-MG
	for mharc-grub-devel@gnu.org; Fri, 31 Jul 2020 08:02:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45394)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k1TkU-0007Ia-07
 for grub-devel@gnu.org; Fri, 31 Jul 2020 08:02:54 -0400
Received: from mail-pj1-x1044.google.com ([2607:f8b0:4864:20::1044]:40623)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k1TkS-0005Xd-6N
 for grub-devel@gnu.org; Fri, 31 Jul 2020 08:02:53 -0400
Received: by mail-pj1-x1044.google.com with SMTP id t15so7608231pjq.5
 for <grub-devel@gnu.org>; Fri, 31 Jul 2020 05:02:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=nYlA8oPapqiw6bS4PNviYRavfviI+CkzDJHVIdMgOHU=;
 b=Jj0Ji8UzWI0UyWt7iMz/XpdQAIIh9qjENdJVsaLqALm826aIqwXuVx9axuxaiS0Zhx
 /+VLVlnv6FRtsriZKoGrYCrMechwr67hirRSUJ7B/emPnsIQ+jZeadmD+097d68MpSrC
 38GoVoGCYOY9D4Ogs5zD4F53c1ytEjliMCuKym4X/2F7p865MhSMhISmSYGYCzUAkz0G
 OKLpqvi8xysz3SlvqiW2quEiYzYvJVpGYqfgjoA8P4Am7YMjVvGwDRo0BVUaifF4+Zg9
 rfMaQbasT5Wqqhj1cQv7P3rEy5SQlayDB0iGQE4/1f734J4mTixY9yYIVrg7tHjNCryq
 483g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=nYlA8oPapqiw6bS4PNviYRavfviI+CkzDJHVIdMgOHU=;
 b=fQLTPm8wXv8v72dSprOiE1fYzQeR1YUVL9yODdHqf9WafzTjcKayerXCmToysVqnfg
 dJFUQ2ZBkYm684p3RrNiZlIVSO6FI5xwN2eRDWJVs05RXgi+HV9rgC1hw4+Dv9xU63EX
 TjskFbXpJBVuTcZWirMZuMwjPBlvZ7Xs15BbPKFLUL16unyZwe7FP0v1ZpU0TSjutsj+
 bTn4mFEHdRrLCrSC5V7CkfTvLQ3R/WJ7ITsBEj5vpKTUFNOcL2F85OCYDRvShAaUQUWg
 OXvo82UDKUeq0nSNK3OyHkVgPfMFziXXWKnxF9yYn+BU25Xj+VsX6v2khcPpxj0RqsJE
 0Syg==
X-Gm-Message-State: AOAM533XyOo3HwWfxkscOanVeK831ATH3HesVfPWo4Ap57Fj5hEwL7nf
 ZFpl2UtwBq5d4kWNz4e2KjIlSX2sNhI=
X-Google-Smtp-Source: ABdhPJwJ0v2m1rtSagQpTvvqLPULd7uDPvBQ/QT9GgotmpV9GIpW97Oe9Wx4bz9VnmyiRufdx5dUkw==
X-Received: by 2002:a17:90a:f290:: with SMTP id
 fs16mr3685004pjb.35.1596196970777; 
 Fri, 31 Jul 2020 05:02:50 -0700 (PDT)
Received: from localhost.localdomain ([189.216.105.24])
 by smtp.gmail.com with ESMTPSA id o4sm9781590pfd.25.2020.07.31.05.02.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 31 Jul 2020 05:02:50 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>, Patrick Steinhardt <ps@pks.im>
Subject: [CRYPTO-LUKS v1 14/19] loopback: Add procfs entry 'loopbacks' to
 output configured loopback devices.
Date: Fri, 31 Jul 2020 07:01:55 -0500
Message-Id: <b1323467fb012f8fc7d29e49d13d8530161cd81d.1596196383.git.development@efficientek.com>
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
X-List-Received-Date: Fri, 31 Jul 2020 12:02:54 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/disk/loopback.c | 56 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)

diff --git a/grub-core/disk/loopback.c b/grub-core/disk/loopback.c
index cdf9123fa..6a2be257b 100644
--- a/grub-core/disk/loopback.c
+++ b/grub-core/disk/loopback.c
@@ -21,6 +21,7 @@
 #include <grub/misc.h>
 #include <grub/file.h>
 #include <grub/disk.h>
+#include <grub/procfs.h>
 #include <grub/mm.h>
 #include <grub/extcmd.h>
 #include <grub/i18n.h>
@@ -229,6 +230,60 @@ static struct grub_disk_dev grub_loopback_dev =
     .next = 0
   };
 
+
+/* Open a file named NAME and initialize FILE.  */
+#define STR(s) #s
+#define MAX_ID_PRINT 10000
+static char *
+loopbacks_get (grub_size_t *sz)
+{
+  struct grub_loopback *i;
+  grub_size_t size = 0;
+  char *ptr, *ret;
+  const char header[] = N_("<id> <devname> <filename>\n");
+  static char errmsg[] = N_("Can not list more than " STR(MAX_ID_PRINT)
+			    " loopback devices.\n");
+
+  for (i = loopback_list; i != NULL; i = i->next)
+    if (i->id < MAX_ID_PRINT)
+      {
+	/* id + spaces + '\n' */
+	size += sizeof (STR(MAX_ID_PRINT)) + 2 + 1;
+	size += grub_strlen (i->devname);
+	size += grub_strlen (i->file->name);
+      }
+    else
+      {
+	*sz = sizeof (errmsg);
+	return errmsg;
+      }
+
+  ret = grub_malloc (sizeof (header) + size + 1);
+  if (!ret)
+    return 0;
+
+  ptr = grub_stpcpy (ret, header);
+
+  for (i = loopback_list; i != NULL; i = i->next)
+    {
+      ptr += grub_snprintf (ptr, 21, "%lu ", i->id);
+      ptr = grub_stpcpy (ptr, i->devname);
+      *ptr++ = ' ';
+      ptr = grub_stpcpy (ptr, i->file->name);
+      *ptr++ = '\n';
+    }
+  *ptr = '\0';
+  *sz = ptr - ret;
+  return ret;
+}
+
+struct grub_procfs_entry loopbacks =
+{
+  .name = "loopbacks",
+  .get_contents = loopbacks_get
+};
+
+
 static grub_extcmd_t cmd;
 
 GRUB_MOD_INIT(loopback)
@@ -239,6 +294,7 @@ GRUB_MOD_INIT(loopback)
 				 or transformed into drive.  */
 			      N_("Make a virtual drive from a file."), options);
   grub_disk_dev_register (&grub_loopback_dev);
+  grub_procfs_register ("loopbacks", &loopbacks);
 }
 
 GRUB_MOD_FINI(loopback)
-- 
2.25.1


