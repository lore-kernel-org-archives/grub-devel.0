Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p6bpr-0004hn-U9
	for mharc-grub-devel@gnu.org; Sat, 17 Dec 2022 13:23:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1p6bpo-0004hK-KX
 for grub-devel@gnu.org; Sat, 17 Dec 2022 13:22:57 -0500
Received: from mail-4022.proton.ch ([185.70.40.22])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1p6bpl-0003Gk-Iq
 for grub-devel@gnu.org; Sat, 17 Dec 2022 13:22:56 -0500
Date: Sat, 17 Dec 2022 18:22:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fomin.one;
 s=protonmail2; t=1671301366; x=1671560566;
 bh=jezdSFwKfRdVVuoWa24SyLpqUaun8QTfwq4jP9Ski0c=;
 h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=U5r9m0b/tAecfLyY9Y0+I24WMz7UjG2g0McrM7ErVYr0aYZFZRyeU0dYFz4QLqofS
 OdsFIGeMDfmOYWhrpU33VsKfMqIuP0phZw2V0nUHXbnOBEHsr0qI/pAuvapMjUUB/1
 gOTcszjV3s4ueDfMgQtIUnm63jenHq5NI5n8S7YI1LIueKKuq5z5CRwN/e1d/BqQ6R
 Kz6ZK+SKu0nhu2eojnz49z5uPmBiHnn3p2nc01CtwGGd75Gd4gfSTnOiUST6rZhhY7
 KSepc5D4N3+RoG+/lg85pzLNaGulO9LTKqHeWmSYZT5IzP33A8KON7kIcS4IsEJxWX
 NZl9q/sk0RkfQ==
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
From: Maxim Fomin <maxim@fomin.one>
Cc: "dkiper@net-space.pl" <dkiper@net-space.pl>,
 "development@efficientek.com" <development@efficientek.com>
Subject: [PATCH v2 1/1] Fix integer overflow at left shift expression on
 i386-pc platform
Message-ID: <X8zOMivD1Lu4eG--wer4d4Kg58P78Bj-lewznTQZgHhb2X9GXcS0ixXyoc06bBvN7JVF-a2nG610xTol8nvkKRX2tJxaKuzsbGl3ixe6hf8=@fomin.one>
Feedback-ID: 10594471:user:proton
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=185.70.40.22; envelope-from=maxim@fomin.one;
 helo=mail-4022.proton.ch
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
X-List-Received-Date: Sat, 17 Dec 2022 18:22:57 -0000

From 5db28aa0cb98e906adc7cb735bfa1979ce32c228 Mon Sep 17 00:00:00 2001
From: Maxim Fomin <maxim@fomin.one>
Date: Sat, 17 Dec 2022 18:11:34 +0000
Subject: [PATCH v2 1/1] Fix integer overflow at left shift expression on
 i386-pc platform.

In case of large partitions (>1TiB) left shift
expression with unsigned 'length' object and
signed GRUB_DISK_SECTOR_BITS macro may cause
integer overflow making calculated partition
size less than true value. This issue is fixed
by increasing the size of 'length' integer type
and casting GRUB_DISK_SECTOR_BITS to unsigned
type prior to shift expression.

Signed-off-by: Maxim Fomin <maxim@fomin.one>
---
 grub-core/kern/fs.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/grub-core/kern/fs.c b/grub-core/kern/fs.c
index b9508296d..c196f2bf1 100644
--- a/grub-core/kern/fs.c
+++ b/grub-core/kern/fs.c
@@ -130,7 +130,7 @@ grub_fs_probe (grub_device_t device)
 struct grub_fs_block
 {
   grub_disk_addr_t offset;
-  unsigned long length;
+  grub_disk_addr_t length;
 };
=20
 static grub_err_t
@@ -195,7 +195,7 @@ grub_fs_blocklist_open (grub_file_t file, const char *n=
ame)
 =09  goto fail;
 =09}
=20
-      file->size +=3D (blocks[i].length << GRUB_DISK_SECTOR_BITS);
+      file->size +=3D (blocks[i].length << (grub_disk_addr_t) GRUB_DISK_SE=
CTOR_BITS);
       p++;
     }
=20
--=20
2.39.0



