Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fPY8h-0004ET-5I
	for mharc-grub-devel@gnu.org; Sun, 03 Jun 2018 14:54:03 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35243)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1fPY8e-0004C7-OU
	for grub-devel@gnu.org; Sun, 03 Jun 2018 14:54:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1fPY8d-00005n-P1
	for grub-devel@gnu.org; Sun, 03 Jun 2018 14:54:00 -0400
Received: from mail-wm0-x244.google.com ([2a00:1450:400c:c09::244]:35619)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <kreijack@gmail.com>) id 1fPY8d-00005A-I5
	for grub-devel@gnu.org; Sun, 03 Jun 2018 14:53:59 -0400
Received: by mail-wm0-x244.google.com with SMTP id j15-v6so10705217wme.0
	for <grub-devel@gnu.org>; Sun, 03 Jun 2018 11:53:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=g4TvGwb8gFFEzBREygPGd/6KNeAzyU1PekE/D1yMNXo=;
	b=GizQuRBAMGXV0nHcGkT/NM8+1Lu4F7GunmOSXEASLWxrQb5kaNksJnesJzfpnDO/OP
	cTeB3QSXQ5pCSzPzP0dLqkoaKz6ddscrGau0fZloV9689UYpVJbWiRyPyB+ObxPBfxyM
	jZf4GFzEM73IBTtc3EO/YUTLjlSLgwNYE9UmW2sHKYI8Xex82GSplSBn035dS092wdkX
	Ff28vYyZnlIGZl+q1woXdglotHeoxp4ugiOPiUJWGsVNhse5Y990MYfAxnXsJ+QB/EvB
	L2SsewrU8tM2v8pjp2Q//UOObVwCG7/AeyUJgcMKiWVNXw8BOIsxahxpVaRP+bMbRiHa
	nKhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=g4TvGwb8gFFEzBREygPGd/6KNeAzyU1PekE/D1yMNXo=;
	b=cCnQBhrAF0r30Xaduk8hqFrNE9VQn+eQFpfVezeuN/vlrgfwQcYfG6WsZoK/+0vy/x
	5X/szX14aadDzjOyrhwnNa9BoKX71ZOl1tpOb4fl8abVIQ4fI32DHcPL+Fj8QhT+aHDI
	uUA/8f4Zwxt97ZQQfUUSnYBjtx0U+/J8eY+9hK0Vavfo/Rl1Puei2Tht7y+mzYBJnnoe
	8Sgqan24c5bUKOWDFFAAuA6E7T6fn6ikTWTZyEgvoQ7//N0lzts4D4paWdgV47snkWYJ
	DfuNHQS6jKPUzyxF4dd1cRHpYd7PJGJAXNE7yI8EJmqXa2iGS1w62GL4vKVrHQ41VJbO
	J5+g==
X-Gm-Message-State: ALKqPweG5WVK7JJAZIglAyoM7TERinJQ4f9xopYuGc6SPDDFMEUdcjY3
	PGXIc0XbrYCrF2YNHjf9ihDXIA==
X-Google-Smtp-Source: ADUXVKLsta7C+CdLCkTpgPlwwPCU1UePfBGNeXtbKfbc/gVje9c9PblkO1CNRRfAEQ1nYYLRbHW9Dw==
X-Received: by 2002:a1c:256:: with SMTP id 83-v6mr7988805wmc.41.1528052038242; 
	Sun, 03 Jun 2018 11:53:58 -0700 (PDT)
Received: from venice.bhome (84-223-211-96.adsl-wholesale.clienti.tiscali.it.
	[84.223.211.96]) by smtp.gmail.com with ESMTPSA id
	b124-v6sm1279940wmf.11.2018.06.03.11.53.57
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 03 Jun 2018 11:53:57 -0700 (PDT)
From: Goffredo Baroncelli <kreijack@gmail.com>
X-Google-Original-From: Goffredo Baroncelli <kreijack@inwind.it>
To: grub-devel@gnu.org
Cc: Goffredo Baroncelli <kreijack@inwind.it>
Subject: [PATCH 6/9] btrfs: Refactor the code that read from disk
Date: Sun,  3 Jun 2018 20:53:45 +0200
Message-Id: <20180603185348.1780-7-kreijack@inwind.it>
X-Mailer: git-send-email 2.17.1
In-Reply-To: <20180603185348.1780-1-kreijack@inwind.it>
References: <20180603185348.1780-1-kreijack@inwind.it>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::244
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
X-List-Received-Date: Sun, 03 Jun 2018 18:54:02 -0000

Move the code in charge to read the data from disk in a separate
function. This helps to separate the error handling logic (which depend by
the different raid profiles) from the read from disk logic.
Refactoring this code increases the general readability too.

This is a preparatory patch, to help the adding of the RAID 5/6 recovery
code.

Signed-off-by: Goffredo Baroncelli <kreijack@inwind.it>
---
 grub-core/fs/btrfs.c | 76 ++++++++++++++++++++++++++------------------
 1 file changed, 45 insertions(+), 31 deletions(-)

diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
index e2baed665..9cdbfe792 100644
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
@@ -881,36 +921,10 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
 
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
-		grub_dprintf ("btrfs", "stripe %" PRIxGRUB_UINT64_T
-			      " maps to 0x%" PRIxGRUB_UINT64_T "\n",
-			      stripen, stripe->offset);
-		grub_dprintf ("btrfs", "reading paddr 0x%" PRIxGRUB_UINT64_T
-			      "\n", paddr);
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
+		err = btrfs_read_from_chunk (data, chunk, stripen,
+					     stripe_offset,
+					     i,     /* redundancy */
+					     csize, buf);
 		if (!err)
 		  break;
 		grub_errno = GRUB_ERR_NONE;
-- 
2.17.1


