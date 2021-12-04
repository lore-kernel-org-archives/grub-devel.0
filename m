Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mtPHq-0003rt-7S
	for mharc-grub-devel@gnu.org; Sat, 04 Dec 2021 02:16:46 -0500
Received: from eggs.gnu.org ([209.51.188.92]:48410)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mtPHi-0003mn-8N
 for grub-devel@gnu.org; Sat, 04 Dec 2021 02:16:40 -0500
Received: from [2607:f8b0:4864:20::829] (port=46619
 helo=mail-qt1-x829.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mtPHg-0004NS-M7
 for grub-devel@gnu.org; Sat, 04 Dec 2021 02:16:38 -0500
Received: by mail-qt1-x829.google.com with SMTP id m25so5703624qtq.13
 for <grub-devel@gnu.org>; Fri, 03 Dec 2021 23:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=jXjotNMGAZewGftnBa93ju9viLaGaLLU5kDSDNR8g/I=;
 b=4QJKWAlB5cT2V7YHjx3d09m9UiHysk/1DeSzK//t0+eEP48gLfkwpDUX1rQI7ZMvWF
 EfNJ1ExqCL84TlHRb0LusjebPnOPj9OKHhCyquI/2rWhZBdu3UjJF/3nC9Oiaj2OS9A5
 Qjj+d1cwfAeO3z/ok1AyGCHarTJQZi6XSZ5lYApLL01dzataVBwcgGxXqLViRHQxbg7a
 +Z30apM8NrMiItGgnBWTpCd+js1u3UD2Zix1zZ9TKntpfG7goFwAq+eKl9MLglue4fgD
 FyNrZkyzPrwS7IaGT7vxVMIbAyOPEO8Vy/F+or28bO/fd+RkLSCc5xF6Q8L9a8d570TS
 RxWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=jXjotNMGAZewGftnBa93ju9viLaGaLLU5kDSDNR8g/I=;
 b=DkdsfxPG+RHYTFW8Q7k8lu1HgjFp6R5aNqapuBui7RVx/AmrBFCZHAIBFRJhPraMkK
 WhAIjaCFyenyXbPDPzTG/stPa37VMskFtjHVhGZIWv9etP9C+7aezpGSrOm27U7m/8vN
 YivDbbAfD/mt7AHfn8pTdh/9xsh7s1XUAO3kop1encDrDYbig+cIaRpPJcg0l3ZZ4tk/
 Xs1MvgIKVIGOngqTarJdoEUdIKi9zXtqJVudPI3eiS0k4Qb6P5NK9l/h7Qw7g7F+CkN2
 TIV+Bud+vG20Ty8rkWOSSfWSwcblWLNbT1pHUMguZ8x6crZEMP9OOwBMfNy1uoAw9T+w
 lz2Q==
X-Gm-Message-State: AOAM530ZGko7pKrFiUvEiTLCGVAr2F38soG9P2sX0mEZ9KLTmPJPWQtU
 NZn/aTOygmXEVCa+X+auoeVwwg==
X-Google-Smtp-Source: ABdhPJwZNU90bkU6mQr1iHgycWMekvjN3ILH41f1Esj0ui/ur08n7twPQw4uPKzx82jnAzS9JRNp9A==
X-Received: by 2002:a05:622a:105:: with SMTP id
 u5mr25547885qtw.561.1638602195831; 
 Fri, 03 Dec 2021 23:16:35 -0800 (PST)
Received: from localhost.localdomain (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id bs16sm3765382qkb.45.2021.12.03.23.16.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 03 Dec 2021 23:16:35 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>,
	grub-devel@gnu.org
Cc: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>,
 Patrick Steinhardt <ps@pks.im>,
 James Bottomley <James.Bottomley@HansenPartnership.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v4 2/7] cryptodisk: Refactor to discard have_it global
Date: Sat,  4 Dec 2021 01:15:45 -0600
Message-Id: <37c2adcf5260a5b6eedaf5f6320191833c20bbb8.1638601099.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1638601099.git.development@efficientek.com>
References: <cover.1638601099.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::829
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::829;
 envelope-from=development@efficientek.com; helo=mail-qt1-x829.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 04 Dec 2021 07:16:40 -0000

The global "have_it" was never used by the crypto-backends, but was used to
determine if a crypto-backend successfully mounted a cryptodisk with a given
uuid. This is not needed however, because grub_device_iterate() will return
1 if and only if grub_cryptodisk_scan_device() returns 1. And
grub_cryptodisk_scan_device() will now only return 1 if a search_uuid has
been specified and a cryptodisk was successfully setup by a crypto-backend.

With this change grub_device_iterate() will return 1 when a crypto device is
successfully decrypted or when the source device has already been
successfully opened. Prior to this change, trying to mount an already
successfully opened device would trigger an error with the message "no such
cryptodisk found", which is at best misleading. The mount should silently
succeed in this case, which is what happens with this patch.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/disk/cryptodisk.c | 29 ++++++++++++++++++-----------
 include/grub/err.h          |  1 +
 2 files changed, 19 insertions(+), 11 deletions(-)

diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
index 90f82b2d3..9224105ac 100644
--- a/grub-core/disk/cryptodisk.c
+++ b/grub-core/disk/cryptodisk.c
@@ -983,7 +983,7 @@ grub_util_cryptodisk_get_uuid (grub_disk_t disk)
 
 #endif
 
-static int check_boot, have_it;
+static int check_boot;
 static char *search_uuid;
 
 static void
@@ -1005,7 +1005,12 @@ grub_cryptodisk_scan_device_real (const char *name, grub_disk_t source)
   dev = grub_cryptodisk_get_by_source_disk (source);
 
   if (dev)
-    return GRUB_ERR_NONE;
+    {
+      if (grub_strcasecmp (search_uuid, dev->uuid) == 0)
+	return GRUB_ERR_NONE;
+      else
+	return GRUB_ERR_EXISTS;
+    }
 
   FOR_CRYPTODISK_DEVS (cr)
   {
@@ -1024,11 +1029,9 @@ grub_cryptodisk_scan_device_real (const char *name, grub_disk_t source)
 
     grub_cryptodisk_insert (dev, name, source);
 
-    have_it = 1;
-
     return GRUB_ERR_NONE;
   }
-  return GRUB_ERR_NONE;
+  return grub_error (GRUB_ERR_BAD_MODULE, "no cryptodisk module can handle this device");
 }
 
 #ifdef GRUB_UTIL
@@ -1096,10 +1099,14 @@ grub_cryptodisk_scan_device (const char *name,
   err = grub_cryptodisk_scan_device_real (name, source);
 
   grub_disk_close (source);
-  
-  if (err)
+
+  /*
+   * Do not print error when err is GRUB_ERR_BAD_MODULE to avoid many unhelpful
+   * error messages.
+   */
+  if (err != GRUB_ERR_NONE && err != GRUB_ERR_EXISTS && err != GRUB_ERR_BAD_MODULE)
     grub_print_error ();
-  return have_it && search_uuid ? 1 : 0;
+  return (err == GRUB_ERR_NONE && search_uuid != NULL);
 }
 
 static grub_err_t
@@ -1110,9 +1117,9 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
   if (argc < 1 && !state[1].set && !state[2].set)
     return grub_error (GRUB_ERR_BAD_ARGUMENT, "device name required");
 
-  have_it = 0;
   if (state[0].set)
     {
+      int found_uuid;
       grub_cryptodisk_t dev;
 
       dev = grub_cryptodisk_get_by_uuid (args[0]);
@@ -1125,10 +1132,10 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
 
       check_boot = state[2].set;
       search_uuid = args[0];
-      grub_device_iterate (&grub_cryptodisk_scan_device, NULL);
+      found_uuid = grub_device_iterate (&grub_cryptodisk_scan_device, NULL);
       search_uuid = NULL;
 
-      if (!have_it)
+      if (!found_uuid)
 	return grub_error (GRUB_ERR_BAD_ARGUMENT, "no such cryptodisk found");
       return GRUB_ERR_NONE;
     }
diff --git a/include/grub/err.h b/include/grub/err.h
index b08d5d0de..55219cdcc 100644
--- a/include/grub/err.h
+++ b/include/grub/err.h
@@ -57,6 +57,7 @@ typedef enum
     GRUB_ERR_MENU,
     GRUB_ERR_TIMEOUT,
     GRUB_ERR_IO,
+    GRUB_ERR_EXISTS,
     GRUB_ERR_ACCESS_DENIED,
     GRUB_ERR_EXTRACTOR,
     GRUB_ERR_NET_BAD_ADDRESS,
-- 
2.27.0


