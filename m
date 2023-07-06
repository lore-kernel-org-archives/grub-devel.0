Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qHWUF-00026d-UN
	for mharc-grub-devel@gnu.org; Thu, 06 Jul 2023 17:26:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qHWUE-00026V-RI
 for grub-devel@gnu.org; Thu, 06 Jul 2023 17:26:03 -0400
Received: from mail.valdk.tel ([185.177.150.13])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qHWUC-0007o0-RG
 for grub-devel@gnu.org; Thu, 06 Jul 2023 17:26:02 -0400
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id B6671BF29EB
 for <grub-devel@gnu.org>; Fri,  7 Jul 2023 00:25:48 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valdikss.org.ru;
 s=msrv; t=1688678749; h=from:subject:date:message-id:to:mime-version:
 content-transfer-encoding; bh=WtbqrQtDwwOscvcpBNdUDAZf/Pmpy1oGTEWUAVbgbYU=;
 b=05jciD5Ldrhjnp0JAyyVh6rUB7kvPeBNQo5ZewodvKceOhXFu0/mqjJZW0l9S1/ixtqqnu
 0YbzG45oLx61h9rcD25VISkeDv0rMWpk/GhNwY044f0aozvxEaldVGZf3aZ6AhkNi5Cx+p
 cU/ni0bit6cuYgUWBzRTF5wG3ySgKpZT0mkGh8JywcUUJj1INA9LmXeTQUoQqiE6td819R
 qrHdSB/JxtdS0gn6feVCIWNwzD+64ly59gTEWCtL63r44RlM4hCdeaB0JzIbpLX+G9i9Eg
 il4eVg7fdv4W4KeVPhwfwkIZeK8kMThdtQYUqQoNA1ed1uZlGRqRsAZVM5Bedg==
From: ValdikSS <iam@valdikss.org.ru>
To: grub-devel@gnu.org
Subject: [PATCH] i386: flush cache only on VIA C3 and earlier
Date: Fri,  7 Jul 2023 00:25:36 +0300
Message-ID: <20230706212542.73251-1-iam@valdikss.org.ru>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
Received-SPF: pass client-ip=185.177.150.13; envelope-from=iam@valdikss.org.ru;
 helo=mail.valdk.tel
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 06 Jul 2023 21:26:03 -0000

The code used to flush the cache on VIA processors unconditionally,
which is excessive.
Check for cpuid family and execute wbinvd only on C7 and earlier.

See: https://savannah.gnu.org/bugs/?45149
See: commit 25492a0f047cb7a6583ae195568599c296a604d6
---
 grub-core/kern/i386/pc/init.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/grub-core/kern/i386/pc/init.c b/grub-core/kern/i386/pc/init.c
index 27bc68b8a..7f08d2067 100644
--- a/grub-core/kern/i386/pc/init.c
+++ b/grub-core/kern/i386/pc/init.c
@@ -191,7 +191,7 @@ extern grub_uint16_t grub_bios_via_workaround1, grub_bios_via_workaround2;
 static void
 grub_via_workaround_init (void)
 {
-  grub_uint32_t manufacturer[3], max_cpuid;
+  grub_uint32_t manufacturer[3], max_cpuid, procinfo;
   if (! grub_cpu_is_cpuid_supported ())
     return;
 
@@ -200,6 +200,15 @@ grub_via_workaround_init (void)
   if (grub_memcmp (manufacturer, "CentaurHauls", 12) != 0)
     return;
 
+  if (max_cpuid > 0)
+    {
+      grub_cpuid (1, procinfo, /* Don't care */ manufacturer[0],
+                  manufacturer[2], manufacturer[1]);
+      /* Check model, apply only to VIA C3 and lower */
+      if (((procinfo & 0xF0) >> 4 | (procinfo & 0xF0000) >> 12) > 10)
+        return;
+    }
+
   grub_bios_via_workaround1 = 0x090f;
   grub_bios_via_workaround2 = 0x090f;
   asm volatile ("wbinvd");
-- 
2.41.0


