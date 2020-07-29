Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k0tzd-00030B-IY
	for mharc-grub-devel@gnu.org; Wed, 29 Jul 2020 17:52:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50826)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k0tzc-0002xD-Dg
 for grub-devel@gnu.org; Wed, 29 Jul 2020 17:52:08 -0400
Received: from mail-qt1-x843.google.com ([2607:f8b0:4864:20::843]:38859)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k0tzW-0006LC-1E
 for grub-devel@gnu.org; Wed, 29 Jul 2020 17:52:07 -0400
Received: by mail-qt1-x843.google.com with SMTP id e5so4840969qth.5
 for <grub-devel@gnu.org>; Wed, 29 Jul 2020 14:51:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=ZI9FkJqklmI/lSSGSYAOpP1DOfSyAvXQprulozQAtpA=;
 b=THWmQJEJbY0Evrc/CJ4vzt8EcxTbHEONC8mvgB0S5A9rW2mFu4Vd47iAK4twHMYMI+
 1QXZT4pmgJ95axEkqA66j0djVfdxN1EESIEIBtbBRqm1kOyFkI4jDLEGvgD26aHkoYvc
 evXOU+TItwvqhYSmXxJeLOY6zLJVpJK1qJMDpZBHOTWRpyWzJCZZBgzNIVpE4NmtvD//
 pdVsxSe+LK/fhilXEMrjn94Au5o7fY593JNufUcHL3/j2IpKFl+91u1O1kiAOmDvsF3Y
 IDCEYAOVkB74mZq4DCVBLH0SLf2HkZUKKbWSAKBzfyGzZYjGwULtRZyTbWB13neKu2AG
 x5FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=ZI9FkJqklmI/lSSGSYAOpP1DOfSyAvXQprulozQAtpA=;
 b=IB06il06aHEihYYgy3IC3sqUv6PtQbthvalDcwiGkWviGvq1o6Ol9GTy5kdu2LN7Az
 DU1UwgZu6dl4P+g/awTW4BSHOtKU4o3YTKI5chFb2A6qg1gsiketY97OfZgGATZoXBbK
 PS+XYQowYuqf7aRSEBnzat5BcWF5bxiBCnoZiaEnB01Hiu3uNxCVn5HNnmS2s6/+a7AH
 XBLxDhH9CVH1vLlVoCdIs9eDX0mUKljJCaavChSstPOtMQgC5QsX5KivKWP9Ob8ozP73
 q7yhunFBIN9kbYKGidMnMHKKcxbM+mufKprtwm57zDVNhdgHdiofYjxf0/W1ucUzC5C3
 Es9A==
X-Gm-Message-State: AOAM531sjfYuVb+u3PP3/11CD/mid4qyZhO8CteH6+j6Nxw1+EsZ1auB
 BqKVyyLyrzLrp+3mLUeKU1Tfx8hvVxTQIw==
X-Google-Smtp-Source: ABdhPJwk2lU8N9iob+XPyX5ZNPEV2twfscQhrnrbsxanBmP+I/W4sMJDu61HOeuEeOXZaKZPomExGA==
X-Received: by 2002:ac8:6f4a:: with SMTP id n10mr432005qtv.363.1596059519319; 
 Wed, 29 Jul 2020 14:51:59 -0700 (PDT)
Received: from localhost.localdomain ([189.216.105.24])
 by smtp.gmail.com with ESMTPSA id n127sm2804165qke.29.2020.07.29.14.51.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 29 Jul 2020 14:51:58 -0700 (PDT)
From: development@efficientek.com
To: grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>, Patrick Steinhardt <ps@pks.im>
Subject: [PATCH 11/17] cryptodisk: Rename total_length field in
 grub_cryptodisk_t to total_sectors.
Date: Wed, 29 Jul 2020 16:50:16 -0500
Message-Id: <c5a5c7257126bcae5906d19b2f43853714639aeb.1596056714.git.development@efficientek.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1596056714.git.development@efficientek.com>
References: <cover.1596056714.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::843;
 envelope-from=development@efficientek.com; helo=mail-qt1-x843.google.com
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
X-List-Received-Date: Wed, 29 Jul 2020 21:52:08 -0000

From: Glenn Washburn <development@efficientek.com>

This makes the creates an alignment with grub_disk_t naming of the same
field and is more intuitive as to how it should be used.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/disk/cryptodisk.c | 2 +-
 grub-core/disk/geli.c       | 2 +-
 grub-core/disk/luks.c       | 2 +-
 grub-core/disk/luks2.c      | 4 ++--
 include/grub/cryptodisk.h   | 2 +-
 5 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
index c30fb0e16..fc53ab491 100644
--- a/grub-core/disk/cryptodisk.c
+++ b/grub-core/disk/cryptodisk.c
@@ -705,7 +705,7 @@ grub_cryptodisk_open (const char *name, grub_disk_t disk)
     }
 
   disk->data = dev;
-  disk->total_sectors = dev->total_length;
+  disk->total_sectors = dev->total_sectors;
   disk->max_agglomerate = GRUB_DISK_MAX_MAX_AGGLOMERATE;
   disk->id = dev->id;
   dev->ref++;
diff --git a/grub-core/disk/geli.c b/grub-core/disk/geli.c
index e9d23299a..4ec875821 100644
--- a/grub-core/disk/geli.c
+++ b/grub-core/disk/geli.c
@@ -391,7 +391,7 @@ configure_ciphers (grub_disk_t disk, const char *check_uuid,
 
   newdev->modname = "geli";
 
-  newdev->total_length = grub_disk_get_size (disk) - 1;
+  newdev->total_sectors = grub_disk_get_size (disk) - 1;
   grub_memcpy (newdev->uuid, uuid, sizeof (newdev->uuid));
   COMPILE_TIME_ASSERT (sizeof (newdev->uuid) >= 32 * 2 + 1);
   return newdev;
diff --git a/grub-core/disk/luks.c b/grub-core/disk/luks.c
index a1ac078d1..b1db3d137 100644
--- a/grub-core/disk/luks.c
+++ b/grub-core/disk/luks.c
@@ -113,7 +113,7 @@ configure_ciphers (grub_disk_t disk, const char *check_uuid,
   newdev->offset = grub_be_to_cpu32 (header.payloadOffset);
   newdev->source_disk = NULL;
   newdev->log_sector_size = LOG_SECTOR_SIZE;
-  newdev->total_length = grub_disk_get_size (disk) - newdev->offset;
+  newdev->total_sectors = grub_disk_get_size (disk) - newdev->offset;
   grub_memcpy (newdev->uuid, header.uuid, sizeof (newdev->uuid));
   newdev->modname = "luks";
 
diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
index 1ba5044f6..0089d169c 100644
--- a/grub-core/disk/luks2.c
+++ b/grub-core/disk/luks2.c
@@ -606,10 +606,10 @@ luks2_recover_key (grub_disk_t disk,
       crypt->log_sector_size = sizeof (unsigned int) * 8
 		- __builtin_clz ((unsigned int) segment.sector_size) - 1;
       if (grub_strcmp (segment.size, "dynamic") == 0)
-	crypt->total_length = (grub_disk_get_size (disk) >> (crypt->log_sector_size - disk->log_sector_size)) 
+	crypt->total_sectors = (grub_disk_get_size (disk) >> (crypt->log_sector_size - disk->log_sector_size))
 			       - crypt->offset;
       else
-	crypt->total_length = grub_strtoull (segment.size, NULL, 10) >> crypt->log_sector_size;
+	crypt->total_sectors = grub_strtoull (segment.size, NULL, 10) >> crypt->log_sector_size;
 
       ret = luks2_decrypt_key (candidate_key, disk, crypt, &keyslot,
 			       (const grub_uint8_t *) passphrase, grub_strlen (passphrase));
diff --git a/include/grub/cryptodisk.h b/include/grub/cryptodisk.h
index 06653a622..f9e42796e 100644
--- a/include/grub/cryptodisk.h
+++ b/include/grub/cryptodisk.h
@@ -67,7 +67,7 @@ struct grub_cryptodisk
 
   char *source;
   grub_disk_addr_t offset;
-  grub_disk_addr_t total_length;
+  grub_disk_addr_t total_sectors;
   grub_disk_t source_disk;
   int ref;
   grub_crypto_cipher_handle_t cipher;
-- 
2.25.1


