Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fJ1TX-00009V-Ha
	for mharc-grub-devel@gnu.org; Wed, 16 May 2018 14:48:35 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52459)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1fJ1TT-00007g-SD
	for grub-devel@gnu.org; Wed, 16 May 2018 14:48:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1fJ1TR-0006tq-0P
	for grub-devel@gnu.org; Wed, 16 May 2018 14:48:31 -0400
Received: from mail-wm0-x22d.google.com ([2a00:1450:400c:c09::22d]:55979)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <kreijack@gmail.com>) id 1fJ1TQ-0006td-QD
	for grub-devel@gnu.org; Wed, 16 May 2018 14:48:28 -0400
Received: by mail-wm0-x22d.google.com with SMTP id a8-v6so3827178wmg.5
	for <grub-devel@gnu.org>; Wed, 16 May 2018 11:48:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=ewT8Ey4tji+JkDqF+htVaMNIFRp1TJ0tf1AkyOVp9oA=;
	b=YU7re5DaM//J1RZfZtHIeTO+cmu6+gfIQNl/oSKLrw9xOIuqhnzxSbrX3Dd4MiIAPv
	jxvF4dPzGlfVfrjRip4lWbNqjtPlsnlXd1bARFYwfkyP2bS+D7Zr4mRG6WhxO4d0wMTN
	HUC8ztpY4csXYRjhroM3aY/IMiZSEO6yT5W3T+ntA3fTNxDgALVESjX6Xdy7jVwIt7y5
	pCiWHdV8kJCM/l9iCGTCMJla1aj4ADBCk9rwqZvkPfmENZTr5l+EXhW8a1l4+ybKWEN0
	43AZfLYKOPDeios6IC8F1aTYsSvHQVDh1a+04doZfXOeL7iGAVGB6an5ynGNkErqc0S/
	/Pjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=ewT8Ey4tji+JkDqF+htVaMNIFRp1TJ0tf1AkyOVp9oA=;
	b=qNj2vfB+mdRM7xLGP7EPofZdOsgPzrZd/hlPZyaBMfDfbYnDNl2tJRuSpDf7W5qAtc
	EpT2Xn8iVziRmLiOe5Wv5na0sqdQQtp0BBdr44sVlCKLicRzkH4kcQI/QiHhLokS7HRS
	m3iICdK0ztN27ww5hfrsRPB8raIFZRjh4/u8uFHWprBSVnu3GF42dCFL+hTKGNjdLIQi
	FEdEpjPdizaJsOofy+HzYOCl7Fq/uIcv7mGr1c8M3yyv50Lvd3DWVQha38TEgzbBe+Dc
	mtVPEvl+yiRlkMM0rwp5V3A5DnJhPkTCVTEA4BSJYOIl2R8W9hlG8i8SBraXZBq5x7Hl
	q9dA==
X-Gm-Message-State: ALKqPwd96nMsmy+Flobp8/gUlT8iS/cCcbpk/FvR5mmcMyGzHXHnwTfO
	1S3Btg3tn1FJqaFRQFjUfKrdZA==
X-Google-Smtp-Source: AB8JxZoSkpWT1fYqTVU7733V1BXsCs0NdXXgLgFW+FQ6LFGeewAGr2Oq/lXA55IjW4AH8GAczJ85bg==
X-Received: by 2002:a1c:a8c9:: with SMTP id
	r192-v6mr1593284wme.134.1526496507409; 
	Wed, 16 May 2018 11:48:27 -0700 (PDT)
Received: from venice.bhome (94-38-2-55.adsl-ull.clienti.tiscali.it.
	[94.38.2.55]) by smtp.gmail.com with ESMTPSA id
	d17-v6sm3797129wrc.0.2018.05.16.11.48.26
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Wed, 16 May 2018 11:48:26 -0700 (PDT)
From: Goffredo Baroncelli <kreijack@gmail.com>
X-Google-Original-From: Goffredo Baroncelli <kreijack@inwind.it>
To: grub-devel@gnu.org
Cc: Goffredo Baroncelli <kreijack@inwind.it>
Subject: [PATCH 2/9] btrfs: add helper to check the btrfs header.
Date: Wed, 16 May 2018 20:48:12 +0200
Message-Id: <20180516184819.23736-3-kreijack@inwind.it>
X-Mailer: git-send-email 2.17.0
In-Reply-To: <20180516184819.23736-1-kreijack@inwind.it>
References: <20180516184819.23736-1-kreijack@inwind.it>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::22d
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
X-List-Received-Date: Wed, 16 May 2018 18:48:33 -0000

This helper will be used in few places to help the debugging. As
conservative approach, in case of error it is only logged. This
because I am not sure if this can change something in the error
handling of the currently existing code.

Signed-off-by: Goffredo Baroncelli <kreijack@inwind.it>
---
 grub-core/fs/btrfs.c | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
index 394611cbb..123bfbfc1 100644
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


