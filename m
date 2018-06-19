Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fVKc8-0001C9-Vp
	for mharc-grub-devel@gnu.org; Tue, 19 Jun 2018 13:40:21 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48507)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1fVKc7-0001AW-BQ
	for grub-devel@gnu.org; Tue, 19 Jun 2018 13:40:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1fVKc6-0007eN-98
	for grub-devel@gnu.org; Tue, 19 Jun 2018 13:40:19 -0400
Received: from mail-wr0-x242.google.com ([2a00:1450:400c:c0c::242]:45618)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <kreijack@gmail.com>) id 1fVKc6-0007dl-1Z
	for grub-devel@gnu.org; Tue, 19 Jun 2018 13:40:18 -0400
Received: by mail-wr0-x242.google.com with SMTP id o12-v6so485563wrm.12
	for <grub-devel@gnu.org>; Tue, 19 Jun 2018 10:40:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=mU8yNR+/nj2WaKTrsNJrTKlh0XpbkgqAqWWIsuXA8oM=;
	b=RjeaLCeze/sUmvZatzsX7XgJvjy+ZkoDqE6AttIgEgOrvj/yK9KLPRhONjWUn7e08t
	yrxcRTm3OtRXoQHFLgHqdW/QtYy9+m3gqUi0kpJuqopZbp9hKaviyRVSQP4zMbIFovwV
	8blTDT7hP1MR3SC0T2l4dYzfASEVhYYc+tc4hH0fzFJLc9w5GcekU74wo77h/l5jBwTN
	4bwKKipfQfWJI7DBNv1oGnl2MraSPqdnhnHVlWHdUT1KwinGBihk6DAdRtNsqlRm/LI9
	b5WT4qvMNKxxme54TVNElCMZ+CM9ZGAQAZYVGK4ltt8+zr7W/5EqwMmIiefqxLgFfjWR
	eKnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=mU8yNR+/nj2WaKTrsNJrTKlh0XpbkgqAqWWIsuXA8oM=;
	b=OSFeumaAK/mJnlJc8QdsbIaSnGghNyiN/WCu9cjFau+sVmTFszLLBUt2D/vkgtmrgI
	K14rDu1ijRPG54Nu84z+wpbOGBX9PQBabXcxDtBCq3tuATgk01+gbDhvj83PLPMj8HXb
	JX5NAmr6b/kpBaWrIFqi7UxyiFi0wwqQpcxhENMMssxTeo6HSJgXu5kfs2OxL0e7/HFi
	wkZaCSh+Yj9auJJ8cfvghVU1kcKQFfstLeCP9wtSugY8WBE52R3+tzwn68rrB12UxV/B
	PQrjNy9zWjwrGznuO2wjdnkgB+FW0BP9mFgPlafkerkjUcds/ZhKS5s7cTkRIJAfiH6j
	LT1A==
X-Gm-Message-State: APt69E0Tv8rWDLMy6RJkd/Bg0IFHjxhuGk4+dW4/Yb/wb9AilhgVEcYz
	6Bd6XHZfuEP0xdSat8z7KGYztg==
X-Google-Smtp-Source: ADUXVKK6UECbcmIb9EkNZtjJoOMIad+LtvA9KaS3Ov/HtXCpKVT7kzdBx9xbpT+AVw94QTskyX5Kgw==
X-Received: by 2002:a5d:44ca:: with SMTP id
	z10-v6mr15666590wrr.210.1529430016778; 
	Tue, 19 Jun 2018 10:40:16 -0700 (PDT)
Received: from venice.bhome (84-223-210-152.adsl-wholesale.clienti.tiscali.it.
	[84.223.210.152]) by smtp.gmail.com with ESMTPSA id
	i4-v6sm291776wrq.28.2018.06.19.10.40.15
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 19 Jun 2018 10:40:16 -0700 (PDT)
From: Goffredo Baroncelli <kreijack@gmail.com>
X-Google-Original-From: Goffredo Baroncelli <kreijack@inwind.it>
To: grub-devel@gnu.org
Cc: Goffredo Baroncelli <kreijack@inwind.it>
Subject: [PATCH 9/9] btrfs: Add RAID 6 recovery for a btrfs filesystem.
Date: Tue, 19 Jun 2018 19:39:56 +0200
Message-Id: <20180619173956.7356-10-kreijack@inwind.it>
X-Mailer: git-send-email 2.18.0.rc2
In-Reply-To: <20180619173956.7356-1-kreijack@inwind.it>
References: <20180619173956.7356-1-kreijack@inwind.it>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c0c::242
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
X-List-Received-Date: Tue, 19 Jun 2018 17:40:20 -0000

Add the RAID 6 recovery, in order to use a RAID 6 filesystem even if some
disks (up to two) are missing. This code use the md RAID 6 code already
present in grub.

Signed-off-by: Goffredo Baroncelli <kreijack@inwind.it>
---
 grub-core/fs/btrfs.c | 51 ++++++++++++++++++++++++++++++++++++++------
 1 file changed, 45 insertions(+), 6 deletions(-)

diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
index 7f01e447a..13777c868 100644
--- a/grub-core/fs/btrfs.c
+++ b/grub-core/fs/btrfs.c
@@ -30,6 +30,7 @@
 #include <grub/i18n.h>
 #include <grub/btrfs.h>
 #include <grub/crypto.h>
+#include <grub/diskfilter.h>
 
 GRUB_MOD_LICENSE ("GPLv3+");
 
@@ -705,11 +706,36 @@ rebuild_raid5 (char *dest, struct raid56_buffer *buffers,
     }
 }
 
+static grub_err_t
+raid6_recover_read_buffer (void *data, int disk_nr,
+			   grub_uint64_t addr __attribute__ ((unused)),
+			   void *dest, grub_size_t size)
+{
+    struct raid56_buffer *buffers = data;
+
+    if (!buffers[disk_nr].data_is_valid)
+	return grub_errno = GRUB_ERR_READ_ERROR;
+
+    grub_memcpy(dest, buffers[disk_nr].buf, size);
+
+    return grub_errno = GRUB_ERR_NONE;
+}
+
+static void
+rebuild_raid6 (struct raid56_buffer *buffers, grub_uint64_t nstripes,
+               grub_uint64_t csize, grub_uint64_t parities_pos, void *dest,
+               grub_uint64_t stripen)
+
+{
+  grub_raid6_recover_gen (buffers, nstripes, stripen, parities_pos,
+                          dest, 0, csize, 0, raid6_recover_read_buffer);
+}
+
 static grub_err_t
 raid56_read_retry (struct grub_btrfs_data *data,
 		   struct grub_btrfs_chunk_item *chunk,
-		   grub_uint64_t stripe_offset,
-		   grub_uint64_t csize, void *buf)
+		   grub_uint64_t stripe_offset, grub_uint64_t stripen,
+		   grub_uint64_t csize, void *buf, grub_uint64_t parities_pos)
 {
   struct raid56_buffer *buffers = NULL;
   grub_uint64_t nstripes = grub_le_to_cpu16 (chunk->nstripes);
@@ -788,6 +814,15 @@ raid56_read_retry (struct grub_btrfs_data *data,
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
@@ -800,7 +835,7 @@ raid56_read_retry (struct grub_btrfs_data *data,
   if (chunk_type & GRUB_BTRFS_CHUNK_TYPE_RAID5)
     rebuild_raid5 (buf, buffers, nstripes, csize);
   else
-    grub_dprintf ("btrfs", "called rebuild_raid6(), NOT IMPLEMENTED\n");
+    rebuild_raid6 (buffers, nstripes, csize, parities_pos, buf, stripen);
 
  cleanup:
   if (buffers)
@@ -892,9 +927,11 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
 	unsigned redundancy = 1;
 	unsigned i, j;
 	int is_raid56;
+	grub_uint64_t parities_pos = 0;
 
-	is_raid56 = !!(grub_le_to_cpu64 (chunk->type) &
-		       GRUB_BTRFS_CHUNK_TYPE_RAID5);
+        is_raid56 = !!(grub_le_to_cpu64 (chunk->type) &
+		       (GRUB_BTRFS_CHUNK_TYPE_RAID5 |
+		        GRUB_BTRFS_CHUNK_TYPE_RAID6));
 
 	if (grub_le_to_cpu64 (chunk->size) <= off)
 	  {
@@ -1039,6 +1076,8 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
 	       * 2 for A3....). The math is performed modulo number of disks.
 	       */
 	      grub_divmod64 (high + stripen, nstripes, &stripen);
+	      grub_divmod64 (high + nstripes - nparities, nstripes,
+			     &parities_pos);
 
 	      stripe_offset = low + chunk_stripe_length * high;
 	      csize = chunk_stripe_length - low;
@@ -1093,7 +1132,7 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
 		grub_errno = GRUB_ERR_NONE;
 		if (err != GRUB_ERR_NONE)
 		  err = raid56_read_retry (data, chunk, stripe_offset,
-					   csize, buf);
+					   stripen, csize, buf, parities_pos);
 	      }
 	    if (err == GRUB_ERR_NONE)
 	      break;
-- 
2.18.0.rc2


