Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pUFor-0006MC-Q7
	for mharc-grub-devel@gnu.org; Mon, 20 Feb 2023 18:43:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jeremy.szu@canonical.com>)
 id 1pUFoq-0006Lv-Dy
 for grub-devel@gnu.org; Mon, 20 Feb 2023 18:43:40 -0500
Received: from smtp-relay-canonical-0.canonical.com ([185.125.188.120])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jeremy.szu@canonical.com>)
 id 1pUFoo-00050l-AF
 for grub-devel@gnu.org; Mon, 20 Feb 2023 18:43:40 -0500
Received: from localhost (118-169-10-95.dynamic-ip.hinet.net [118.169.10.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp-relay-canonical-0.canonical.com (Postfix) with ESMTPSA id 6DC1B3F59B
 for <grub-devel@gnu.org>; Mon, 20 Feb 2023 23:43:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1676936613;
 bh=T0B2Lp2Dy269zf5rKbSRgL5dPF1IZAuLNuWVcE55OYY=;
 h=From:To:Subject:Date:Message-Id:MIME-Version;
 b=ZD1VqQDSDgkgCT3+beVuWn2ibOpAqn6B1alw35V5/dZBnbcx/bBdo7Tuevodftqb0
 ER7Ea3x68kDizdSf0Q7Nk9H12BMgYNyagLQT1MR7qi0qdHvvg92fcLCxsUziovhVfW
 VUE5iaH94nPletAzcAeddGLyVtroCVBEJmfYW9MQh+xq3A61VBJ67nA/N961QlC2kj
 sboYL94AWWhCwYOOOxZnhi7y4ztQqPij5OEhIcptOyyb5n7GRTanPdfFz8R6+Ue1sI
 bvDCbozcDCt/ndfrqEuj6MQUHHVyMroATJXUueuh6PcqnVDSM71tCK3W7FGMC3IO5z
 fWFZdxmboyfKw==
From: Jeremy Szu <jeremy.szu@canonical.com>
To: grub-devel@gnu.org
Subject: [PATCH v3] loader/i386/linux.c Correct wrong initrd address for debug
Date: Tue, 21 Feb 2023 07:42:51 +0800
Message-Id: <20230220234251.6103-1-jeremy.szu@canonical.com>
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
X-List-Received-Date: Mon, 20 Feb 2023 23:43:40 -0000

The 'addr' is used to request the memory with specific ranges but the
real loadable address come from the relocator.
Thus, print the final retrieved addresses (virtual and physical) for
initrd.

v2: append SOB

v3: fix wrong code base

Signed-off-by: Jeremy Szu <jeremy.szu@canonical.com>
---
 grub-core/loader/i386/linux.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/grub-core/loader/i386/linux.c b/grub-core/loader/i386/linux.c
index 10a367629..cbe975318 100644
--- a/grub-core/loader/i386/linux.c
+++ b/grub-core/loader/i386/linux.c
@@ -1123,8 +1123,8 @@ grub_cmd_initrd (grub_command_t cmd __attribute__ ((unused)),
   if (grub_initrd_load (&initrd_ctx, initrd_mem))
     goto fail;
 
-  grub_dprintf ("linux", "Initrd, addr=0x%x, size=0x%x\n",
-		(unsigned) addr, (unsigned) size);
+  grub_dprintf ("linux", "Initrd (%p) at 0x%" PRIxGRUB_ADDR ", size=0x%x\n",
+		initrd_mem, initrd_mem_target, (unsigned) size);
 
   linux_params.ramdisk_image = initrd_mem_target;
   linux_params.ramdisk_size = size;
-- 
2.38.1


