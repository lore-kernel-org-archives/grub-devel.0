Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mJ7dt-0003EX-HS
	for mharc-grub-devel@gnu.org; Thu, 26 Aug 2021 01:09:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40444)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mJ7dq-00037l-Rj
 for grub-devel@gnu.org; Thu, 26 Aug 2021 01:09:30 -0400
Received: from mail-qt1-x831.google.com ([2607:f8b0:4864:20::831]:43560)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mJ7dn-0006nD-Ky
 for grub-devel@gnu.org; Thu, 26 Aug 2021 01:09:30 -0400
Received: by mail-qt1-x831.google.com with SMTP id l3so1493624qtk.10
 for <grub-devel@gnu.org>; Wed, 25 Aug 2021 22:09:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=DWMxYtR4FhBZt29tAr6V9Jfk7kkfeZ2drPWv26Eo3gk=;
 b=NHUOnz7kYsjfv5hZrPW6xlRz++7E5npZkcGoclyPtyGdd8qQF5qr0VLLKK2qSLGCVQ
 kzD5NBP3hcD64WaiOOCkgUr2nPOuXJPkLFQ6JdPi+Fplqvv7b9s1V8RtJ58EBRAdcf64
 RJfYNcGdtbsheNFS6FTeA7ioDlje11NJKrKmxnCH4H24Kg+XPTPKIDMMeQhiB1m0QPDk
 b2cRm7TO44asmurqgMALWKWSd7K52Vq5NjXMsK5Wc4HF3zqd120+BtvJeawzVH611wL9
 oKvoclTXZago2wyAEphiEAnnPttJWY5sIeuUvHCh09V7IwRJxXUnsG7CeIAQrtXNVv/S
 le0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=DWMxYtR4FhBZt29tAr6V9Jfk7kkfeZ2drPWv26Eo3gk=;
 b=NyA34zkEgXsNsn/R+oRAkdRhIoYbQwV8W3ouWcloBH/TEQ92DqZtJ5lmCdpPkpjin1
 c8lFLPOYwqVMltUY1EuFrLOsI7P6beIQddt3PxAd/swPmrJn3r3yprWfToBhvS0I/NsO
 Exb5XvrcCabPvl1XSTm+Uj87WMqoVYfNyQtccScFwmqJ1O4lPTrsoaO9Um3JYj0K4RYv
 ca1Ig5bvvKaXWkV7A04Jn72PcZPYbKac24CR6jIdXP3z3F4Qd49plub+fzOVAfV0v4eW
 CYoUdwTp5KIAnIbnmrqoCKa/48m3qNG/WRr2kMl7iHAtY1odEHSed0wVMHrYTEYEUL31
 ACiw==
X-Gm-Message-State: AOAM5329E5JKvj7AM1dwEtbSlmkEB0v+mly06mLxb4xVHNoXfjFfvZnS
 ViMjKPDvjS8Z3v6J5ZuduvxfhtDrjG2eZw==
X-Google-Smtp-Source: ABdhPJwg+Tx/tunBqtoKENwO0FDOQ8WvlkE68uFN84MSxA3W9J5CTD8tuUJPbxvjivFkV/9VNKFcPg==
X-Received: by 2002:ac8:ac7:: with SMTP id g7mr1629717qti.31.1629954566678;
 Wed, 25 Aug 2021 22:09:26 -0700 (PDT)
Received: from localhost.localdomain ([199.58.83.11])
 by smtp.gmail.com with ESMTPSA id z6sm1243676qtq.78.2021.08.25.22.09.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 25 Aug 2021 22:09:26 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>,
 Patrick Steinhardt <ps@pks.im>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 3/3] cryptodisk: Move global variables into
 grub_cryptomount_args struct
Date: Thu, 26 Aug 2021 00:08:52 -0500
Message-Id: <f06dfae49b9f1038dc8685a53374d95382f452fa.1629950544.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1629950544.git.development@efficientek.com>
References: <cover.1629950544.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::831;
 envelope-from=development@efficientek.com; helo=mail-qt1-x831.google.com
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
X-List-Received-Date: Thu, 26 Aug 2021 05:09:31 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/disk/cryptodisk.c | 26 +++++++++-----------------
 include/grub/cryptodisk.h   |  3 +++
 2 files changed, 12 insertions(+), 17 deletions(-)

diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
index b6cf1835d..00a671a59 100644
--- a/grub-core/disk/cryptodisk.c
+++ b/grub-core/disk/cryptodisk.c
@@ -984,9 +984,6 @@ grub_util_cryptodisk_get_uuid (grub_disk_t disk)
 
 #endif
 
-static int check_boot, have_it;
-static char *search_uuid;
-
 static void
 cryptodisk_close (grub_cryptodisk_t dev)
 {
@@ -1014,7 +1011,7 @@ grub_cryptodisk_scan_device_real (const char *name,
 
   FOR_CRYPTODISK_DEVS (cr)
   {
-    dev = cr->scan (source, search_uuid, check_boot);
+    dev = cr->scan (source, cargs->search_uuid, cargs->check_boot);
     if (grub_errno)
       return grub_errno;
     if (!dev)
@@ -1051,7 +1048,7 @@ grub_cryptodisk_scan_device_real (const char *name,
 
     grub_cryptodisk_insert (dev, name, source);
 
-    have_it = 1;
+    cargs->found_uuid = 1;
 
     goto cleanup;
   }
@@ -1093,7 +1090,7 @@ grub_cryptodisk_cheat_mount (const char *sourcedev, const char *cheat)
 
   FOR_CRYPTODISK_DEVS (cr)
   {
-    dev = cr->scan (source, search_uuid, check_boot);
+    dev = cr->scan (source, NULL, 0);
     if (grub_errno)
       return grub_errno;
     if (!dev)
@@ -1137,7 +1134,7 @@ grub_cryptodisk_scan_device (const char *name,
   
   if (err)
     grub_print_error ();
-  return have_it && search_uuid ? 1 : 0;
+  return (cargs->found_uuid && cargs->search_uuid) ? 1 : 0;
 }
 
 static grub_err_t
@@ -1155,7 +1152,6 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
       cargs.key_len = grub_strlen(state[3].arg);
     }
 
-  have_it = 0;
   if (state[0].set) /* uuid */
     {
       grub_cryptodisk_t dev;
@@ -1168,21 +1164,18 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
 	  return GRUB_ERR_NONE;
 	}
 
-      check_boot = state[2].set;
-      search_uuid = args[0];
+      cargs.check_boot = state[2].set;
+      cargs.search_uuid = args[0];
       grub_device_iterate (&grub_cryptodisk_scan_device, &cargs);
-      search_uuid = NULL;
 
-      if (!have_it)
+      if (!cargs.found_uuid)
 	return grub_error (GRUB_ERR_BAD_ARGUMENT, "no such cryptodisk found");
       return GRUB_ERR_NONE;
     }
   else if (state[1].set || (argc == 0 && state[2].set)) /* -a|-b */
     {
-      search_uuid = NULL;
-      check_boot = state[2].set;
+      cargs.check_boot = state[2].set;
       grub_device_iterate (&grub_cryptodisk_scan_device, &cargs);
-      search_uuid = NULL;
       return GRUB_ERR_NONE;
     }
   else
@@ -1194,8 +1187,7 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
       char *disklast = NULL;
       grub_size_t len;
 
-      search_uuid = NULL;
-      check_boot = state[2].set;
+      cargs.check_boot = state[2].set;
       diskname = args[0];
       len = grub_strlen (diskname);
       if (len && diskname[0] == '(' && diskname[len - 1] == ')')
diff --git a/include/grub/cryptodisk.h b/include/grub/cryptodisk.h
index 1070140d9..11062f43a 100644
--- a/include/grub/cryptodisk.h
+++ b/include/grub/cryptodisk.h
@@ -69,6 +69,9 @@ typedef gcry_err_code_t
 
 struct grub_cryptomount_args
 {
+  grub_uint32_t check_boot : 1;
+  grub_uint32_t found_uuid : 1;
+  char *search_uuid;
   grub_uint8_t *key_data;
   grub_size_t key_len;
 };
-- 
2.27.0


