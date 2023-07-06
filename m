Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qHWps-0005Il-Fw
	for mharc-grub-devel@gnu.org; Thu, 06 Jul 2023 17:48:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qHWpl-0005FL-WF
 for grub-devel@gnu.org; Thu, 06 Jul 2023 17:48:20 -0400
Received: from mail.valdk.tel ([185.177.150.13])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qHWpk-00080b-CO
 for grub-devel@gnu.org; Thu, 06 Jul 2023 17:48:17 -0400
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 01CCBBF2B0E
 for <grub-devel@gnu.org>; Fri,  7 Jul 2023 00:48:13 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valdikss.org.ru;
 s=msrv; t=1688680094; h=from:subject:date:message-id:to:mime-version:
 content-transfer-encoding:in-reply-to:references;
 bh=vmR+UkmcSQx73vs+8VFNIkVzl10MnafW72nCHe5LEvw=;
 b=FQ1pGKzsruRQQZJWP/76OnSj9hWkcxOROjlP5Cg7an6Cu7r9iMN5PU2b3qqd7v9BdyDA/X
 Z/oj6YXdNTygrmOyUgdndVryNF1NoKU9K26y7K5ebJfMumKY4YOaNSmxjE7VJxBoeftOSa
 7SPTs9NuoXdx+qG/2ilz2HHVhuSDaUo7jL5O1Yo77ixoZrJqxQ6Njb94o726lKQuNOP8+e
 mw6XfjQRRb+phCm6pIoBicLReMIEj3e+kHrKqnt0QruzMEvnXhPdAl/LIKd4F6eqmnj0Wq
 LQk3nAgkUpKB2AWPVMQvLdOduHVaDYUV9FKMt3PIP9MgNlcPnSaGYKVfqy3H/w==
From: ValdikSS <iam@valdikss.org.ru>
To: grub-devel@gnu.org
Subject: [PATCH 2/2] disk: increase sector size up to 127 for LBA reads
Date: Fri,  7 Jul 2023 00:39:48 +0300
Message-ID: <20230706214750.74065-3-iam@valdikss.org.ru>
In-Reply-To: <20230706214750.74065-1-iam@valdikss.org.ru>
References: <20230706214750.74065-1-iam@valdikss.org.ru>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
Received-SPF: pass client-ip=185.177.150.13; envelope-from=iam@valdikss.org.ru;
 helo=mail.valdk.tel
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 06 Jul 2023 21:48:20 -0000

According to Wikipedia and various sources, the recommended
value for LBA read using IBM/MS INT13 Extensions is 127 sectors.
---
 include/grub/disk.h | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/include/grub/disk.h b/include/grub/disk.h
index be032a72c..608deb034 100644
--- a/include/grub/disk.h
+++ b/include/grub/disk.h
@@ -184,14 +184,14 @@ typedef struct grub_disk_memberlist *grub_disk_memberlist_t;
 #define GRUB_MDRAID_MAX_DISKS	4096
 
 /* The size of a disk cache in 512B units. Must be at least as big as the
-   largest supported sector size, currently 16K.  */
-#define GRUB_DISK_CACHE_BITS	6
+   largest supported sector size, currently 64K.  */
+#define GRUB_DISK_CACHE_BITS	7
 #define GRUB_DISK_CACHE_SIZE	(1 << GRUB_DISK_CACHE_BITS)
 
 #define GRUB_DISK_MAX_MAX_AGGLOMERATE ((1 << (30 - GRUB_DISK_CACHE_BITS - GRUB_DISK_SECTOR_BITS)) - 1)
 
 /* Maximum number of sectors to read in LBA mode at once */
-#define GRUB_DISK_MAX_LBA_SECTORS 63
+#define GRUB_DISK_MAX_LBA_SECTORS 127
 
 /* Return value of grub_disk_native_sectors() in case disk size is unknown. */
 #define GRUB_DISK_SIZE_UNKNOWN	 0xffffffffffffffffULL
-- 
2.41.0


