Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mIt0w-0004PQ-2x
	for mharc-grub-devel@gnu.org; Wed, 25 Aug 2021 09:32:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56282)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <erwanaliasr1@gmail.com>)
 id 1mIt0u-0004NR-RQ
 for grub-devel@gnu.org; Wed, 25 Aug 2021 09:32:20 -0400
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329]:51770)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <erwanaliasr1@gmail.com>)
 id 1mIt0s-0004z9-Tm
 for grub-devel@gnu.org; Wed, 25 Aug 2021 09:32:20 -0400
Received: by mail-wm1-x329.google.com with SMTP id u15so14996638wmj.1
 for <grub-devel@gnu.org>; Wed, 25 Aug 2021 06:32:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=HbXURQAy/g0eiZTIsrgon4WJYIt1/pulZDt7TMu/BUE=;
 b=vWNpuXxiDW8Rqu4W5Y5b0veaf4w9CWe/rYU0uN62vdl/sXA5HEAMCugbiTUmQwm0xK
 PkCsFQJJzd9t2mIkGFHIUW5fSoGY4l6ApVTvTpgRioSBdeI4o8H6oQ0z96ttQVGzfzOO
 7h8G6HZvcGEW0gpJJq3wjgqe6mt3p+a7eRN4skF1E01uUMQ7U5kzYj+GzD5b8hO3lTNz
 jI1rRMj55ZOcVVMU059VJgHwbHSxaWC2DlGb8Zxj4yt3DMXmAOp5ncJLvyd59mi334y3
 6yW18L10sC7qaQCMwQ277EWbmSKl40+vWYwFObhCHcNZXMW7Ck/t2/ssRu8SoQyqdZdJ
 P0/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=HbXURQAy/g0eiZTIsrgon4WJYIt1/pulZDt7TMu/BUE=;
 b=S3My30qqRpGSO8iQ8rC+5NrMONpTCUOZWTrw1Kwiv+jyC9KQoU7bv2sRg4gJ+0AMue
 TAQJCiho5oIfe9AKHP9TlYv2MsWLJcagntogJl0Zh4ZTTaUOWh01r+yiFj+qgfum8KJF
 IItJuTTCuZYwe0vma6NvltF+qEsjUuZ5Xeppi2RAxM4ih+evhQT7M0BETxChOrD4hqFN
 TWkbBijlZi9aHp753voirNSe4LdqMmqA5zVwJzEXo30DS6IlgQoeH4+5P97ZNsOtBuSs
 DJUddyzosb109tsyyXz2YGhdXlMJfGpwzsqxN4FImDOEzCkCGBBfz2a2oiPOzpvScr0Q
 pz9w==
X-Gm-Message-State: AOAM531zMMJnWsaYHIbja1331tUYkXZDhujXgzFIE2fc679vC0rr9+i+
 SbPxp+25EBXp90j41citcC4JaQmtCsA=
X-Google-Smtp-Source: ABdhPJwBfJxCrK2nhNveNjy38CymuK1zZogtDoXqejt3TD8++6sq9J7p+POLdT88zp6htQQvi9WUFw==
X-Received: by 2002:a7b:cd92:: with SMTP id y18mr9510789wmj.78.1629898337378; 
 Wed, 25 Aug 2021 06:32:17 -0700 (PDT)
Received: from R90YT7WC.crto.in
 (2a01cb000de88800b63740c898763feb.ipv6.abo.wanadoo.fr.
 [2a01:cb00:de8:8800:b637:40c8:9876:3feb])
 by smtp.gmail.com with ESMTPSA id o12sm601705wmr.2.2021.08.25.06.32.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 25 Aug 2021 06:32:17 -0700 (PDT)
From: Erwan Velu <erwanaliasr1@gmail.com>
X-Google-Original-From: Erwan Velu <e.velu@criteo.com>
To: grub-devel@gnu.org
Cc: a.rougemont@criteo.com,
	Erwan Velu <e.velu@criteo.com>
Subject: [PATCH] fs/xfs: Avoid unreadble filesystem if V4 superblock
Date: Wed, 25 Aug 2021 15:31:52 +0200
Message-Id: <20210825133152.1165682-1-e.velu@criteo.com>
X-Mailer: git-send-email 2.25.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::329;
 envelope-from=erwanaliasr1@gmail.com; helo=mail-wm1-x329.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-List-Received-Date: Wed, 25 Aug 2021 13:32:21 -0000

Commit 8b1e5d1936fffc490510e85c95f93248453586c1 introduced the support
of bigtime by adding the some features in inodes V3.

This change extended grub_xfs_inode struct by 76 bytes but also changed the
computation of XFS_V3_INODE_SIZE & XFS_V2_INODE_SIZE.

Prior this commit, XFS_V2_INODE_SIZE was 100 bytes, after the commit it's 84 bytes.
XFS_V2_INODE_SIZE becomes 16 bytes too small.

As a result, the data structure aren't properly aligned and generates
"attempt to read or write outside of partition" errors when trying to
read the filesystem.

                             GNU GRUB  version 2.11
	....
	grub> set debug=efi,gpt,xfs
	grub> insmod part_gpt
	grub> ls (hd0,gpt1)/
	partmap/gpt.c:93: Read a valid GPT header
	partmap/gpt.c:115: GPT entry 0: start=4096, length=1953125
	fs/xfs.c:931: Reading sb
	fs/xfs.c:270: Validating superblock
	fs/xfs.c:295: XFS v4 superblock detected
	fs/xfs.c:962: Reading root ino 128
	fs/xfs.c:515: Reading inode (128) - 64, 0
	fs/xfs.c:515: Reading inode (739521961424144223) - 344365866970255880, 3840
	error: attempt to read or write outside of partition.

This commit change the XFS_V2_INODE_SIZE computation by substracting 76
instead of 92 from the actual size of grub_xfs_inode.
This 76 value is coming from the added :
	20 uint8   unused5
	 1 uint64  flags2
        48 uint8   unused6

This patch explicit the split between the v2 and v3 parts of structure.
The unused4 is still ending to the v2 structures and the v3 starts at unused5.
This will avoid future corruption of v2 or v3.

The XFS_V2_INODE_SIZE is returning to its expected size and the
filesystem is back to a readable state.

                      GNU GRUB  version 2.11
	....
	grub> set debug=efi,gpt,xfs
	grub> insmod part_gpt
	grub> ls (hd0,gpt1)/
	partmap/gpt.c:93: Read a valid GPT header
	partmap/gpt.c:115: GPT entry 0: start=4096, length=1953125
	fs/xfs.c:931: Reading sb
	fs/xfs.c:270: Validating superblock
	fs/xfs.c:295: XFS v4 superblock detected
	fs/xfs.c:962: Reading root ino 128
	fs/xfs.c:515: Reading inode (128) - 64, 0
	fs/xfs.c:515: Reading inode (128) - 64, 0
	fs/xfs.c:931: Reading sb
	fs/xfs.c:270: Validating superblock
	fs/xfs.c:295: XFS v4 superblock detected
	fs/xfs.c:962: Reading root ino 128
	fs/xfs.c:515: Reading inode (128) - 64, 0
	fs/xfs.c:515: Reading inode (128) - 64, 0
	fs/xfs.c:515: Reading inode (128) - 64, 0
	fs/xfs.c:515: Reading inode (131) - 64, 768
	efi/ fs/xfs.c:515: Reading inode (3145856) - 1464904, 0
	grub2/ fs/xfs.c:515: Reading inode (132) - 64, 1024
	grub/ fs/xfs.c:515: Reading inode (139) - 64, 2816
	grub>

Signed-off-by: Erwan Velu <e.velu@criteo.com>
---
 grub-core/fs/xfs.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/grub-core/fs/xfs.c b/grub-core/fs/xfs.c
index 0f524c3a8a61..becea5bcdf61 100644
--- a/grub-core/fs/xfs.c
+++ b/grub-core/fs/xfs.c
@@ -192,6 +192,7 @@ struct grub_xfs_time_legacy
   grub_uint32_t nanosec;
 } GRUB_PACKED;
 
+// From https://mirrors.edge.kernel.org/pub/linux/utils/fs/xfs/docs/xfs_filesystem_structure.pdf about 'struct xfs_dinode_core'
 struct grub_xfs_inode
 {
   grub_uint8_t magic[2];
@@ -208,14 +209,15 @@ struct grub_xfs_inode
   grub_uint32_t nextents;
   grub_uint16_t unused3;
   grub_uint8_t fork_offset;
-  grub_uint8_t unused4[37];
+  grub_uint8_t unused4[17]; // Last member of inode v2
+  grub_uint8_t unused5[20]; // First member of inode v3
   grub_uint64_t flags2;
-  grub_uint8_t unused5[48];
+  grub_uint8_t unused6[48]; // Last member of inode v3
 } GRUB_PACKED;
 
 #define XFS_V3_INODE_SIZE	sizeof(struct grub_xfs_inode)
-/* Size of struct grub_xfs_inode until fork_offset (included). */
-#define XFS_V2_INODE_SIZE	(XFS_V3_INODE_SIZE - 92)
+/* Size of struct grub_xfs_inode v2, up to unused4 included */
+#define XFS_V2_INODE_SIZE	(XFS_V3_INODE_SIZE - 76)
 
 struct grub_xfs_dirblock_tail
 {
-- 
2.25.1


