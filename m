Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mObN3-0001TQ-6B
	for mharc-grub-devel@gnu.org; Fri, 10 Sep 2021 03:54:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37976)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <krzysztof.a.nowicki@gmail.com>)
 id 1mObN1-0001Qs-14
 for grub-devel@gnu.org; Fri, 10 Sep 2021 03:54:47 -0400
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630]:35780)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <krzysztof.a.nowicki@gmail.com>)
 id 1mObMz-0004Ik-EG
 for grub-devel@gnu.org; Fri, 10 Sep 2021 03:54:46 -0400
Received: by mail-pl1-x630.google.com with SMTP id bb10so636348plb.2
 for <grub-devel@gnu.org>; Fri, 10 Sep 2021 00:54:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=M9Lk1sto9XVQyqVL3yWCFloHJ65WD8TB3kBkQADWysM=;
 b=BGLo4caxlEToBWBmHEgIJfVX6o/AVu5ePNR+50eJ9IvHx1mrFbI1Dv51AQHe3y48c8
 qobbBMRvbEzhEpJygUuceEsXoLVUjJUzZfUYlfP05zQm0uhN7GaGLC8UsRIte0WbpyBa
 4b4ML2nEuz4pvfygc1zUOoUYZbj+KjzyfM2tcBlgWEJy+fs/oq/F7yV9301aPOoWcdv9
 k9InL4dp5zaM35YfPXjH3/UtXXVvPDgZ/olKKKScovOntWNebn2kGfTEPGME2N4NRm0f
 pMxIH5SxS4Nd3yIk6NcCVwR2yYnn9uDnrqTrP48B8SuNH7ZfiKQeOrEHAPi6xVs9nyYP
 HIHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=M9Lk1sto9XVQyqVL3yWCFloHJ65WD8TB3kBkQADWysM=;
 b=zXvIRuZhsuGiJuvJkwiAGDPHZGCBI/u7QuurtIAVW356k3c5yjacVIxN8HB/fr3E/c
 725LQFPxgPOKCgbwbxS1KbeegYGUW6Z4pqybpKmu88jjmXNU1P8xVJDFennwUhq3BAW5
 QC3cqfKfI6ZHroDrdLFe5VTqmvrQe+EcpGKi+3VwcSW/2xUn8MfY2tfjvlTHBeVLyr/y
 QzkWEwuRLqYIyBhbv4FQCMnSSV0Rmo0x3N5US2F/Z5jO2uS0cJ5qv9eVSw2PU/WVgMPL
 LCFEi/bdfLmRp6YbzCTpT6AHdUVzXDit4UJN+aV3SvDPDAhjaSs2ktM9SJXcoTwHZ8xS
 6keA==
X-Gm-Message-State: AOAM530RaPJmpt3oXKd6x/kg/4C+hJregQrt9wyg/FJhUoGGpA0Xd6hF
 XqILFIzynlV7CzPfyndd/iJR/fgMito=
X-Google-Smtp-Source: ABdhPJzLYi3Kq6eZ338jylnDOIr9rYowvMQzQAsYXLz9OdDckC2XksTv3fYGO6n8QTUXjpS8A3DI+g==
X-Received: by 2002:a17:902:bb10:b0:13a:3cc4:8242 with SMTP id
 im16-20020a170902bb1000b0013a3cc48242mr6385870plb.58.1631260481314; 
 Fri, 10 Sep 2021 00:54:41 -0700 (PDT)
Received: from fozzie.emea.nsn-net.net
 (178.43.233.44.ipv4.supernova.orange.pl. [178.43.233.44])
 by smtp.gmail.com with ESMTPSA id w17sm4176046pfq.111.2021.09.10.00.54.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 10 Sep 2021 00:54:41 -0700 (PDT)
From: Krzysztof Nowicki <krzysztof.a.nowicki@gmail.com>
X-Google-Original-From: Krzysztof Nowicki <krzysztof.nowicki@nokia.com>
To: grub-devel@gnu.org
Cc: Krzysztof Nowicki <krzysztof.nowicki@nokia.com>
Subject: [PATCH] fs/ext2.c: fix handling of missing sparse extent leafs
Date: Fri, 10 Sep 2021 09:54:31 +0200
Message-Id: <20210910075431.3029074-1-krzysztof.nowicki@nokia.com>
X-Mailer: git-send-email 2.31.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::630;
 envelope-from=krzysztof.a.nowicki@gmail.com; helo=mail-pl1-x630.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 10 Sep 2021 07:54:47 -0000

When a file on ext4 is stored as sparse the data belonging to
zero-filled blocks is not written to storage and the extent map is
missing entries for these blocks. Such case can happen both for depth
0 extents (leafs) as well as higher-level tables.

Consider a scenario of a file which has a zero-filled
beginning (e.g. ISO image). In such case real data starts at block
8. If such a file is stored using 2-level extent structure the extent
list in the inode will be depth 1 and will have an entry to a depth
0 (leaf) extent header for blocks 8-n.

Unfortunately existing GRUB2 ext2 driver is only able to handle
missing entries in leaf extent tables, for which the
grub_ext2_read_block() function returns 0. In case the whole leaf
extent list is missing for a block the function fails with "invalid
extent" error.

The fix for this problem relies on the grub_ext4_find_leaf() helper
function to distinguish two error cases: missing extent and error
walking through the extent tree. The existing error message is raised
only for the latter case, while for the missing leaf extent zero is
returned from grub_ext2_read_block() indicating a sparse block.

Signed-off-by: Krzysztof Nowicki <krzysztof.nowicki@nokia.com>
---
 grub-core/fs/ext2.c | 25 ++++++++++++++++++-------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/grub-core/fs/ext2.c b/grub-core/fs/ext2.c
index ac33bcd68..884ffaa97 100644
--- a/grub-core/fs/ext2.c
+++ b/grub-core/fs/ext2.c
@@ -407,13 +407,15 @@ grub_ext2_blockgroup (struct grub_ext2_data *data, grub_uint64_t group,
 			 sizeof (struct grub_ext2_block_group), blkgrp);
 }
 
-static struct grub_ext4_extent_header *
+static grub_err_t
 grub_ext4_find_leaf (struct grub_ext2_data *data,
                      struct grub_ext4_extent_header *ext_block,
-                     grub_uint32_t fileblock)
+                     grub_uint32_t fileblock,
+                     struct grub_ext4_extent_header **leaf)
 {
   struct grub_ext4_extent_idx *index;
   void *buf = NULL;
+  *leaf = NULL;
 
   while (1)
     {
@@ -426,7 +428,10 @@ grub_ext4_find_leaf (struct grub_ext2_data *data,
 	goto fail;
 
       if (ext_block->depth == 0)
-        return ext_block;
+        {
+          *leaf = ext_block;
+          return GRUB_ERR_NONE;
+        }
 
       for (i = 0; i < grub_le_to_cpu16 (ext_block->entries); i++)
         {
@@ -435,7 +440,10 @@ grub_ext4_find_leaf (struct grub_ext2_data *data,
         }
 
       if (--i < 0)
-	goto fail;
+        {
+          grub_free (buf);
+          return GRUB_ERR_NONE;
+        }
 
       block = grub_le_to_cpu16 (index[i].leaf_hi);
       block = (block << 32) | grub_le_to_cpu32 (index[i].leaf);
@@ -452,7 +460,7 @@ grub_ext4_find_leaf (struct grub_ext2_data *data,
     }
  fail:
   grub_free (buf);
-  return 0;
+  return GRUB_ERR_BAD_FS;
 }
 
 static grub_disk_addr_t
@@ -474,13 +482,16 @@ grub_ext2_read_block (grub_fshelp_node_t node, grub_disk_addr_t fileblock)
       int i;
       grub_disk_addr_t ret;
 
-      leaf = grub_ext4_find_leaf (data, (struct grub_ext4_extent_header *) inode->blocks.dir_blocks, fileblock);
-      if (! leaf)
+      if (grub_ext4_find_leaf (data, (struct grub_ext4_extent_header *) inode->blocks.dir_blocks, fileblock, &leaf))
         {
           grub_error (GRUB_ERR_BAD_FS, "invalid extent");
           return -1;
         }
 
+      if (!leaf)
+        /* Leaf for the given block is absent (i.e. sparse) */
+        return 0;
+
       ext = (struct grub_ext4_extent *) (leaf + 1);
       for (i = 0; i < grub_le_to_cpu16 (leaf->entries); i++)
         {
-- 
2.31.1


