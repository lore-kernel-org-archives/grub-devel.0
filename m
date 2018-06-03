Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fPY8e-0004C6-OH
	for mharc-grub-devel@gnu.org; Sun, 03 Jun 2018 14:54:00 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35190)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1fPY8c-0004AT-7B
	for grub-devel@gnu.org; Sun, 03 Jun 2018 14:53:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1fPY8Z-0008UA-PY
	for grub-devel@gnu.org; Sun, 03 Jun 2018 14:53:58 -0400
Received: from mail-wm0-x232.google.com ([2a00:1450:400c:c09::232]:35830)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <kreijack@gmail.com>) id 1fPY8Z-0008Td-Ja
	for grub-devel@gnu.org; Sun, 03 Jun 2018 14:53:55 -0400
Received: by mail-wm0-x232.google.com with SMTP id j15-v6so10705070wme.0
	for <grub-devel@gnu.org>; Sun, 03 Jun 2018 11:53:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=A0QbvI7TUHpd8lK4w6zJRZhrpKLWFPfi1AU2htasAeo=;
	b=DUI58LtUc1HMknNQJnl4+i00OP+RZvsqIjf3OTEbQE6LalTFBgtcbY6ellqTCqUXvg
	wrVpjyIX/wRWF6hbRnP6D2YNzDzkFagtHzdBbZHluP0/ZuCFneeSGOMhAgP6Gnvksjvr
	dzaMWRniXZhsOIihzmKeBdt4X4XIJ3KZzPh41/WSIlRLLP0y9j1rmzXe/zN30TteXhv4
	FSt+gGdnz+/ys6dgsbwEtMIHbbPg/8ooH36bl7dY6/HVpIGZdrPmISi2K6cL+yGB4YR1
	gzVsfEfZ4Fz27XhfFIMKQGyvNitW1YMU9EpgnMxrhITH9oQ8r90G06r5SewMfIN4ur1P
	0kSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=A0QbvI7TUHpd8lK4w6zJRZhrpKLWFPfi1AU2htasAeo=;
	b=J8ZHaY2Xe160SiVh8r98zriNkhqyMufyN8+f9UY89du3B2WFGgfpc3sg/nOwx+k+9r
	rbTrZqw+Gqy8098PQkfOPe0+5Wk15LofZ2fLs0RSGfJ4R+M8ukVi2xKM6lSu2/4UPu5u
	3A5SmgW6KUkCmE3UoWIDhiw1qHG/Jdj3tJXv9xm+lGGVMIypIyhByaWheL+R8YRdM2/0
	RKB4najavn6k0qLJZ/lnsr79jfj99lrMIro17IG5jlLexRHnJgN3p5iDKulHFfSJCKEj
	W1pp/Y3N+ZtGTiGCcSNDN0RLK8ZUO973ipOOzUKEtgFoC5UihmjDdhsug/8PP222o7m9
	nNXA==
X-Gm-Message-State: APt69E0D5pVjf1JcJOjEBZBm8/bxqaKwu6DzxExkWQkfxQn7Oh9rAhGN
	8EanKoW4XnHBe41Jv2J2AO0egg==
X-Google-Smtp-Source: ADUXVKIZFKRX7hppJxM5wmolum5y771RIlJ0Bh6HanJocM2j9zNEPaFOQOvccOY5a5VzBJX2kWo2NQ==
X-Received: by 2002:a1c:5f82:: with SMTP id
	t124-v6mr7305313wmb.124.1528052034282; 
	Sun, 03 Jun 2018 11:53:54 -0700 (PDT)
Received: from venice.bhome (84-223-211-96.adsl-wholesale.clienti.tiscali.it.
	[84.223.211.96]) by smtp.gmail.com with ESMTPSA id
	b124-v6sm1279940wmf.11.2018.06.03.11.53.53
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 03 Jun 2018 11:53:53 -0700 (PDT)
From: Goffredo Baroncelli <kreijack@gmail.com>
X-Google-Original-From: Goffredo Baroncelli <kreijack@inwind.it>
To: grub-devel@gnu.org
Cc: Goffredo Baroncelli <kreijack@inwind.it>
Subject: [PATCH 2/9] btrfs: Add helper to check the btrfs header.
Date: Sun,  3 Jun 2018 20:53:41 +0200
Message-Id: <20180603185348.1780-3-kreijack@inwind.it>
X-Mailer: git-send-email 2.17.1
In-Reply-To: <20180603185348.1780-1-kreijack@inwind.it>
References: <20180603185348.1780-1-kreijack@inwind.it>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::232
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
X-List-Received-Date: Sun, 03 Jun 2018 18:53:59 -0000

This helper will be used in a few places to help the debugging. As
conservative approach, in case of error it is only logged. This is
because I am not sure if this can change something in the error
handling of the currently existing code.

Signed-off-by: Goffredo Baroncelli <kreijack@inwind.it>
---
 grub-core/fs/btrfs.c | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
index 4d418859b..669c49301 100644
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
2.17.1


