Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nAzeE-0004oO-4I
	for mharc-grub-devel@gnu.org; Fri, 21 Jan 2022 14:32:35 -0500
Received: from eggs.gnu.org ([209.51.188.92]:44786)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1nAzdp-0004i1-Qr
 for grub-devel@gnu.org; Fri, 21 Jan 2022 14:32:11 -0500
Received: from smtp-relay-canonical-0.canonical.com ([185.125.188.120]:39986)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1nAzdm-0006zT-TC
 for grub-devel@gnu.org; Fri, 21 Jan 2022 14:32:08 -0500
Received: from workstation5.fritz.box
 (ip-088-152-144-107.um26.pools.vodafone-ip.de [88.152.144.107])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-canonical-0.canonical.com (Postfix) with ESMTPSA id 064DA3FFDA; 
 Fri, 21 Jan 2022 19:32:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1642793522;
 bh=E6uJQfOxjkbo4BmFoYBcaLS5fYsjM9oWFIxOocv0AFU=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
 b=OGAJSG880qaREmqz9gFR8UCtlNzMFVXG2npkV4e54Khc77PTRsJPaTvvvreQfdKRg
 iZYwtCXbglnignHgx00ZI9eYKZXU6yfmBLeY8CiAxGxnFl9NzxxNrCZWj5qAkahWpH
 yXOIYAifisknLouAeCU3EkIbtvZQujZX1tyz++pgKPbhMCj9Fz4+KbT7TW0jCoBS3+
 LRQsXWmmWQuwIWIvX7D2BlKgA+NdeIml3E1kAC57+uzqbW9SA6aukm9OqiKVPebNvD
 cEQjLSod36wbvz7S/DYw6ckDmXUsndcQ1m8t5T0DKrMxXZ+fYcS2TuViDF61f1FEDc
 KJO7l/ThnsAJQ==
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: GRUB development <grub-devel@gnu.org>,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Subject: [PATCH 1/1] fat: fix listing the root directory
Date: Fri, 21 Jan 2022 20:31:56 +0100
Message-Id: <20220121193156.473370-1-heinrich.schuchardt@canonical.com>
X-Mailer: git-send-email 2.33.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=185.125.188.120;
 envelope-from=heinrich.schuchardt@canonical.com;
 helo=smtp-relay-canonical-0.canonical.com
X-Spam_score_int: -50
X-Spam_score: -5.1
X-Spam_bar: -----
X-Spam_report: (-5.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.699,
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
X-List-Received-Date: Fri, 21 Jan 2022 19:32:12 -0000

ls / for a FAT partition leads to

   error: invalid modification timestamp for /.

Not all entries of the directory are displayed.

Linux never updates the modification timestamp of the /. directory entry.
The FAT specification allows the access and creation date fields to be
zero.

We should follow Linux and render initial FAT timestamps as start of
the epoch.

Signed-off-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
---
 grub-core/fs/fat.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/grub-core/fs/fat.c b/grub-core/fs/fat.c
index dd82e4ee3..35ff0b27c 100644
--- a/grub-core/fs/fat.c
+++ b/grub-core/fs/fat.c
@@ -901,6 +901,18 @@ grub_fat_timestamp (grub_uint16_t time, grub_uint16_t date, grub_int64_t *nix) {
     .second = (time & 0x001F) * 2,
   };
 
+  /*
+   * The modification time of the root directory is never set by Linux.
+   * Creation and access time are optional and can be zero.
+   * Follow Linux and render FAT initial timestamps as the start of the epoch.
+   */
+  if (date == 0 && time == 0)
+    {
+      datetime.year = 1970;
+      datetime.month = 1;
+      datetime.day = 1;
+    }
+
   /* The conversion below allows seconds=60, so don't trust its validation. */
   if ((time & 0x1F) > 29)
     return 0;
-- 
2.33.1


