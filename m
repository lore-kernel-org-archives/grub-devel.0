Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fVKbz-00010o-Mh
	for mharc-grub-devel@gnu.org; Tue, 19 Jun 2018 13:40:11 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48362)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1fVKbx-0000xI-ML
	for grub-devel@gnu.org; Tue, 19 Jun 2018 13:40:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1fVKbw-0007Vt-Q0
	for grub-devel@gnu.org; Tue, 19 Jun 2018 13:40:09 -0400
Received: from mail-wm0-x244.google.com ([2a00:1450:400c:c09::244]:35071)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <kreijack@gmail.com>) id 1fVKbw-0007VK-Gu
	for grub-devel@gnu.org; Tue, 19 Jun 2018 13:40:08 -0400
Received: by mail-wm0-x244.google.com with SMTP id j15-v6so2019224wme.0
	for <grub-devel@gnu.org>; Tue, 19 Jun 2018 10:40:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=saRVf/y8FlOxoF1FlpOa6q0Xh2rCSVa8TRUdpQF/m6c=;
	b=s/6H+By8/zx4JDkgvy7/WJYc04qGGh0lfIbCvbcfYYSZjvGPucmyD5ohXC0cIAv1me
	XGX/uRr38zO4zD1eIaCcE/5sOBDSU1p3uIHnP2F2YU8bha5McO6uMrC8aGMoP9X5+UCF
	uEKcXWP0HPPrzkbfUkA1mhIp32KwrK5ZCn42ifWDigihX3W7Pi/dX9btlKInHH0H9Xib
	sjlY/hmVF4jbT0ZnqI7Dhyqqfw8Cdah4MmZWToCNph2L3YYZrvKnbI0fEZA2XRxeXOWF
	EBs9KGPAqHj6uWQ4WNrc342CvB/pHGkZH86b3OHOkOn9226pmJ0e/Ee0qe6Y/UpzUVos
	YPOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=saRVf/y8FlOxoF1FlpOa6q0Xh2rCSVa8TRUdpQF/m6c=;
	b=MOEovVvPbbvCuNDvxY3uD/ckY0ntB1X3Yc+IzfXnM2YoGUneUZJnCR6dwvEaWHRiSp
	WqXQGkVllOnKBG4KHiC43uue+jQV0Nia6xm0blmkS+vCBpW7jtCQbuGx0yLSDS9D1qrw
	gO6OpCIIKnljEtvVSdm5opnvn6kTazoQr4gn7ayo7m9JxaUySXAwLTE08CYhYHaLbYpR
	yjj+4l4gqhsVoYU6MzEErhoh+UKzfirKA+Gv+h61QCZDnAqqx7N3f453jT7P0qiiXcpw
	7ssWHM2Ib2WBbpHy3AgdTCnzGlQrqv4PsDGcztyoQitIh0gtwTBhQXv550dTLWufnx26
	fN8w==
X-Gm-Message-State: APt69E0czH9+bI/iXlgJKK9ZI5IDonsjYRj/ttSvnBmb+M0u6mTU8Slo
	OPwBa+/FgecLXwLgzak3ohikzg==
X-Google-Smtp-Source: ADUXVKKNg2LchbdAH00ULCPqQ2qgVSA3UbpKgwrvsCDXbSmassri+5fHhxdDrcL9i0qurpYb/f+BKg==
X-Received: by 2002:a1c:d543:: with SMTP id
	m64-v6mr11724745wmg.12.1529430007290; 
	Tue, 19 Jun 2018 10:40:07 -0700 (PDT)
Received: from venice.bhome (84-223-210-152.adsl-wholesale.clienti.tiscali.it.
	[84.223.210.152]) by smtp.gmail.com with ESMTPSA id
	i4-v6sm291776wrq.28.2018.06.19.10.40.06
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 19 Jun 2018 10:40:06 -0700 (PDT)
From: Goffredo Baroncelli <kreijack@gmail.com>
X-Google-Original-From: Goffredo Baroncelli <kreijack@inwind.it>
To: grub-devel@gnu.org
Cc: Goffredo Baroncelli <kreijack@inwind.it>
Subject: [PATCH 2/9] btrfs: Add helper to check the btrfs header.
Date: Tue, 19 Jun 2018 19:39:49 +0200
Message-Id: <20180619173956.7356-3-kreijack@inwind.it>
X-Mailer: git-send-email 2.18.0.rc2
In-Reply-To: <20180619173956.7356-1-kreijack@inwind.it>
References: <20180619173956.7356-1-kreijack@inwind.it>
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
X-List-Received-Date: Tue, 19 Jun 2018 17:40:10 -0000

This helper s used in a few places to help the debugging. As
conservative approach the error is only logged.
This to not impact the error handling.

Signed-off-by: Goffredo Baroncelli <kreijack@inwind.it>
---
 grub-core/fs/btrfs.c | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
index fbabaebbe..c1eb6c521 100644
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
2.18.0.rc2


