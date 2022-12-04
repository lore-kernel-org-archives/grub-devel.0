Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p1qJL-00053V-Cg
	for mharc-grub-devel@gnu.org; Sun, 04 Dec 2022 09:49:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jeremy.szu@canonical.com>)
 id 1p1o47-0004AN-V7
 for grub-devel@gnu.org; Sun, 04 Dec 2022 07:25:52 -0500
Received: from smtp-relay-canonical-0.canonical.com ([185.125.188.120])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jeremy.szu@canonical.com>)
 id 1p1o43-0000Ns-0H
 for grub-devel@gnu.org; Sun, 04 Dec 2022 07:25:51 -0500
Received: from localhost (118-169-11-149.dynamic-ip.hinet.net [118.169.11.149])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp-relay-canonical-0.canonical.com (Postfix) with ESMTPSA id 042133F1D7; 
 Sun,  4 Dec 2022 12:25:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1670156736;
 bh=tTacywtjeq5RZNQuFKI+IxzYR24wlevTjSBvXaytN7o=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
 b=Owb5iYZKJyoT7uk5PalDB7PQZCN9J00Veyr2jE6mbPsK7m+0vfjcFtuB/gXkyBH3h
 pLbyhMKwOAyK2RCsQiCUcRs0Cu8u46HlR2jOCFYWMnpM/Qaa3lPVmqZPN+JkDIkh2k
 t5ZISa/Vwdqel1XjAgVR8HG3J4anSXd0IanIPSv4MWiSt2MoIRF6r58dt6cBHT2rnL
 xQZu0sY3Z9A32Kmxr5BLeOa0asaLp0bN1+t+opah05WlUGstyI5gWKwA8lAZVR1dR8
 /gqsaEK8HVcX5dOLapHghk1ZHGCHL+JTtP4di6HSDGsIMQi8qdTsEG7aY/f3aNysiX
 SOa3JTvlDKKug==
From: Jeremy Szu <jeremy.szu@canonical.com>
To: grub-devel@gnu.org
Cc: Jeremy Szu <jeremy.szu@canonical.com>
Subject: [PATCH] grub-core/loader/i386: Fix initrd maximum address overflow
Date: Sun,  4 Dec 2022 20:25:09 +0800
Message-Id: <20221204122509.19627-1-jeremy.szu@canonical.com>
X-Mailer: git-send-email 2.38.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=185.125.188.120;
 envelope-from=jeremy.szu@canonical.com;
 helo=smtp-relay-canonical-0.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sun, 04 Dec 2022 09:49:42 -0500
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
X-List-Received-Date: Sun, 04 Dec 2022 12:25:52 -0000

The current i386 initrd be limited under 1G memory and it works in most
compressed initrd. (also initrd_addr_max case reported by kernel)

addr = (addr_max - aligned_size) & ~0xFFF;

Above line to calculate the reasonable address to store the initrd.

However, if initrd size is greater than 1G (or initrd_addr_max), then it
will get overflow, especially in x86_64 arch.

Therefore, add a check point to prevent it overflow as well as having a
debug log for complex story of initrd addresses.

Signed-off-by: Jeremy Szu <jeremy.szu@canonical.com>
---
 grub-core/loader/i386/linux.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/grub-core/loader/i386/linux.c b/grub-core/loader/i386/linux.c
index edd6c2bb1..06d482481 100644
--- a/grub-core/loader/i386/linux.c
+++ b/grub-core/loader/i386/linux.c
@@ -1085,9 +1085,22 @@ grub_cmd_initrd (grub_command_t cmd __attribute__ ((unused)),
 
   addr_min = (grub_addr_t) prot_mode_target + prot_init_space;
 
+  /* Make sure the maximum address is able to store the initrd. */
+  if (addr_max < aligned_size)
+    {
+      grub_error (GRUB_ERR_OUT_OF_RANGE,
+                  "the size of initrd is bigger than addr_max.\n");
+      goto fail;
+    }
+
   /* Put the initrd as high as possible, 4KiB aligned.  */
   addr = (addr_max - aligned_size) & ~0xFFF;
 
+  grub_dprintf ("linux",
+                "Initrd at addr 0x%" PRIxGRUB_ADDR " which is expected in"
+                " ranger 0x%" PRIxGRUB_ADDR    " ~ 0x%" PRIxGRUB_ADDR "\n",
+                addr, addr_min, addr_max);
+
   if (addr < addr_min)
     {
       grub_error (GRUB_ERR_OUT_OF_RANGE, "the initrd is too big");
-- 
2.38.1


