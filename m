Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fB3Nk-00021S-22
	for mharc-grub-devel@gnu.org; Tue, 24 Apr 2018 15:13:40 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54134)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1fB3Ng-0001yY-Vg
	for grub-devel@gnu.org; Tue, 24 Apr 2018 15:13:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1fB3Nf-0005tf-NR
	for grub-devel@gnu.org; Tue, 24 Apr 2018 15:13:36 -0400
Received: from mail-wr0-x243.google.com ([2a00:1450:400c:c0c::243]:34716)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <kreijack@gmail.com>) id 1fB3Nf-0005tD-Dv
	for grub-devel@gnu.org; Tue, 24 Apr 2018 15:13:35 -0400
Received: by mail-wr0-x243.google.com with SMTP id p18-v6so31828841wrm.1
	for <grub-devel@gnu.org>; Tue, 24 Apr 2018 12:13:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=NbIao54A7GyYtXUiFRTCvlDy0FUShEjkaHxpDtKI1y8=;
	b=nOvhblKIKPHDMgaNfKNqVOWmpaTq6KVHylBxzZK/ukIiL4cQWfo2OSyrucp0LJbGGr
	DQjdzq671N+yKW95WsLUAvXPNNcvAj7ItjBsWsz/46UTMbk8kfNDary6M0QM0VQzXd+q
	2ALfhysDDQHsQHmNMy+8C/cMJKOOY4VS7AeoOzSvoIK8Y6F11PcGzh+eBD9UqnSZnqTY
	ccPH2s1hQEK3V4pfX3KNGOmbw8kZ+Wnw5AmIeKV4wB7eNlTc0N4kAO2BsorvZkQEUpFb
	1Zg1us0ykRWdKi8OU6KvPL2V0mn/La6MdNRziV4Ta6/MrgnbT9iCr6T8z7nmi0tZOYwY
	HSuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=NbIao54A7GyYtXUiFRTCvlDy0FUShEjkaHxpDtKI1y8=;
	b=TD+ZDfODCxB+gvlVeexp+tAS2VST1xZIawGv9D5iqIOZsm3ZUfHhoKigWPbjiVYxJE
	8u1SjUl+6qi2RaztadeJabU6qWn9CAhAWHlbwl47hQzIJgoLHUgmG7i8lzz1ivt9G6DZ
	mi0P0PUizlTDeJtYGPKhlZxWF+3XNZh58Id0+gaGmgH21blvXAtgj2aDGiKUkDn8TWXN
	fMVBoFGFVusuLxznjE9z9i5L0yzorTziqsytcrkr74n2/7SlVkHFz8BDImN7UY95VZbu
	NcMEdfbqvEIn9+s277U/rVJX18U7O8o8+GUe4wVqXLEN7ImSI98umYwczo3XEBjdlWwl
	R9hQ==
X-Gm-Message-State: ALQs6tDnIAM00p8SRj4BgLk/Zb9GvTFS4WjMMPQnpTC7NvavW52Si9QA
	GzKvv3TZ2RdDc5FppjiwOUJsGA==
X-Google-Smtp-Source: AIpwx49KW1P5oe0OqLQ2eq52pOXo46WJbHmcDZB4I0jf7Ckmnl2spH6Q8XmUkml8qSPlfJRGzYn+Wg==
X-Received: by 2002:adf:a690:: with SMTP id
	t16-v6mr21324779wrc.1.1524597214199; 
	Tue, 24 Apr 2018 12:13:34 -0700 (PDT)
Received: from venice.bhome (94-38-18-113.adsl-ull.clienti.tiscali.it.
	[94.38.18.113]) by smtp.gmail.com with ESMTPSA id
	w186sm11049733wmw.27.2018.04.24.12.13.30
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 24 Apr 2018 12:13:33 -0700 (PDT)
From: Goffredo Baroncelli <kreijack@gmail.com>
X-Google-Original-From: Goffredo Baroncelli <kreijack@inwind.it>
To: grub-devel@gnu.org
Cc: Goffredo Baroncelli <kreijack@inwind.it>
Subject: [PATCH 5/7] Refactor the code of read from disk
Date: Tue, 24 Apr 2018 21:13:14 +0200
Message-Id: <20180424191316.11031-6-kreijack@inwind.it>
X-Mailer: git-send-email 2.17.0
In-Reply-To: <20180424191316.11031-1-kreijack@inwind.it>
References: <20180424191316.11031-1-kreijack@inwind.it>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c0c::243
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
X-List-Received-Date: Tue, 24 Apr 2018 19:13:38 -0000

This is a preparatory patch, to help the adding of the raid5/6 recovery code

Signed-off-by: Goffredo Baroncelli <kreijack@inwind.it>
---
 grub-core/fs/btrfs.c | 111 ++++++++++++++++++++++++-------------------
 1 file changed, 62 insertions(+), 49 deletions(-)

diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
index d6c3adbe4..697322125 100644
--- a/grub-core/fs/btrfs.c
+++ b/grub-core/fs/btrfs.c
@@ -623,6 +623,47 @@ find_device (struct grub_btrfs_data *data, grub_uint64_t id)
   return ctx.dev_found;
 }
 
+static grub_err_t
+btrfs_read_from_chunk (struct grub_btrfs_data *data,
+		       struct grub_btrfs_chunk_item *chunk,
+		       grub_uint64_t stripen, grub_uint64_t stripe_offset,
+		       int redundancy, grub_uint64_t csize,
+		       void *buf)
+{
+
+    struct grub_btrfs_chunk_stripe *stripe;
+    grub_disk_addr_t paddr;
+    grub_device_t dev;
+    grub_err_t err;
+
+    stripe = (struct grub_btrfs_chunk_stripe *) (chunk + 1);
+    /* Right now the redundancy handling is easy.
+       With RAID5-like it will be more difficult.  */
+    stripe += stripen + redundancy;
+
+    paddr = grub_le_to_cpu64 (stripe->offset) + stripe_offset;
+
+    grub_dprintf ("btrfs", "stripe %" PRIxGRUB_UINT64_T
+		  " maps to 0x%" PRIxGRUB_UINT64_T "\n",
+		  stripen, stripe->offset);
+    grub_dprintf ("btrfs", "reading paddr 0x%" PRIxGRUB_UINT64_T "\n", paddr);
+
+    dev = find_device (data, stripe->device_id);
+    if (!dev)
+      {
+	grub_dprintf ("btrfs",
+		      "couldn't find a necessary member device "
+		      "of multi-device filesystem\n");
+	grub_errno = GRUB_ERR_NONE;
+	return GRUB_ERR_READ_ERROR;
+      }
+
+    err = grub_disk_read (dev->disk, paddr >> GRUB_DISK_SECTOR_BITS,
+			  paddr & (GRUB_DISK_SECTOR_SIZE - 1),
+			  csize, buf);
+    return err;
+}
+
 static grub_err_t
 grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
 			 void *buf, grub_size_t size, int recursion_depth)
@@ -636,7 +677,6 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
       grub_err_t err = 0;
       struct grub_btrfs_key key_out;
       int challoc = 0;
-      grub_device_t dev;
       struct grub_btrfs_key key_in;
       grub_size_t chsize;
       grub_disk_addr_t chaddr;
@@ -825,55 +865,28 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
 	if (csize > (grub_uint64_t) size)
 	  csize = size;
 
-	for (j = 0; j < 2; j++)
+	err = GRUB_ERR_NONE + 1;
+
+	for (j = 0; j < 2 && err != GRUB_ERR_NONE; j++)
 	  {
-	    for (i = 0; i < redundancy; i++)
-	      {
-		struct grub_btrfs_chunk_stripe *stripe;
-		grub_disk_addr_t paddr;
-
-		stripe = (struct grub_btrfs_chunk_stripe *) (chunk + 1);
-		/* Right now the redundancy handling is easy.
-		   With RAID5-like it will be more difficult.  */
-		stripe += stripen + i;
-
-		paddr = grub_le_to_cpu64 (stripe->offset) + stripe_offset;
-
-		grub_dprintf ("btrfs", "chunk 0x%" PRIxGRUB_UINT64_T
-			      "+0x%" PRIxGRUB_UINT64_T
-			      " (%d stripes (%d substripes) of %"
-			      PRIxGRUB_UINT64_T ") stripe %" PRIxGRUB_UINT64_T
-			      " maps to 0x%" PRIxGRUB_UINT64_T "\n",
-			      grub_le_to_cpu64 (key->offset),
-			      grub_le_to_cpu64 (chunk->size),
-			      grub_le_to_cpu16 (chunk->nstripes),
-			      grub_le_to_cpu16 (chunk->nsubstripes),
-			      grub_le_to_cpu64 (chunk->stripe_length),
-			      stripen, stripe->offset);
-		grub_dprintf ("btrfs", "reading paddr 0x%" PRIxGRUB_UINT64_T
-			      " for laddr 0x%" PRIxGRUB_UINT64_T "\n", paddr,
-			      addr);
-
-		dev = find_device (data, stripe->device_id);
-		if (!dev)
-		  {
-		    grub_dprintf ("btrfs",
-				  "couldn't find a necessary member device "
-				  "of multi-device filesystem\n");
-		    err = grub_errno;
-		    grub_errno = GRUB_ERR_NONE;
-		    continue;
-		  }
-
-		err = grub_disk_read (dev->disk, paddr >> GRUB_DISK_SECTOR_BITS,
-				      paddr & (GRUB_DISK_SECTOR_SIZE - 1),
-				      csize, buf);
-		if (!err)
-		  break;
-		grub_errno = GRUB_ERR_NONE;
-	      }
-	    if (i != redundancy)
-	      break;
+	    grub_dprintf ("btrfs", "chunk 0x%" PRIxGRUB_UINT64_T
+			  "+0x%" PRIxGRUB_UINT64_T
+			  " (%d stripes (%d substripes) of %"
+			  PRIxGRUB_UINT64_T ") \n",
+			  grub_le_to_cpu64 (key->offset),
+			  grub_le_to_cpu64 (chunk->size),
+			  grub_le_to_cpu16 (chunk->nstripes),
+			  grub_le_to_cpu16 (chunk->nsubstripes),
+			  grub_le_to_cpu64 (chunk->stripe_length));
+	    grub_dprintf ("btrfs", "reading laddr 0x%" PRIxGRUB_UINT64_T "\n",
+			  addr);
+
+	    err = GRUB_ERR_NONE + 1;
+	    for (i = 0; i < redundancy && err != GRUB_ERR_NONE; i++)
+		 err = btrfs_read_from_chunk (data, chunk, stripen,
+					      stripe_offset,
+					      i,     /* redundancy */
+					      csize, buf);
 	  }
 	if (err)
 	  return grub_errno = err;
-- 
2.17.0


