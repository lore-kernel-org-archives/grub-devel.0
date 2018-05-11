Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fHDf9-0008GO-Pf
	for mharc-grub-devel@gnu.org; Fri, 11 May 2018 15:25:07 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38326)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1fHDf3-0007r6-Em
	for grub-devel@gnu.org; Fri, 11 May 2018 15:25:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1fHDez-0001tj-IW
	for grub-devel@gnu.org; Fri, 11 May 2018 15:25:01 -0400
Received: from mail-wm0-x244.google.com ([2a00:1450:400c:c09::244]:53442)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <kreijack@gmail.com>) id 1fHDez-0001tN-Bq
	for grub-devel@gnu.org; Fri, 11 May 2018 15:24:57 -0400
Received: by mail-wm0-x244.google.com with SMTP id a67-v6so4209941wmf.3
	for <grub-devel@gnu.org>; Fri, 11 May 2018 12:24:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=ZchvssVtPe2wR4wFDsEae6bh4MzL4ww0e8KFo7XUvho=;
	b=TDFD/KaiTux8yDK/wfSZ/9oMl4LeJxqCJrC1JARvfJ1zcXlX1UhEgMLrkduqdyS5oK
	lVG6b8CkHFqCj4yXRYXOWHQU4MVuwucPdAVentbh4Q914lcg7/NiVFFY+tdL4GsR7+Sa
	pAuAY9pUuCCtambcg97wnDSo9Rn0VnxZia+sJyNBp4tAq2ba7G628Jwg2qZ/KokrGlk/
	h/0wsnd0tohY0JSGYks/SbmndPxGK/qe7FoPgdkjBS4LR/gjK+O09CcHUjqZyuUq77kk
	bHRvs5RlWVrvPgrl4q3wjkjS9kYA0cRia4bnCtzXjPRnUUApyvHBVNo2+enaLWSTqp4a
	R2Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=ZchvssVtPe2wR4wFDsEae6bh4MzL4ww0e8KFo7XUvho=;
	b=IIloSm+Nv5kU8emnMKPvsw7c5BNpL/To0/2doMZfOag7BQ86rwki5S4byBPpNCzGEy
	Emh8M6PHMnZjXQPm1ZnEy7EyBu7FOfnTjkLR7WgBR/QrtIPvhZIPZwpSdfsNCvMyiX8K
	Vs6OwBVIvCkNPphNCDlPYuDQ76OO4gHIVI3FuI8zL7/43Ph38/DaXcwKG/NPd88EwH7/
	8UD2TnLyvo16AROss7j4SNIJ2Gd0XR213YfOXmASzGggKEkZrB1kF+V8pVwSP/S/Kh31
	d74Q4HlzGuG+eMe02CpZ75wk8C9yQ4Czp9ei7tKdROhmt02KOz5sX1FzxjigDMRAZpGm
	Cx4w==
X-Gm-Message-State: ALKqPwfsjXVyyeFDwKkxD/pqNoaIZoDwmpLzgB7hKDQ40oTJFgQkuoth
	uZPBUte/BpRWpH/T/KjweuW5SA==
X-Google-Smtp-Source: AB8JxZo1t5EFfkyGpHmJFFG/6eT+hbLIGN7tNBPrKJANQnDL4L7B013WQvlJIN3OWKXrDLIC1Jr30g==
X-Received: by 2002:a1c:4406:: with SMTP id r6-v6mr2460243wma.99.1526066696092;
	Fri, 11 May 2018 12:24:56 -0700 (PDT)
Received: from venice.bhome (94-38-18-100.adsl-ull.clienti.tiscali.it.
	[94.38.18.100]) by smtp.gmail.com with ESMTPSA id
	m134-v6sm3495664wmg.13.2018.05.11.12.24.55
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 11 May 2018 12:24:55 -0700 (PDT)
From: Goffredo Baroncelli <kreijack@gmail.com>
X-Google-Original-From: Goffredo Baroncelli <kreijack@inwind.it>
To: grub-devel@gnu.org
Cc: Goffredo Baroncelli <kreijack@inwind.it>
Subject: [PATCH 2/8] Add helper to check the btrfs header.
Date: Fri, 11 May 2018 21:24:40 +0200
Message-Id: <20180511192446.15942-3-kreijack@inwind.it>
X-Mailer: git-send-email 2.17.0
In-Reply-To: <20180511192446.15942-1-kreijack@inwind.it>
References: <20180511192446.15942-1-kreijack@inwind.it>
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
X-List-Received-Date: Fri, 11 May 2018 19:25:02 -0000

This helper was used in few places to help the debugging. As conservative
approach, in case of error it is only logged. This because I was unaware
if this could change something the error handling of the previous
code.

Signed-off-by: Goffredo Baroncelli <kreijack@inwind.it>
---
 grub-core/fs/btrfs.c | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
index 7e287d0ec..186864ac9 100644
--- a/grub-core/fs/btrfs.c
+++ b/grub-core/fs/btrfs.c
@@ -77,7 +77,8 @@ struct btrfs_header
 {
   grub_btrfs_checksum_t checksum;
   grub_btrfs_uuid_t uuid;
-  grub_uint8_t dummy[0x30];
+  grub_uint64_t bytenr;
+  grub_uint8_t dummy[0x28];
   grub_uint32_t nitems;
   grub_uint8_t level;
 } GRUB_PACKED;
@@ -286,6 +287,25 @@ free_iterator (struct grub_btrfs_leaf_descriptor *desc)
   grub_free (desc->data);
 }
 
+static grub_err_t
+check_btrfs_header (struct grub_btrfs_data *data, struct btrfs_header *header,
+                    grub_disk_addr_t addr)
+{
+  if (grub_le_to_cpu64 (header->bytenr) != addr)
+    {
+      grub_dprintf ("btrfs", "btrfs_header.bytenr is not equal node addr\n");
+      return grub_error (GRUB_ERR_BAD_FS,
+			 "header bytenr is not equal node addr");
+    }
+  if (grub_memcmp (data->sblock.uuid, header->uuid, sizeof(grub_btrfs_uuid_t)))
+    {
+      grub_dprintf ("btrfs", "btrfs_header.uuid doesn't match sblock uuid\n");
+      return grub_error (GRUB_ERR_BAD_FS,
+			 "header uuid doesn't match sblock uuid");
+    }
+  return GRUB_ERR_NONE;
+}
+
 static grub_err_t
 save_ref (struct grub_btrfs_leaf_descriptor *desc,
 	  grub_disk_addr_t addr, unsigned i, unsigned m, int l)
@@ -341,6 +361,7 @@ next (struct grub_btrfs_data *data,
 
       err = grub_btrfs_read_logical (data, grub_le_to_cpu64 (node.addr),
 				     &head, sizeof (head), 0);
+      check_btrfs_header (data, &head, grub_le_to_cpu64 (node.addr));
       if (err)
 	return -err;
 
@@ -402,6 +423,7 @@ lower_bound (struct grub_btrfs_data *data,
       /* FIXME: preread few nodes into buffer. */
       err = grub_btrfs_read_logical (data, addr, &head, sizeof (head),
 				     recursion_depth + 1);
+      check_btrfs_header (data, &head, addr);
       if (err)
 	return err;
       addr += sizeof (head);
-- 
2.17.0


