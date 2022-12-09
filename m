Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p3UgZ-0001Px-CN
	for mharc-grub-devel@gnu.org; Thu, 08 Dec 2022 23:08:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jeremy.szu@canonical.com>)
 id 1p3UgR-0001O3-BN
 for grub-devel@gnu.org; Thu, 08 Dec 2022 23:08:23 -0500
Received: from smtp-relay-canonical-1.canonical.com ([185.125.188.121])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jeremy.szu@canonical.com>)
 id 1p3UgK-0001kE-Go
 for grub-devel@gnu.org; Thu, 08 Dec 2022 23:08:21 -0500
Received: from localhost (unknown [10.101.194.46])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp-relay-canonical-1.canonical.com (Postfix) with ESMTPSA id 53D9F420B6; 
 Fri,  9 Dec 2022 04:08:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1670558891;
 bh=GARqXhbDUZGQA5h6Ygjv4Jpid6J0wiOj7JvSjFm6nGE=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
 b=lrbiK2MBQkXoAOoy8o8kNpbpjvX12svP8hqxPu5D2rdaADH+JundbEGncfW6O3/xO
 3rJs349NEVhzuVJ2wSMwhpUlcVb/JYTfJWV6MKVl1TimQ8OuSQqL7PdTvYaO4cDnW9
 Npa0SjHFZA+Zh659VyVFoRy527p48WQBTwAn0Jgw//Z2ZspkTC//EYBZ8ewmcAkWw2
 z0rEUe+t+kl8JydsmbQC4vmvTcxnr4Tx0fy7bufU1pmRisT/Kcz0Lgu2ljrDn/05bt
 JC0E4HWCLkT7CkDQshhipkg1vR+ygHJTYFtvjj3+RHvUIe4FFZOrFN/ShBEfBHcZT+
 Xn1udByx9R6cw==
From: Jeremy Szu <jeremy.szu@canonical.com>
To: grub-devel@gnu.org
Cc: Jeremy Su <os369510@gmail.com>
Subject: [PATCH] loader/i386/linux.c Correct wrong initrd address for debug
Date: Fri,  9 Dec 2022 12:07:49 +0800
Message-Id: <20221209040749.3748-1-jeremy.szu@canonical.com>
X-Mailer: git-send-email 2.38.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=185.125.188.121;
 envelope-from=jeremy.szu@canonical.com;
 helo=smtp-relay-canonical-1.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 09 Dec 2022 04:08:25 -0000

From: Jeremy Su <os369510@gmail.com>

The 'addr' is used to request the memory with specific ranges but the
real loadable address come from the relocator.
Thus, print the final retrieved addresses (virtual and physical) for
initrd.
---
 grub-core/loader/i386/linux.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/grub-core/loader/i386/linux.c b/grub-core/loader/i386/linux.c
index ee1c3b985..953639445 100644
--- a/grub-core/loader/i386/linux.c
+++ b/grub-core/loader/i386/linux.c
@@ -1207,8 +1207,8 @@ grub_cmd_initrd (grub_command_t cmd __attribute__ ((unused)),
   if (grub_initrd_load (&initrd_ctx, initrd_mem))
     goto fail;
 
-  grub_dprintf ("linux", "Initrd, addr=0x%x, size=0x%x\n",
-		(unsigned) addr, (unsigned) size);
+  grub_dprintf ("linux", "Initrd (%p) at 0x%" PRIxGRUB_ADDR ", size=0x%x\n",
+		initrd_mem, initrd_mem_target, (unsigned) size);
 
   linux_params.ramdisk_image = GRUB_LINUX_ADDR_LOW_U32(initrd_mem_target);
   linux_params.ramdisk_size = GRUB_LINUX_SIZE_LOW_U32(size);
-- 
2.38.1


