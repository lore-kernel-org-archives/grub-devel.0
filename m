Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fJ1Tf-0000JE-P5
	for mharc-grub-devel@gnu.org; Wed, 16 May 2018 14:48:43 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52568)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1fJ1Td-0000GT-CS
	for grub-devel@gnu.org; Wed, 16 May 2018 14:48:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1fJ1Tb-0006zJ-Ff
	for grub-devel@gnu.org; Wed, 16 May 2018 14:48:41 -0400
Received: from mail-wm0-x243.google.com ([2a00:1450:400c:c09::243]:50838)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <kreijack@gmail.com>) id 1fJ1Tb-0006z7-8s
	for grub-devel@gnu.org; Wed, 16 May 2018 14:48:39 -0400
Received: by mail-wm0-x243.google.com with SMTP id t11-v6so3933416wmt.0
	for <grub-devel@gnu.org>; Wed, 16 May 2018 11:48:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=6VdVeUS3HDxG12yYfrSb/u9hxxjhv2gx/B9Wk/NbRpw=;
	b=ns3Oe5PY7MhcRWu6LKDCOkB2FWDtArBVHztTU4UUOF/sWilqnjNa1pzVQ4H8FgUjKw
	j7YZZ5LYPdMluL1W1fuv9PXg/lsu9vY98aFMS2ywsv2H+PE4nwHpYmVqqrb4xLHLT5Kd
	DbslFtiToY7MtKS1vvv666HH4+nR+41ZZCXcC4f4Fdy5o8iGlbJBuTaNOV8i4wfH2bKa
	famnOMsIRtrnmwWV1L+glWCTfOxe6dXljpLeOOgoKgdNOOVapptN8+ihF2PNcKxp2as0
	l4uGMcZIsswlmWJCD5boO8xi60+zVw6L0Adg8e4kDytXSf18x1vw3Es8QOxsNbZ2rfUG
	sgZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=6VdVeUS3HDxG12yYfrSb/u9hxxjhv2gx/B9Wk/NbRpw=;
	b=okFAgrkB1r1yN2bZpGCRfH5IHwlcC2KysmlW7CQ2jmBXg4ohhCmUVs1S1YAO6FqOHW
	NUQB57yWWaPZyk/jpxZnlyFziTysMRjdcF9Ip6ajZFe7twJP8j03UAt5ZDqn7VKfFsDB
	a84vMO9knDxZKfQB8WGHoIEhYap8EprefGXLi9eDaCPUMJmy7jB0WbwfzLHjkroeDF7r
	p8xRwiWKSzoaAyuPB87NqOjKBRBRtup/9hoycm1oCf1Rc7IUg9dpCREV2Y1yYFqCJwkL
	y+SaLJQiZLgQa7cZAV94XrvR3W/8HIErdnq3z654/4Z+7vXY0onXHfXLwztMsVSSwcWP
	g9lA==
X-Gm-Message-State: ALKqPwdei9GQykaFzGpr0Pc2KsApjxMsCtiz8AXQehdGzWxbA6X0dDLm
	YwWnuJ9l+I+N5P0EQ+DGjMAPMQ==
X-Google-Smtp-Source: AB8JxZo9F7iECIx543RYdKiRwJB4V1QQB5GU6QAvi3TulOv+JpqmF8xq2BKtOvYf4oImxJj0bZ+TAw==
X-Received: by 2002:a1c:e384:: with SMTP id
	a126-v6mr1632214wmh.93.1526496517957; 
	Wed, 16 May 2018 11:48:37 -0700 (PDT)
Received: from venice.bhome (94-38-2-55.adsl-ull.clienti.tiscali.it.
	[94.38.2.55]) by smtp.gmail.com with ESMTPSA id
	d17-v6sm3797129wrc.0.2018.05.16.11.48.36
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Wed, 16 May 2018 11:48:37 -0700 (PDT)
From: Goffredo Baroncelli <kreijack@gmail.com>
X-Google-Original-From: Goffredo Baroncelli <kreijack@inwind.it>
To: grub-devel@gnu.org
Cc: Goffredo Baroncelli <kreijack@inwind.it>
Subject: [PATCH 9/9] btrfs: add RAID 6 recovery for a btrfs filesystem.
Date: Wed, 16 May 2018 20:48:19 +0200
Message-Id: <20180516184819.23736-10-kreijack@inwind.it>
X-Mailer: git-send-email 2.17.0
In-Reply-To: <20180516184819.23736-1-kreijack@inwind.it>
References: <20180516184819.23736-1-kreijack@inwind.it>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::243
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
X-List-Received-Date: Wed, 16 May 2018 18:48:42 -0000

Add the RAID 6 recovery, in order to use a RAID 6 filesystem even if some
disks (up to two) are missing. This code use the old md RAID 6 code already
present in grub.

Signed-off-by: Goffredo Baroncelli <kreijack@inwind.it>
---
 grub-core/fs/btrfs.c | 45 +++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 40 insertions(+), 5 deletions(-)

diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
index 5fcaad86f..3d71b954e 100644
--- a/grub-core/fs/btrfs.c
+++ b/grub-core/fs/btrfs.c
@@ -30,6 +30,7 @@
 #include <grub/i18n.h>
 #include <grub/btrfs.h>
 #include <grub/crypto.h>
+#include <grub/diskfilter.h>
 
 GRUB_MOD_LICENSE ("GPLv3+");
 
@@ -695,11 +696,35 @@ rebuild_raid5 (struct raid56_buffer *buffers, grub_uint64_t nstripes,
                        csize);
 }
 
+static grub_err_t
+raid6_recover_read_buffer (void *data, int disk_nr,
+			   grub_uint64_t addr __attribute__ ((unused)),
+			   void *dest, grub_size_t size)
+{
+    struct raid56_buffer *buffers = data;
+
+    grub_memcpy(dest, buffers[disk_nr].buf, size);
+
+    grub_errno = buffers[disk_nr].data_is_valid ? GRUB_ERR_NONE : 
+		 GRUB_ERR_READ_ERROR;
+    return grub_errno;
+}
+
+static void
+rebuild_raid6 (struct raid56_buffer *buffers, grub_uint64_t nstripes,
+               grub_uint64_t csize, grub_uint64_t parities_pos, void *dest,
+               grub_uint64_t stripen)
+
+{
+  grub_raid6_recover_gen (buffers, nstripes, stripen, parities_pos,
+                          dest, 0, csize, raid6_recover_read_buffer, 0);
+}
+
 static grub_err_t
 raid56_read_retry (struct grub_btrfs_data *data,
 		   struct grub_btrfs_chunk_item *chunk,
 		   grub_uint64_t stripe_offset, grub_uint64_t stripen,
-		   grub_uint64_t csize, void *buf)
+		   grub_uint64_t csize, void *buf, grub_uint64_t parities_pos)
 {
 
   struct raid56_buffer *buffers = NULL;
@@ -780,6 +805,15 @@ raid56_read_retry (struct grub_btrfs_data *data,
       ret = GRUB_ERR_READ_ERROR;
       goto cleanup;
     }
+  else if (failed_devices > 2 && (chunk_type & GRUB_BTRFS_CHUNK_TYPE_RAID6))
+    {
+      grub_dprintf ("btrfs",
+		    "not enough disks for raid6: total %" PRIuGRUB_UINT64_T
+		    ", missing %" PRIuGRUB_UINT64_T "\n",
+		    nstripes, failed_devices);
+      ret = GRUB_ERR_READ_ERROR;
+      goto cleanup;
+    }
   else
     {
       grub_dprintf ("btrfs",
@@ -796,7 +830,7 @@ raid56_read_retry (struct grub_btrfs_data *data,
     }
   else
     {
-      grub_dprintf ("btrfs", "called rebuild_raid6(), NOT IMPLEMENTED\n");
+      rebuild_raid6 (buffers, nstripes, csize, parities_pos, buf, stripen);
     }
 
 cleanup:
@@ -891,8 +925,9 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
 	int is_raid56;
 	grub_uint64_t parities_pos = 0;
 
-	is_raid56 = !!(grub_le_to_cpu64 (chunk->type) &
-		       GRUB_BTRFS_CHUNK_TYPE_RAID5);
+        is_raid56 = !!(grub_le_to_cpu64 (chunk->type) &
+		       (GRUB_BTRFS_CHUNK_TYPE_RAID5|
+		        GRUB_BTRFS_CHUNK_TYPE_RAID6));
 
 	if (grub_le_to_cpu64 (chunk->size) <= off)
 	  {
@@ -1089,7 +1124,7 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
 					     csize, buf);
 		if (err != GRUB_ERR_NONE)
 		  err = raid56_read_retry (data, chunk, stripe_offset,
-					   stripen, csize, buf);
+					   stripen, csize, buf, parities_pos);
 	      }
 
 	    if (err == GRUB_ERR_NONE)
-- 
2.17.0


