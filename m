Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bcaSf-0005kq-Gp
	for mharc-grub-devel@gnu.org; Wed, 24 Aug 2016 11:51:29 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52679)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <carlo.caione@gmail.com>) id 1bcYN6-0002gf-Tr
	for grub-devel@gnu.org; Wed, 24 Aug 2016 09:37:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <carlo.caione@gmail.com>) id 1bcYN1-00010X-4f
	for grub-devel@gnu.org; Wed, 24 Aug 2016 09:37:35 -0400
Received: from mail-wm0-f68.google.com ([74.125.82.68]:35936)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <carlo.caione@gmail.com>) id 1bcYN0-00010L-Ux
	for grub-devel@gnu.org; Wed, 24 Aug 2016 09:37:31 -0400
Received: by mail-wm0-f68.google.com with SMTP id i138so2690176wmf.3
	for <grub-devel@gnu.org>; Wed, 24 Aug 2016 06:37:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=sender:from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=N8wZh+0C98D2eadmBDD8pflhu51cd7cjxWytvRhlTfA=;
	b=0nluQwHsxsTImqvaapqNTc8KEbWZbTm3mHVkEfSaZtrvtc4tNMPDLzq2M5HYdcCTV+
	y/DHFPRINBk/4or0BjEZ/NWC5Omg1kzi7t7rvK6Mfn+OnjE3VJyLAOjJJRoWuFtSs6C+
	/rFJEfbP5bgi+Mw3IhitHffsxN17kjvD1NAIWwfw8CrQR+4j5yMQrDKTbc462dD8Zbrl
	5o5n/JCDd+NIQ/12+L2Fbfl/el4L+De92Laj0adJtPXzjlLtRVOMW1OyI2VT4opCRQiw
	pM4Dy2mpQKFrWzGJ4g4Qk0YFnHAlmOtxo3P6enQrqns5y4+rlu1nhfMy/h3/AUGE0LiX
	M4VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:sender:from:to:cc:subject:date:message-id
	:in-reply-to:references;
	bh=N8wZh+0C98D2eadmBDD8pflhu51cd7cjxWytvRhlTfA=;
	b=ja5FDKJFKIMAMRqkVb9kzknmM8sNvOfnHktBq9SLAZc5f8nL+EcPWeqOJE9+i7xPeg
	gXqx7BvPRDHvw4/CvW1/4c9FDqfiuNHdIgHdOjSsUtlW58RQ9JpHU4N0AD+oYBWYUtm8
	HT+qVjWcevawoKGMlj3JdbBfuhELaNJljACHjRXeNONbg9gsGRBTJFn+T6EXinuKf4w3
	qpzDIgI7JSDubMd5pXNHQGWVyuMx8n//Od8TIkYLcDar6UYEOqQbulXILY3fgdg8B+u+
	ujVAKcBRL2ESx+b8bl6zWMuxmfHZJCmXOBadGiEF7lRzA8RvTgmn6QLzxBH/aqhHjQj2
	HzrQ==
X-Gm-Message-State: AEkoous+XomvYKkhmM0nmhApCPJjGP/F9cZdAvEtbhEmnnNa/9YYC7+ZxSbWvogbr04cNA==
X-Received: by 10.194.156.195 with SMTP id wg3mr2807082wjb.152.1472045790254; 
	Wed, 24 Aug 2016 06:36:30 -0700 (PDT)
Received: from localhost.localdomain (2-238-57-164.ip242.fastwebnet.it.
	[2.238.57.164]) by smtp.gmail.com with ESMTPSA id
	n131sm33694985wmd.3.2016.08.24.06.36.29
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-SHA bits=128/128);
	Wed, 24 Aug 2016 06:36:29 -0700 (PDT)
Sender: Carlo Caione <carlo.caione@gmail.com>
From: Carlo Caione <carlo@caione.org>
To: grub-devel@gnu.org,
	linux@endlessm.com
Cc: Carlo Caione <carlo@endlessm.com>
Subject: [PATCH] FAT/exFAT: Fix wrong size detection for files > 4GB
Date: Wed, 24 Aug 2016 15:36:22 +0200
Message-Id: <1472045782-11346-2-git-send-email-carlo@caione.org>
X-Mailer: git-send-email 2.7.4
In-Reply-To: <1472045782-11346-1-git-send-email-carlo@caione.org>
References: <1472045782-11346-1-git-send-email-carlo@caione.org>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 74.125.82.68
X-Mailman-Approved-At: Wed, 24 Aug 2016 11:51:27 -0400
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 24 Aug 2016 13:37:38 -0000

From: Carlo Caione <carlo@endlessm.com>

For exFAT the file size can be > 4GB. The 'grub_fat_data' is still
marking the 'file_size' as grub_ssize_t that is always 32bit when
compiling for i386-pc also when using exFAT.

This is causing a problem when trying to open in loopback a > 4GB file
from an exFAT partition.

Fix this modifying the size of the 'file_size' according to the
MODE_EXFAT define.

Signed-off-by: Carlo Caione <carlo@endlessm.com>
---
 grub-core/fs/fat.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/grub-core/fs/fat.c b/grub-core/fs/fat.c
index 79fe864..d5212c2 100644
--- a/grub-core/fs/fat.c
+++ b/grub-core/fs/fat.c
@@ -183,7 +183,11 @@ struct grub_fat_data
   grub_uint32_t num_clusters;
 
   grub_uint8_t attr;
-  grub_ssize_t file_size;
+#ifndef MODE_EXFAT
+  grub_uint32_t file_size;
+#else
+  grub_uint64_t file_size;
+#endif
   grub_uint32_t file_cluster;
   grub_uint32_t cur_cluster_num;
   grub_uint32_t cur_cluster;
-- 
2.7.4


