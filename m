Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k0tzP-0002lj-Hv
	for mharc-grub-devel@gnu.org; Wed, 29 Jul 2020 17:51:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50680)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k0tzL-0002hi-Uu
 for grub-devel@gnu.org; Wed, 29 Jul 2020 17:51:53 -0400
Received: from mail-qt1-x844.google.com ([2607:f8b0:4864:20::844]:45076)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k0tzJ-0006Jr-7U
 for grub-devel@gnu.org; Wed, 29 Jul 2020 17:51:51 -0400
Received: by mail-qt1-x844.google.com with SMTP id s23so18835792qtq.12
 for <grub-devel@gnu.org>; Wed, 29 Jul 2020 14:51:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=LbpcfTmh7aETdGT1aMCOnk6naSorBsQYneRBdgw0D+0=;
 b=q6Y4CWWqnuz6t+sUw2y2PLWMbzkGw2ljgdv0peshYzletNeYXZxHqx2yOlWPpswKtE
 lUuaIB/BjZxDCsu2tufYpENbtQU72tcEqf3wLULRupIhoDjAGUN05BjOI1NXAP38K7GP
 PqIjCCY4aga/Kce2bCJFI6+SWPFzbLW+PokoYA23u9OYipYhRnVWbIm4M6ALFAmGOYPF
 vPDVdW5fwCxcaq5KjbMAH1NGsplSulCLRFl+MPfMWWFKMl7Sw3iPjtuDx/AMjqx+2Vak
 eUMbSNNpqyx/k8jdJtbAfrQoWHBBbm1vg2hjiCYyQ1EhK31AR49PAT6If6REGHeSbZOQ
 rtjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=LbpcfTmh7aETdGT1aMCOnk6naSorBsQYneRBdgw0D+0=;
 b=Wp4HsyT/SRKakT2PV7XoaqfED3o7t6ezZsJ0zJ6l5dSkdUGKjMDjyVKu5rQ0r34U/y
 EZZBFdALE07Vw+mY5/hFytq/CwuQvIBMEHuMdKCB+1cHdpGAoJSLEKb9GPmpNnCcm5Fv
 3qPI84FBlW8ljUAH1+1iEfwisMvjcU9uQlfHUa9YB2mTv4Mo/ZLAnXOaaVxjPM7tmGrO
 yzXxgATj2b6eCV4ioPeZHZK+1l2rB3gNpdwx6yrPrkfJeWdI4IQVOrGsEm8YfPaXBD1r
 IX678pLgkOBf00QTWJVXlhhmRNdN/pRCyTUTcrFEwvcQkW1IFbfMM7HRkLNl5+gSpj37
 PPxw==
X-Gm-Message-State: AOAM531WEgAbxNYdFxHTLWMxsXEWE+TAZTkMGNlCWzHzORQ9BlhJ97b/
 ToUIf7VpNb1a5sse9lx7jexQA9q4MPFOTA==
X-Google-Smtp-Source: ABdhPJzX6BJCO3rgrVVZD5GKTGRWNEy+5bl2Lp0O+U3TIKjVP5vLSIbcAUPeEzknDGnGbQ62z5x/BA==
X-Received: by 2002:ac8:4558:: with SMTP id z24mr439308qtn.241.1596059508277; 
 Wed, 29 Jul 2020 14:51:48 -0700 (PDT)
Received: from localhost.localdomain ([189.216.105.24])
 by smtp.gmail.com with ESMTPSA id n127sm2804165qke.29.2020.07.29.14.51.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 29 Jul 2020 14:51:47 -0700 (PDT)
From: development@efficientek.com
To: grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>, Patrick Steinhardt <ps@pks.im>
Subject: [PATCH 04/17] cryptodisk: Add more verbosity when reading/writing
 cryptodisks.
Date: Wed, 29 Jul 2020 16:50:09 -0500
Message-Id: <5f5bd512648568065ccb2631628cc4ff4117bfbe.1596056714.git.development@efficientek.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1596056714.git.development@efficientek.com>
References: <cover.1596056714.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::844;
 envelope-from=development@efficientek.com; helo=mail-qt1-x844.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 29 Jul 2020 21:51:53 -0000

From: Glenn Washburn <development@efficientek.com>

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/disk/cryptodisk.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
index 2791a4870..c21be7d52 100644
--- a/grub-core/disk/cryptodisk.c
+++ b/grub-core/disk/cryptodisk.c
@@ -753,8 +753,10 @@ grub_cryptodisk_read (grub_disk_t disk, grub_disk_addr_t sector,
 
   grub_dprintf ("cryptodisk",
 		"Reading %" PRIuGRUB_SIZE " sectors from sector 0x%"
-		PRIxGRUB_UINT64_T " with offset of %" PRIuGRUB_UINT64_T "\n",
-		size, sector, dev->offset);
+		PRIxGRUB_UINT64_T " with offset of %" PRIuGRUB_UINT64_T
+		" sectors and sector size of %u on disk (%s)\n",
+		size, sector, dev->offset, 1U << disk->log_sector_size,
+		dev->source_disk->name);
 
   err = grub_disk_read (dev->source_disk,
 			((sector + dev->offset) << (disk->log_sector_size
@@ -803,8 +805,10 @@ grub_cryptodisk_write (grub_disk_t disk, grub_disk_addr_t sector,
 
   grub_dprintf ("cryptodisk",
 		"Writing %" PRIuGRUB_SIZE " sectors to sector 0x%"
-		PRIxGRUB_UINT64_T " with offset of %" PRIuGRUB_UINT64_T "\n",
-		size, sector, dev->offset);
+		PRIxGRUB_UINT64_T " with offset of %" PRIuGRUB_UINT64_T
+		" sectors and sector size of %u on disk (%s)\n",
+		size, sector, dev->offset, 1U << disk->log_sector_size,
+		dev->source_disk->name);
 
   gcry_err = grub_cryptodisk_endecrypt (dev, (grub_uint8_t *) tmp,
 					size << disk->log_sector_size,
-- 
2.25.1


