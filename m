Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fHDf8-00089Q-17
	for mharc-grub-devel@gnu.org; Fri, 11 May 2018 15:25:06 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38352)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1fHDf4-0007ua-CA
	for grub-devel@gnu.org; Fri, 11 May 2018 15:25:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1fHDf3-0001vF-6I
	for grub-devel@gnu.org; Fri, 11 May 2018 15:25:02 -0400
Received: from mail-wm0-x243.google.com ([2a00:1450:400c:c09::243]:35750)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <kreijack@gmail.com>) id 1fHDf2-0001v2-Sl
	for grub-devel@gnu.org; Fri, 11 May 2018 15:25:01 -0400
Received: by mail-wm0-x243.google.com with SMTP id o78-v6so5075546wmg.0
	for <grub-devel@gnu.org>; Fri, 11 May 2018 12:25:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=7EBQVKm64DusnBtGY6dTsQyK2aaCkuIH2zu9ezYPtbI=;
	b=Q9D/6WNErVk9VeqMk6yNswfQZXlxgKkScRUH9abzidVopVYEbRQFcN+wxenpe64Nwv
	c5G60phorzBC5hno5vtRhCbs3jSc4sofcq+AsD2fU5tjqyeqB3ap8Ks7hIjDFGcHs7zu
	AT8zM6NVrdGKKWD6MDSbqvd85TsFv1B3Y6nHYbekZhJSjtH7w0r4UE+1JO5ncTTndkjR
	M93Jerwq4AoQBhnskyu9Lx2PXB5UpjHTBd9R7lmJxNbywcJ7DFjicjEYY66zx701KFpG
	7kOM+tpCOm24lH0FZRDwQvfyKii2iwA2QUXFxtmIW/i+/HGstI0H/KI1VBOLG3JY/YzB
	B35A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=7EBQVKm64DusnBtGY6dTsQyK2aaCkuIH2zu9ezYPtbI=;
	b=trG3va1NwTdbbFoCSGjNUfuhkDb6WpYi0c5Sk4Bd/wTbIv6sH9Q6U6aAv2hEhR1Rgr
	AqCblB1DurlbkkSPt5CyIATelKk2b2K6MzgCtICNNZr8ROOulFzFuyYsvn3awCt55kSB
	nh3ZOL6huOlTWujBYoZV5/zic37rt1af+coN2B1AM7BotLjVe/hr6qCbsPfpzYgqxRqv
	EalhWjBzyAWlI5YIHd0EGv44AQnVJdPpx5A5lTG2uH0qj4QMxgp4TL8BM6IObrvwwKMO
	5X2hekmP0kJE0be2ecEVqLFxqopEx77JOixkaRi8sMk012QsD+SVlTKz7VVt2wD5zAck
	jcdg==
X-Gm-Message-State: ALKqPweVmJL7LPvNN3K0a4MM1T3C9X8O6SrMVR8AR/cDSl6qk6Tt6VBu
	N2TQEWAvpIdfeE0YJJslzAJw2w==
X-Google-Smtp-Source: AB8JxZoZoiXzrHh1Aq3/4SqfX/lr/QzbfNWXZNXVa5CxBW14POv4ldbzVwGVfWQOAM6tx5Ph6+KONQ==
X-Received: by 2002:a1c:d53:: with SMTP id 80-v6mr2876107wmn.138.1526066699618;
	Fri, 11 May 2018 12:24:59 -0700 (PDT)
Received: from venice.bhome (94-38-18-100.adsl-ull.clienti.tiscali.it.
	[94.38.18.100]) by smtp.gmail.com with ESMTPSA id
	m134-v6sm3495664wmg.13.2018.05.11.12.24.58
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 11 May 2018 12:24:59 -0700 (PDT)
From: Goffredo Baroncelli <kreijack@gmail.com>
X-Google-Original-From: Goffredo Baroncelli <kreijack@inwind.it>
To: grub-devel@gnu.org
Cc: Goffredo Baroncelli <kreijack@inwind.it>
Subject: [PATCH 5/8] Refactor the code that read from disk
Date: Fri, 11 May 2018 21:24:43 +0200
Message-Id: <20180511192446.15942-6-kreijack@inwind.it>
X-Mailer: git-send-email 2.17.0
In-Reply-To: <20180511192446.15942-1-kreijack@inwind.it>
References: <20180511192446.15942-1-kreijack@inwind.it>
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
X-List-Received-Date: Fri, 11 May 2018 19:25:03 -0000

This is a preparatory patch, to help the adding of the raid5/6 recovery code.
In case of availability of all disks, this code is good for all the RAID
profiles. However in case of failure, the error handling is quite different.
Refactoring this code increases the general readability.

Signed-off-by: Goffredo Baroncelli <kreijack@inwind.it>
---
 grub-core/fs/btrfs.c | 106 +++++++++++++++++++++++++------------------
 1 file changed, 61 insertions(+), 45 deletions(-)

diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
index 32c4382e5..fc4198e39 100644
--- a/grub-core/fs/btrfs.c
+++ b/grub-core/fs/btrfs.c
@@ -625,6 +625,47 @@ find_device (struct grub_btrfs_data *data, grub_uint64_t id)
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
@@ -638,7 +679,6 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
       grub_err_t err = 0;
       struct grub_btrfs_key key_out;
       int challoc = 0;
-      grub_device_t dev;
       struct grub_btrfs_key key_in;
       grub_size_t chsize;
       grub_disk_addr_t chaddr;
@@ -858,53 +898,29 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
 
 	for (j = 0; j < 2; j++)
 	  {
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
 	    for (i = 0; i < redundancy; i++)
 	      {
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
+		err = btrfs_read_from_chunk (data, chunk, stripen,
+					     stripe_offset,
+					     i,     /* redundancy */
+					     csize, buf);
+		if (err == GRUB_ERR_NONE)
+		    break;
 	      }
-	    if (i != redundancy)
-	      break;
+	    if (err == GRUB_ERR_NONE)
+		break;
 	  }
 	if (err)
 	  return grub_errno = err;
-- 
2.17.0


