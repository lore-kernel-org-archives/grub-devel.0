Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fVKc8-0001BJ-9W
	for mharc-grub-devel@gnu.org; Tue, 19 Jun 2018 13:40:20 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48451)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1fVKc3-00016d-H4
	for grub-devel@gnu.org; Tue, 19 Jun 2018 13:40:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1fVKc2-0007cS-DJ
	for grub-devel@gnu.org; Tue, 19 Jun 2018 13:40:15 -0400
Received: from mail-wm0-x243.google.com ([2a00:1450:400c:c09::243]:53329)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <kreijack@gmail.com>) id 1fVKc1-0007bf-VH
	for grub-devel@gnu.org; Tue, 19 Jun 2018 13:40:14 -0400
Received: by mail-wm0-x243.google.com with SMTP id x6-v6so1717246wmc.3
	for <grub-devel@gnu.org>; Tue, 19 Jun 2018 10:40:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=pw23EmK7U4XDQQ40dTKPs/BIotqECQzgHRa2V5F6Oto=;
	b=Ra7Mu9VoLoP52g+L/sVuv0lCMLFTzEOEg9E5LV83wesEF+br8tRbr64JoLNXMQ+n2r
	A68fEEFP5qXi6h2XwvQH1OLKDrz7Lz2jAjdY5+5n0K31Ae8fcZkRXvoZd0krrsNYeCq8
	yiCsg0TkV93AYZ8N20rmnkiLvwSK8qHEQD+GpVL7SAemFzPt8/yX4w+6VySJoOE4h4MF
	YZhF0Vmx1mS5fH7JF2WuaRnX6I4PVVDIFbsbGQPgkIurC6AL4OgJlKTzU/hsMFTvgDFA
	vFLfWUa6jMYg9O9i8C+SFEIZxhbkTd8E3I6CrFbiNusUsXfg2GtKIqCelF5jwgaRf489
	8HmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=pw23EmK7U4XDQQ40dTKPs/BIotqECQzgHRa2V5F6Oto=;
	b=eQSN+NhSdcsb3s9RgVlmvbZb18mIYW7K/Rpxf2En5ACptPM9Hh32fqsXcDFQ5SmQX/
	S21dG9yTwdmIvmFrabPdzfRi+dnP/VBFWe3qYZi8PdvSdY03pDiBQ2Fo/zgMrFwI0XwC
	owDLPVJj+XUShkG/MhnC4O0EBShLw5FV/2S70pCPggdjle72PJ5bSZXpBfJYMdBOlxy0
	vMD1DBP461zvSp1EfUhKxLubSszeSSSpWbIC1tNUZ5DkpZ8+yCNNIG7TMBRCk22ZR9e8
	icqgJ9Nq85lUxrKtERdzNA1r3hWDv/8ITTARSe/IWrcSY3KpXtxD1l68bAaHbaA+oj9z
	lw+A==
X-Gm-Message-State: APt69E0i39Ikp4GdVbNZ7g2inlL8CaFhI5Gks1wvPVP68hKoJDjlf+Wu
	kmFahUgCtVwTPRipd/Tlb/mbSA==
X-Google-Smtp-Source: ADUXVKL+APy26dMRDe5sJHI/lqP869Z5Xx07FPSdeB57bE6Kcfe5HG0mSytIiQ/CtZoL1E4s1RG5Zw==
X-Received: by 2002:a1c:5e95:: with SMTP id
	s143-v6mr12398433wmb.19.1529430012728; 
	Tue, 19 Jun 2018 10:40:12 -0700 (PDT)
Received: from venice.bhome (84-223-210-152.adsl-wholesale.clienti.tiscali.it.
	[84.223.210.152]) by smtp.gmail.com with ESMTPSA id
	i4-v6sm291776wrq.28.2018.06.19.10.40.11
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 19 Jun 2018 10:40:12 -0700 (PDT)
From: Goffredo Baroncelli <kreijack@gmail.com>
X-Google-Original-From: Goffredo Baroncelli <kreijack@inwind.it>
To: grub-devel@gnu.org
Cc: Goffredo Baroncelli <kreijack@inwind.it>
Subject: [PATCH 6/9] btrfs: Refactor the code that read from disk
Date: Tue, 19 Jun 2018 19:39:53 +0200
Message-Id: <20180619173956.7356-7-kreijack@inwind.it>
X-Mailer: git-send-email 2.18.0.rc2
In-Reply-To: <20180619173956.7356-1-kreijack@inwind.it>
References: <20180619173956.7356-1-kreijack@inwind.it>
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
X-List-Received-Date: Tue, 19 Jun 2018 17:40:19 -0000

Move the code in charge to read the data from disk into a separate
function. This helps to separate the error handling logic (which depend on
the different raid profiles) from the read from disk logic.
Refactoring this code increases the general readability too.

This is a preparatory patch, to help the adding of the RAID 5/6 recovery
code.

Signed-off-by: Goffredo Baroncelli <kreijack@inwind.it>
---
 grub-core/fs/btrfs.c | 75 ++++++++++++++++++++++++++------------------
 1 file changed, 44 insertions(+), 31 deletions(-)

diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
index 15ed59151..fa5bf56e0 100644
--- a/grub-core/fs/btrfs.c
+++ b/grub-core/fs/btrfs.c
@@ -625,6 +625,46 @@ find_device (struct grub_btrfs_data *data, grub_uint64_t id)
   return ctx.dev_found;
 }
 
+static grub_err_t
+btrfs_read_from_chunk (struct grub_btrfs_data *data,
+		       struct grub_btrfs_chunk_item *chunk,
+		       grub_uint64_t stripen, grub_uint64_t stripe_offset,
+		       int redundancy, grub_uint64_t csize,
+		       void *buf)
+{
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
+		  " maps to 0x%" PRIxGRUB_UINT64_T
+		  ". Reading paddr 0x%" PRIxGRUB_UINT64_T "\n",
+		  stripen, stripe->offset, paddr);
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
@@ -638,7 +678,6 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
       grub_err_t err = 0;
       struct grub_btrfs_key key_out;
       int challoc = 0;
-      grub_device_t dev;
       struct grub_btrfs_key key_in;
       grub_size_t chsize;
       grub_disk_addr_t chaddr;
@@ -881,36 +920,10 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
 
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
2.18.0.rc2


