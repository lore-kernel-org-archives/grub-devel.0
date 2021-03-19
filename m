Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lNONn-0000sf-1E
	for mharc-grub-devel@gnu.org; Fri, 19 Mar 2021 19:18:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52732)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lNONl-0000qB-6y
 for grub-devel@gnu.org; Fri, 19 Mar 2021 19:18:17 -0400
Received: from mail-pg1-x530.google.com ([2607:f8b0:4864:20::530]:36613)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lNONj-0003af-7E
 for grub-devel@gnu.org; Fri, 19 Mar 2021 19:18:16 -0400
Received: by mail-pg1-x530.google.com with SMTP id h25so4693792pgm.3
 for <grub-devel@gnu.org>; Fri, 19 Mar 2021 16:18:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=UxCjoFU+KOPmsEBx2YvuArBYUleNLKq36+6Q/D0Luy0=;
 b=uJZj/X0sHl38Osm7mXDK732XaX4vjoKY4bUr2iZ/ptC5VKEC2vOkJtqSw18UNnJZLR
 py0zwDuy+P7AW51YE8jCGqOWt+QQdb4waoUQxCnjaRVuzam+Wrk3Ks5YynSWV/3r8WTp
 JSf8YFhkKpXOLWi2hmOzn/UBJ8Rh/KfWRrNRVwhe/Oi5qHgmVCgPi7V7GHfwtSOUEmFx
 8Rm85JqAmvBD5BT+pUBzQ1TX6I9jWJ1KKBwkfSRIMABLszjMpE7VU1CP+W0cmbHmMHrv
 F80jcGDyMtSGjqV8Y1W5USxYTC2JHfCxV6LPt7a0LvK8r4AwCTuFmCs9Kq5WvfjmFNEQ
 8PGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=UxCjoFU+KOPmsEBx2YvuArBYUleNLKq36+6Q/D0Luy0=;
 b=BRMeqk2KejLy5f9nCWuAxrOWOdQ/+C74ZKKqo2ErLyc9FMXpX5NoWOsB0RPeBCKFm9
 RFR/v35pK3gh3sfTGJgzBosDtiOdaQazxd3P2DsOEVahq91TUpZf1EfJ1VujtnZBbnaA
 syO3SlXnJLx7/Kr8HpEFT6sBa+8acShg8MDpJcMbFmcLlazojGW5AKwLDAs59+4aKGMK
 7oDAxg4TFF0KTe+2JblKVIwewe04/u5N+57v7XDPw9OXhqUdjesjcnnuK6D7NCPOsc5x
 5ZtygPsCvZZtJGw8u7CteU49m+UCmEpi2yNcG1WXCIQ0g6hvRfJ/Pw0SOhKmuXDol/rO
 AkUQ==
X-Gm-Message-State: AOAM532sMjMNVnqr57oIyzpoMxOe75+h0iYDqL24OvZ58htIPC9S/XYd
 zZ/+AopOHA6rJU9VqKTWgA1uVcGVjE5WSw==
X-Google-Smtp-Source: ABdhPJxXyDbWEF4/Psh6mP9fmvrUuO2vwGKRGu9U5BnAnsms71MzkOgQzGLVBERZaD8Lwgepcx9tGg==
X-Received: by 2002:a62:bd05:0:b029:1ab:6d2:5edf with SMTP id
 a5-20020a62bd050000b02901ab06d25edfmr11137748pff.32.1616195893184; 
 Fri, 19 Mar 2021 16:18:13 -0700 (PDT)
Received: from localhost.localdomain
 ([2605:a601:ab16:db00:2328:d973:f35b:5c6b])
 by smtp.gmail.com with ESMTPSA id f27sm6477690pgm.81.2021.03.19.16.18.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 19 Mar 2021 16:18:12 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PROCFS 1/5] loopback: Add procfs entry 'loopbacks' to output
 configured loopback devices
Date: Fri, 19 Mar 2021 18:17:42 -0500
Message-Id: <24a88d57e446af83657221b941a2bfa647305e47.1616194850.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1616194850.git.development@efficientek.com>
References: <cover.1616194850.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::530;
 envelope-from=development@efficientek.com; helo=mail-pg1-x530.google.com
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
X-List-Received-Date: Fri, 19 Mar 2021 23:18:17 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/disk/loopback.c | 57 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)

diff --git a/grub-core/disk/loopback.c b/grub-core/disk/loopback.c
index 41bebd14f..5957f58df 100644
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
@@ -221,6 +222,60 @@ static struct grub_disk_dev grub_loopback_dev =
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
+  static const char header[] = N_("<id> <devname> <filename>\n");
+  static const char errmsg[] = N_("Can not list more than " STR(MAX_ID_PRINT)
+				  " loopback devices.\n");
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
+	return grub_strdup (errmsg);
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
@@ -231,10 +286,12 @@ GRUB_MOD_INIT(loopback)
 				 or transformed into drive.  */
 			      N_("Make a virtual drive from a file."), options);
   grub_disk_dev_register (&grub_loopback_dev);
+  grub_procfs_register ("loopbacks", &loopbacks);
 }
 
 GRUB_MOD_FINI(loopback)
 {
   grub_unregister_extcmd (cmd);
   grub_disk_dev_unregister (&grub_loopback_dev);
+  grub_procfs_unregister (&loopbacks);
 }
-- 
2.27.0


