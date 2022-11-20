Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1owhRg-0003xW-50
	for mharc-grub-devel@gnu.org; Sun, 20 Nov 2022 05:21:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1owhRb-0003vk-DX
 for grub-devel@gnu.org; Sun, 20 Nov 2022 05:21:00 -0500
Received: from mx3.molgen.mpg.de ([141.14.17.11] helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1owhRZ-0007Td-H3
 for grub-devel@gnu.org; Sun, 20 Nov 2022 05:20:58 -0500
Received: from localhost.localdomain (ip5f5aebbc.dynamic.kabel-deutschland.de
 [95.90.235.188])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id 1055461EA1934;
 Sun, 20 Nov 2022 11:20:44 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: Daniel Kiper <daniel.kiper@oracle.com>, Daniel Kiper <dkiper@net-space.pl>,
 Alex Burmashev <alexander.burmashev@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>, Raymund Will <rw@suse.com>,
 grub-devel@gnu.org
Subject: [PATCH] docs: Consistently spell *boot loader* with space in paragraph
Date: Sun, 20 Nov 2022 11:20:01 +0100
Message-Id: <20221120102000.9870-1-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.38.1
MIME-Version: 1.0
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
X-List-Received-Date: Sun, 20 Nov 2022 10:21:00 -0000

Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---
 docs/grub.texi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/docs/grub.texi b/docs/grub.texi
index 50c811a88..1c94cf192 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -925,7 +925,7 @@ magic.
 
 GRUB has three distinct boot methods: loading an operating system
 directly, using kexec from userspace, and chainloading another
-bootloader. Generally speaking, the first two are more desirable
+boot loader. Generally speaking, the first two are more desirable
 because you don't need to install or maintain other boot loaders and
 GRUB is flexible enough to load an operating system from an arbitrary
 disk/partition. However, chainloading is sometimes required, as GRUB
-- 
2.38.1


