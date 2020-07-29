Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k0tzg-00038O-Hp
	for mharc-grub-devel@gnu.org; Wed, 29 Jul 2020 17:52:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50840)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k0tzd-0002zV-AW
 for grub-devel@gnu.org; Wed, 29 Jul 2020 17:52:09 -0400
Received: from mail-qk1-x742.google.com ([2607:f8b0:4864:20::742]:37104)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k0tzW-0006LT-US
 for grub-devel@gnu.org; Wed, 29 Jul 2020 17:52:08 -0400
Received: by mail-qk1-x742.google.com with SMTP id b14so22088930qkn.4
 for <grub-devel@gnu.org>; Wed, 29 Jul 2020 14:52:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=UPnwBd1lY2Zk1q6BVG8TuESYocgAAiRSbMH0MptO5bM=;
 b=iy0siV2hmu0OjzLO71VH2hCKFQL6pBJhAb8KsMI516Lbo2xqI1a32/3ME7MmKYf3bZ
 QCZwzdtCC4JkbV+kbkrjwyPQq3ZySVYjsRLD7OyhK5z0YL9et+lvfmEc5jC+/VigiFk6
 DUqK6KdvjVZkjgRbB5pXaUYEbirHo6Kl292gJVLWXMKjY7eavc5RHUVE74MO/1xtu/97
 wbUhbXiRk3wTLpxZ+5UJ00ikcY+OI/zmEC7qbeDD96/sE80/KwrPupFKINM1dd/XHfct
 ZZQHT83hxPU61r7RNVGkS16016rmugPdnn0EFKEeQMor9J/1TZq9xxwvOPKfKshAzJog
 0DvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=UPnwBd1lY2Zk1q6BVG8TuESYocgAAiRSbMH0MptO5bM=;
 b=fr56QSJFevPdpaBtZuZZ99SWdJTfElLnfZ8b4LRSYNyvHKrwRsvQGy16H8yX/63gfk
 NvLgv9qYECXjRdRk0zzD75UI6uCKR93Xv3A6wHoOE/rjZOMMGY1R9KRaQ8l0DMaMlkwQ
 FyVw4VSkkbH1CCzQmhBAOw9UvFKtGshSEERPC8aXOVapDSEiDje1nXLjEX9Ipsf2xMFt
 MY9xtS4n0vr3mrfy6KDgMgkMh+2mU6Vy7kbgy/XwjNbzVfegQDPNjyfkfQRM7DqAH8Zc
 Oc3RjLIfkZspYmui4V/RoCgCpBawhYEwuJY/JxKeWlizYpRwXl61ugoiY+Fyj/DnNfZn
 lsmA==
X-Gm-Message-State: AOAM530XfhOmXqPqimsOswqIJGngy2X3lyUkVSxLW40KJiH9TA55PhaX
 BdrTIHZqa78kXC/kjJF/n97BC9tZ7mTRyw==
X-Google-Smtp-Source: ABdhPJxr7pjmNwNptrjx9L8zrGPvvuyHlB8lDPe2kGaSuTK+eqsVgGfdpuWepobPdO5prXy+VlB1bw==
X-Received: by 2002:ae9:de82:: with SMTP id
 s124mr35581064qkf.438.1596059521815; 
 Wed, 29 Jul 2020 14:52:01 -0700 (PDT)
Received: from localhost.localdomain ([189.216.105.24])
 by smtp.gmail.com with ESMTPSA id n127sm2804165qke.29.2020.07.29.14.52.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 29 Jul 2020 14:52:01 -0700 (PDT)
From: development@efficientek.com
To: grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>, Patrick Steinhardt <ps@pks.im>
Subject: [PATCH 13/17] loopback: Add procfs entry 'loopbacks' to output
 configured loopback devices.
Date: Wed, 29 Jul 2020 16:50:18 -0500
Message-Id: <12d4c92a45c38c23697c725fbf8f73932cf857de.1596056714.git.development@efficientek.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1596056714.git.development@efficientek.com>
References: <cover.1596056714.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::742;
 envelope-from=development@efficientek.com; helo=mail-qk1-x742.google.com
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
X-List-Received-Date: Wed, 29 Jul 2020 21:52:09 -0000

From: Glenn Washburn <development@efficientek.com>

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


