Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pHd5G-00009q-ER
	for mharc-grub-devel@gnu.org; Mon, 16 Jan 2023 22:56:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jeremy.szu@canonical.com>)
 id 1pHd5E-00009g-QN
 for grub-devel@gnu.org; Mon, 16 Jan 2023 22:56:24 -0500
Received: from smtp-relay-canonical-0.canonical.com ([185.125.188.120])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jeremy.szu@canonical.com>)
 id 1pHd5C-0005ah-DZ
 for grub-devel@gnu.org; Mon, 16 Jan 2023 22:56:24 -0500
Received: from localhost (118-163-61-247.hinet-ip.hinet.net [118.163.61.247])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp-relay-canonical-0.canonical.com (Postfix) with ESMTPSA id 531073F812; 
 Tue, 17 Jan 2023 03:56:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1673927778;
 bh=2YVCPbtEreNM76WeL9sWL744HCa+NzQgxkAXNWJh0HM=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
 b=KLkQ2O5w1e7vpZEN7xoTN2mDXx4yA4QH1cnFwjMOMQjNh4mL7LslxBRKYHDzRIJho
 36rU8kk7eZmyo8Fl+eGXr/2MXBfN8GDG/xPWvF4Ne7Edy2qftaCygsZsalh4mhzfw6
 HFAAmrIrjhKiKBg+/W9v+3kroccespOGyxES6RnuocBqXAjrBYSiR8Ol/9lExCR/o3
 I32k1d9RcN9El6PrzAPs2fD+/60/vYH3o0NcjciFfo8blP2DjmO4IWOo21gd6osWEu
 a1RiO7VWV8KWdzZ/a6g/4/u9nuiJOUTdpZNGQgOpGiPdA2zRABEDtobdWSpZcTWRvO
 OSXMYP8BnU5JQ==
From: Jeremy Szu <jeremy.szu@canonical.com>
To: grub-devel@gnu.org
Cc: Jeremy Szu <jeremy.szu@canonical.com>
Subject: [PATCH v2] loader/i386/linux.c Correct wrong initrd address for debug
Date: Tue, 17 Jan 2023 11:55:42 +0800
Message-Id: <20230117035542.5124-1-jeremy.szu@canonical.com>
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
X-List-Received-Date: Tue, 17 Jan 2023 03:56:25 -0000

The 'addr' is used to request the memory with specific ranges but the
real loadable address come from the relocator.
Thus, print the final retrieved addresses (virtual and physical) for
initrd.

v2: append SOB

Signed-off-by: Jeremy Szu <jeremy.szu@canonical.com>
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


