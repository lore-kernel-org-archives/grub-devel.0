Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k1TkY-0007VX-TH
	for mharc-grub-devel@gnu.org; Fri, 31 Jul 2020 08:02:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45434)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k1TkW-0007Q1-P5
 for grub-devel@gnu.org; Fri, 31 Jul 2020 08:02:56 -0400
Received: from mail-pl1-x641.google.com ([2607:f8b0:4864:20::641]:39735)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k1TkT-0005Xv-UG
 for grub-devel@gnu.org; Fri, 31 Jul 2020 08:02:56 -0400
Received: by mail-pl1-x641.google.com with SMTP id b9so17181005plx.6
 for <grub-devel@gnu.org>; Fri, 31 Jul 2020 05:02:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=nGUXGcKstffO9JoIdwS7aTkYVa0MWIEmNre6KOT4Wio=;
 b=arsH7Ms6Kl0V4oXkiVJnkRPb/x5R1U60cA2cT03grkhaxa7XDPOiS2FVAdFWmJkyC9
 Q83GPPIEm0MP6/4d9sFoj+pMURJLL0pITI/iWIT6/5sldEW9mnF5oSsRybX/9dn7IIGh
 sVHUdgH1xT3nTuIvUz4Y7uSqtjEf/2W9ArdXKuGK/l/Y63uRU1j6Y3JldXwZqJwIQh/D
 xJnSTye6W1A4jggjw7yNLphcLC5PBObMnAr59vgUJRzsdG4Lxx68JXTq1GjD/I9Zj8JT
 wP9cUYIeWFh7NyBxTarjpArU8drUaprf0EplaKhlo1JThG1VhQgsxqeriujicHzXsfXS
 LlpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=nGUXGcKstffO9JoIdwS7aTkYVa0MWIEmNre6KOT4Wio=;
 b=gLJpWdbueCjdRqKaIGUinLuTAJeJ8Vae/q4WStavx/KFcBjHoczRmQwrd4/9VJPFFV
 kGzm8G+0vb1ZLLHh1T6Pp8iVz1k5rjGVgj8nYcJawt0CgZ9FLoiIJXaMAVZDRtvs/lui
 Sym9TsYT7rJbnL9RJT77+uyqpIW5eTjECq5a6vLaGP1sm7SrkIy24VceB88Bu/t0oONV
 fYWb4IgomTuoR+AUFSkfS/k2l5ujXk7+aMpwry5cmDAGQwOaOd8R7GtwYSHVjgld5GZG
 ue/OuVgHieZX/qGUYjwavALUT7tbrG7QsuxFxhwfImrnT1fh1vU3TXIGsd7hEncrK3l0
 ZM7Q==
X-Gm-Message-State: AOAM531hJdbx6Et4C0uecWnHUp05+oAzVvzKs8d+g7h4+pe8/6hNM3x+
 0QxrJGq+aS1zanD/accxseWxmp2H4mc=
X-Google-Smtp-Source: ABdhPJyeUObaFaVhhYjH4i5P7gvMzjAa9LPlEOLfSQGC2MRGFjhPZ2n4N4pDuomfVtrWW1eOfGNb/A==
X-Received: by 2002:a17:902:8f92:: with SMTP id
 z18mr3427055plo.129.1596196972500; 
 Fri, 31 Jul 2020 05:02:52 -0700 (PDT)
Received: from localhost.localdomain ([189.216.105.24])
 by smtp.gmail.com with ESMTPSA id o4sm9781590pfd.25.2020.07.31.05.02.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 31 Jul 2020 05:02:51 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>, Patrick Steinhardt <ps@pks.im>
Subject: [CRYPTO-LUKS v1 15/19] cryptodisk,
 luks2: Add header line to procfs entry and crypto and source device
 names.
Date: Fri, 31 Jul 2020 07:01:56 -0500
Message-Id: <71fcd8e9e2d3b7b3ab3093d9a512a6045a058b30.1596196383.git.development@efficientek.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1596196383.git.development@efficientek.com>
References: <cover.1596196383.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::641;
 envelope-from=development@efficientek.com; helo=mail-pl1-x641.google.com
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
X-List-Received-Date: Fri, 31 Jul 2020 12:02:57 -0000

A header line is added to luks_script for easier comprehension of fields by
user. And the crypto disk name and source device names are added.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/disk/cryptodisk.c | 28 ++++++++++++++++++++++------
 1 file changed, 22 insertions(+), 6 deletions(-)

diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
index 9399849b6..2c6e73b39 100644
--- a/grub-core/disk/cryptodisk.c
+++ b/grub-core/disk/cryptodisk.c
@@ -1206,35 +1206,48 @@ hex (grub_uint8_t val)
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
-    if (grub_strcmp (i->modname, "luks") == 0 ||
-	grub_strcmp (i->modname, "luks2") == 0)
+    if (i->id >= MAX_ID_PRINT)
+      {
+	*sz = sizeof (errmsg);
+	return errmsg;
+      }
+    else if (grub_strcmp (i->modname, "luks") == 0 ||
+	     grub_strcmp (i->modname, "luks2") == 0)
       {
 	size += grub_strlen (i->modname);
 	size += sizeof ("_mount");
+	size += sizeof ("crypto");
+	size += grub_strlen (i->source);
 	size += grub_strlen (i->uuid);
 	size += grub_strlen (i->cipher->cipher->name);
-	/* mode + mode_iv + spaces + offset + sector size + ??? + '\n' */
-	size += 5 + 8 + 5 + 20 + 4 + 16 + 1;
+	/* spaces + maxidlen + mode + mode_iv + offset + sector size + ??? + '\n' */
+	size += 7 + sizeof (STR(MAX_ID_PRINT)) + 5 + 8 + 20 + 4 + 16 + 1;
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
     if (grub_strcmp (i->modname, "luks") == 0 ||
@@ -1244,6 +1257,9 @@ luks_script_get (grub_size_t *sz)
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


