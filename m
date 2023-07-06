Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qHWbq-0003S7-Je
	for mharc-grub-devel@gnu.org; Thu, 06 Jul 2023 17:33:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qHWbo-0003Rp-4k
 for grub-devel@gnu.org; Thu, 06 Jul 2023 17:33:52 -0400
Received: from mail.valdk.tel ([185.177.150.13])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qHWbm-0001vc-4s
 for grub-devel@gnu.org; Thu, 06 Jul 2023 17:33:51 -0400
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 444D2BF2A5F
 for <grub-devel@gnu.org>; Fri,  7 Jul 2023 00:33:45 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valdikss.org.ru;
 s=msrv; t=1688679225; h=from:subject:date:message-id:to:mime-version:
 content-transfer-encoding; bh=hgZpj1337ColNDdvjNTrXb2hpIR4ZgiseJNPNumRVw8=;
 b=DgIWdOtG7zZdx7OF3I+DNUebJjb0cm+oIjvOP0CRFrzdPOuXu21HoGxyrMSBpovH83Pbgx
 /kWFpMQZRsXFpUxfVvgP7prj1qaBHEiN6+dpXnjmfC3KJ+zcmQ6cY6uvykgXF6GzTuVTJQ
 QordW8krmyEeJJyesaw4F6CVKD4DxaRaL6aFBOZ0hCx0tMmT8DduWmpxwAP+iGZHFieK0N
 SLySK0NuBJBRfnYg7+QsjPLQnzS87TuHo1jiCuqT44eT5hP9O7p+wKUBggGAKvmTnRT7iJ
 NeZAUDnsu6FZCYkV4z7Zi/RDGntc2Nw4a8QYgzQbRv2IBnwKq0cLSWCAd0aMkQ==
From: ValdikSS <iam@valdikss.org.ru>
To: grub-devel@gnu.org
Subject: [PATCH v2] i386: flush cache only on VIA C3 and earlier
Date: Fri,  7 Jul 2023 00:33:32 +0300
Message-ID: <20230706213340.73858-1-iam@valdikss.org.ru>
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
X-List-Received-Date: Thu, 06 Jul 2023 21:33:52 -0000

The code used to flush the cache on VIA processors unconditionally,
which is excessive.
Check for cpuid family and execute wbinvd only on C3 and earlier.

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


