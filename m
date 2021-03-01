Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lGhtb-0008NP-0u
	for mharc-grub-devel@gnu.org; Mon, 01 Mar 2021 07:43:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:45840)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1lGhtZ-0008KZ-3l
 for grub-devel@gnu.org; Mon, 01 Mar 2021 07:43:29 -0500
Received: from mx3.molgen.mpg.de ([141.14.17.11]:34893 helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1lGhtX-0003D3-3l
 for grub-devel@gnu.org; Mon, 01 Mar 2021 07:43:28 -0500
Received: from localhost.localdomain (ip5f5aea9e.dynamic.kabel-deutschland.de
 [95.90.234.158])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id 0419C20647912;
 Mon,  1 Mar 2021 13:43:13 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: Daniel Kiper <daniel.kiper@oracle.com>,
	grub-devel@gnu.org
Cc: Paul Menzel <pmenzel@molgen.mpg.de>
Subject: [PATCH] disk/pata: Prepend log message with PATA
Date: Mon,  1 Mar 2021 13:43:06 +0100
Message-Id: <20210301124306.145862-1-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.30.1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=141.14.17.11; envelope-from=pmenzel@molgen.mpg.de;
 helo=mx1.molgen.mpg.de
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 01 Mar 2021 12:43:29 -0000

Seeing

    no device connected

it’s not clear, what component this belongs to. So prepend it to log:

    PATA: no device connected

Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---
 grub-core/disk/pata.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/disk/pata.c b/grub-core/disk/pata.c
index 23eef2be1..f9a3d3132 100644
--- a/grub-core/disk/pata.c
+++ b/grub-core/disk/pata.c
@@ -294,7 +294,7 @@ check_device (struct grub_pata_device *dev)
   grub_uint8_t sec = grub_pata_regget (dev, GRUB_ATA_REG_SECTORS);
   grub_dprintf ("ata", "sectors=0x%x\n", sec);
   if (sec != 0x5A)
-    return grub_error (GRUB_ERR_UNKNOWN_DEVICE, "no device connected");
+    return grub_error (GRUB_ERR_UNKNOWN_DEVICE, "PATA: no device connected");
 
   /* The above test may detect a second (slave) device
      connected to a SATA controller which supports only one
-- 
2.30.1


