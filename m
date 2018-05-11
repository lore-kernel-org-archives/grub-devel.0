Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fHDfB-0008Ki-0t
	for mharc-grub-devel@gnu.org; Fri, 11 May 2018 15:25:09 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38390)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1fHDf7-00088y-Tt
	for grub-devel@gnu.org; Fri, 11 May 2018 15:25:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1fHDf6-0001x3-QK
	for grub-devel@gnu.org; Fri, 11 May 2018 15:25:05 -0400
Received: from mail-wr0-x241.google.com ([2a00:1450:400c:c0c::241]:46786)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <kreijack@gmail.com>) id 1fHDf6-0001wp-Js
	for grub-devel@gnu.org; Fri, 11 May 2018 15:25:04 -0400
Received: by mail-wr0-x241.google.com with SMTP id a12-v6so6321301wrn.13
	for <grub-devel@gnu.org>; Fri, 11 May 2018 12:25:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=7tFmHQ3cMg9l8FpS5JmUU5YnRlSnrEubPFbOJqMyjtk=;
	b=gJqUAbZqZXJ7fbRZsD5e7AcMPLoaaeATYt2uqUGWvDtTCMHDP2Up1wTulKiTIm861f
	Agg+4nxJRBwu9kKOud0nRHaAfaSkI4cz6J6kWwmu4nUJBiBF39Q9CgmHAmguEqMVnlL9
	51t7B2SPDycZGcGXIZ1JOmmeUBNEMiAq0EjZ4R9n3yzXnkRitb2VvS8IvJl9hKHzVMnP
	SMcAuHzHyHHOc56Tr8RPoqk38GtAP9Hx5+jKPRAcl325MNyZiMRuyGN+b+7jqXg+ZfY6
	fn8DR/NK4BlXo7qfcuY2dENT33HEqktGj0mYBY8IcPDZkT13zLsOt/QIntM3Si/CSa2m
	nHiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=7tFmHQ3cMg9l8FpS5JmUU5YnRlSnrEubPFbOJqMyjtk=;
	b=M0XIJ+kyWrOq4vAsffU+FmQzs2eRMwQqlWAlQCKLIdOIxGF0MnKRSDXpF/+CzWVIwZ
	TwWNEyucMltK7iVKJF7I7XkLgaDs0AtdWWOfgPcEfRfjNyNsn50/lA2n0g2sDOenlCz1
	AFjS6Bg2q3NZ7xDp+0FWQ6RV25EJAooWPfo7cJdd39jYhIk33EF4TdDeRcJb5UF0b2ZB
	0QyBvF07FkxNxjVk/iQXuQrKVBXcYNTMzd/f7ELwKNwyrM5ocHuxBg6slN2xaJSR4NQm
	OHjiW3+WgALR70XSTAIxtYeiCiXuMtT9ScORF57mw2Np9ZC3qPEe8qI2KXUyI0mZcgJz
	CJMQ==
X-Gm-Message-State: ALKqPweliSG7Ris7GRCLnWKA8541JfcavW3dbqYM5RJ5fLKFQL6Q6Ui1
	qv8HPoMbztx87s+Z0r8wqsqHcQ==
X-Google-Smtp-Source: AB8JxZqRzM6egvF3k+YnkvHl+7/v9hHRmWFbm0pYoUiiaW80pm5Qa8LmU6Y+Fq+EL/Q2PMK4qJQdww==
X-Received: by 2002:adf:8248:: with SMTP id 66-v6mr205041wrb.127.1526066703373;
	Fri, 11 May 2018 12:25:03 -0700 (PDT)
Received: from venice.bhome (94-38-18-100.adsl-ull.clienti.tiscali.it.
	[94.38.18.100]) by smtp.gmail.com with ESMTPSA id
	m134-v6sm3495664wmg.13.2018.05.11.12.25.02
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 11 May 2018 12:25:02 -0700 (PDT)
From: Goffredo Baroncelli <kreijack@gmail.com>
X-Google-Original-From: Goffredo Baroncelli <kreijack@inwind.it>
To: grub-devel@gnu.org
Cc: Goffredo Baroncelli <kreijack@inwind.it>
Subject: [PATCH 8/8] Add raid6 recovery for a btrfs filesystem.
Date: Fri, 11 May 2018 21:24:46 +0200
Message-Id: <20180511192446.15942-9-kreijack@inwind.it>
X-Mailer: git-send-email 2.17.0
In-Reply-To: <20180511192446.15942-1-kreijack@inwind.it>
References: <20180511192446.15942-1-kreijack@inwind.it>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c0c::241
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
X-List-Received-Date: Fri, 11 May 2018 19:25:07 -0000

Add the raid6 recovery, in order to use a raid6 filesystem even if some
disks (up to two) are missing.
This code use the old md raid6 code already present in grub.

Signed-off-by: Goffredo Baroncelli <kreijack@inwind.it>
---
 grub-core/fs/btrfs.c | 43 +++++++++++++++++++++++++++++++++++++++----
 1 file changed, 39 insertions(+), 4 deletions(-)

diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
index 8d72607d1..07e9db910 100644
--- a/grub-core/fs/btrfs.c
+++ b/grub-core/fs/btrfs.c
@@ -30,6 +30,7 @@
 #include <grub/i18n.h>
 #include <grub/btrfs.h>
 #include <grub/crypto.h>
+#include <grub/diskfilter.h>
 
 GRUB_MOD_LICENSE ("GPLv3+");
 
@@ -696,11 +697,36 @@ rebuild_raid5 (struct raid56_buffer *buffers, grub_uint64_t nstripes,
                        csize);
 }
 
+static grub_err_t
+raid_recover_read_raid56_buffer (void *data, int disk_nr, grub_uint64_t addr,
+                                 void *dest, grub_size_t size)
+{
+    struct raid56_buffer *buffers = data;
+
+    (void)addr;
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
+  grub_raid6_recover_generic (buffers, nstripes, stripen, parities_pos,
+                              dest, 0, csize,
+                              raid_recover_read_raid56_buffer, 0);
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
@@ -782,6 +808,15 @@ raid56_read_retry (struct grub_btrfs_data *data,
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
@@ -798,7 +833,7 @@ raid56_read_retry (struct grub_btrfs_data *data,
     }
   else
     {
-      grub_dprintf ("btrfs", "called rebuild_raid6(), NOT IMPLEMENTED\n");
+      rebuild_raid6 (buffers, nstripes, csize, parities_pos, buf, stripen);
     }
 
 cleanup:
@@ -895,7 +930,7 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
 	grub_uint64_t parities_pos = 0;
 
         is_raid56 = !!(grub_le_to_cpu64 (chunk->type) &
-		    GRUB_BTRFS_CHUNK_TYPE_RAID5);
+		    (GRUB_BTRFS_CHUNK_TYPE_RAID5|GRUB_BTRFS_CHUNK_TYPE_RAID6));
 
 	if (grub_le_to_cpu64 (chunk->size) <= off)
 	  {
@@ -1084,7 +1119,7 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
 					     csize, buf);
 		if (err != GRUB_ERR_NONE)
 		  err = raid56_read_retry (data, chunk, stripe_offset,
-					   stripen, csize, buf);
+					   stripen, csize, buf, parities_pos);
 	      }
 
 	    if (err == GRUB_ERR_NONE)
-- 
2.17.0


