Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qHWpu-0005JF-Lo
	for mharc-grub-devel@gnu.org; Thu, 06 Jul 2023 17:48:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qHWpk-0005F5-Lf
 for grub-devel@gnu.org; Thu, 06 Jul 2023 17:48:16 -0400
Received: from mail.valdk.tel ([2a02:e00:ffe7:c::2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qHWpi-0007yZ-Pr
 for grub-devel@gnu.org; Thu, 06 Jul 2023 17:48:16 -0400
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 8D159BF2B0C
 for <grub-devel@gnu.org>; Fri,  7 Jul 2023 00:48:11 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valdikss.org.ru;
 s=msrv; t=1688680091; h=from:subject:date:message-id:to:mime-version:
 content-transfer-encoding:in-reply-to:references;
 bh=9T/0dgnZ3zuv6F1OksAPe9grj7ewQ8Z/9tNtYhmUK70=;
 b=7GWgj4kh2AtZcirYq0V8mjigyTBsjqqH2YwgzncUVHMTkFY7a8Zbl223KwTR9R5OFdMmiB
 o0opJ+EA4HywnH0JZweWzbCv/TVnyaAY17bjD2UEgO4Cz/dleirwh9ErByIhl5FT5jjXNN
 dzXsmpM4h7ckhLjiUnz+mqjjqmi5UxHeMhZaSOVMMc2yUqdKEpb//CV9P0Y8+ZUS7C7bXM
 jAS1HcRkmhtexHlTCGv5/0yiWatbOZQy1nC1fuM4sb38nA6sqYReffRb2G4KhAdEK1oXaD
 nK50nYDUzGlJgJ9Nu1qfAuLSK0uGC4InPXNZs3ITO7pie/cL1b4UI9ubQpDgWA==
From: ValdikSS <iam@valdikss.org.ru>
To: grub-devel@gnu.org
Subject: [PATCH 1/2] disk: read up to 63 sectors in LBA mode
Date: Fri,  7 Jul 2023 00:39:47 +0300
Message-ID: <20230706214750.74065-2-iam@valdikss.org.ru>
In-Reply-To: <20230706214750.74065-1-iam@valdikss.org.ru>
References: <20230706214750.74065-1-iam@valdikss.org.ru>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
Received-SPF: pass client-ip=2a02:e00:ffe7:c::2;
 envelope-from=iam@valdikss.org.ru; helo=mail.valdk.tel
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
X-List-Received-Date: Thu, 06 Jul 2023 21:48:16 -0000

There's no need to obey CHS layout restrictions for LBA reads
on LBA disks, it only slows down booting process.

See: https://lists.gnu.org/archive/html/grub-devel/2023-07/msg00001.html
---
 grub-core/disk/i386/pc/biosdisk.c | 5 ++++-
 include/grub/disk.h               | 3 +++
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/grub-core/disk/i386/pc/biosdisk.c b/grub-core/disk/i386/pc/biosdisk.c
index f9362d17c..1d6788950 100644
--- a/grub-core/disk/i386/pc/biosdisk.c
+++ b/grub-core/disk/i386/pc/biosdisk.c
@@ -471,7 +471,7 @@ grub_biosdisk_rw (int cmd, grub_disk_t disk,
       struct grub_biosdisk_dap *dap;
 
       dap = (struct grub_biosdisk_dap *) (GRUB_MEMORY_MACHINE_SCRATCH_ADDR
-					  + (data->sectors
+					  + (GRUB_DISK_MAX_LBA_SECTORS
 					     << disk->log_sector_size));
       dap->length = sizeof (*dap);
       dap->reserved = 0;
@@ -561,6 +561,9 @@ get_safe_sectors (grub_disk_t disk, grub_disk_addr_t sector)
   struct grub_biosdisk_data *data = disk->data;
   grub_uint32_t sectors = data->sectors;
 
+  if (data->flags & GRUB_BIOSDISK_FLAG_LBA)
+    sectors = GRUB_DISK_MAX_LBA_SECTORS;
+
   /* OFFSET = SECTOR % SECTORS */
   grub_divmod64 (sector, sectors, &offset);
 
diff --git a/include/grub/disk.h b/include/grub/disk.h
index a4b5d13f3..be032a72c 100644
--- a/include/grub/disk.h
+++ b/include/grub/disk.h
@@ -190,6 +190,9 @@ typedef struct grub_disk_memberlist *grub_disk_memberlist_t;
 
 #define GRUB_DISK_MAX_MAX_AGGLOMERATE ((1 << (30 - GRUB_DISK_CACHE_BITS - GRUB_DISK_SECTOR_BITS)) - 1)
 
+/* Maximum number of sectors to read in LBA mode at once */
+#define GRUB_DISK_MAX_LBA_SECTORS 63
+
 /* Return value of grub_disk_native_sectors() in case disk size is unknown. */
 #define GRUB_DISK_SIZE_UNKNOWN	 0xffffffffffffffffULL
 
-- 
2.41.0


