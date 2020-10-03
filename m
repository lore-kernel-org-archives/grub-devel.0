Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kOpN6-0003hb-Mt
	for mharc-grub-devel@gnu.org; Sat, 03 Oct 2020 17:47:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48556)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kOpN2-0003b0-GN
 for grub-devel@gnu.org; Sat, 03 Oct 2020 17:47:12 -0400
Received: from mail-oo1-xc41.google.com ([2607:f8b0:4864:20::c41]:34131)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kOpMy-0002L5-2b
 for grub-devel@gnu.org; Sat, 03 Oct 2020 17:47:12 -0400
Received: by mail-oo1-xc41.google.com with SMTP id o20so1318039ook.1
 for <grub-devel@gnu.org>; Sat, 03 Oct 2020 14:47:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=xMmML5t8EdXtaK1LYOUkhYxZrtOumJFu0E37wgSyr9s=;
 b=oitEyQQJGDkxVnSbF5f39bnEYHWIFiV4t8X3+5X33d/kWoNqN1NLamf3h1a8GzS8Ph
 vIMnb7bkYZk314wLvRt9RrVKfmcQVD2H64NtDyEynRzOUjZR3QAsc9eRRJQBKZQr6Sy5
 LYu5ONoQ0kWw3bvGmd7+mRphO9u3x0AjUkkd89YWn98aPYykn6Zewx2qNnCO6a2zxqKD
 RCCjyrnSpzomBVgaq9jIvJdhNV5ocjv1z5wPVxboDzQxgIUWmSVtvNs6G1b5BX8VPDxB
 22LwZF03iilZJGL8LAdjAE+DdnRmTnEXPwoL+BHIvxddAhWIIYO8R2E7NTM2uBv2AUSL
 g06A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=xMmML5t8EdXtaK1LYOUkhYxZrtOumJFu0E37wgSyr9s=;
 b=lHL+xTZy11o8KjNWTbXVVtdP4iRtlMORcgziSi+Adb+K3IEme4PD1GHhR1EfsvELL0
 L95jn3ZXaPKk3WWAd+AgyNLoVJgKbHTcXD004YcVbOemXrsGE7s5ach1oj++RfE6NHSQ
 Y+uEJCsVR8ai4SiO9EX/hbYyjj4+WQBmihpDFst1/n04YMtjJn4hgsWWEAgfcwwSeMwJ
 jlOsLMAG3QWm6GwX8/GsiaZHxfY+Oy/f951kefpBWiyabtCBOgsV/LmezNeYJGmO4Ks6
 zoIUqKT3b1AsVjw/uZMzghiwxu3Klr1pNHufxJt7dPprUdiC5rFOkG3gi0sk0SX7JdMc
 SdsQ==
X-Gm-Message-State: AOAM533Zuj8/t4UK6LsR10+CFSo0YXtZHcuZAvh4EBQ8oSoDfHMQx6wZ
 pBNy5MYdjY20T/wRLiemAiEvWjhcMy6ymg==
X-Google-Smtp-Source: ABdhPJyXwyj7Qvagm5t3Jg1t0TEYewp5r0SLNl2D8hIEmo3DOa8JPVYRrfd3gm2tVoheCz/6VUFiCQ==
X-Received: by 2002:a4a:d485:: with SMTP id o5mr6828909oos.60.1601761626242;
 Sat, 03 Oct 2020 14:47:06 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2.lan ([136.49.44.103])
 by smtp.gmail.com with ESMTPSA id f26sm1495415otq.50.2020.10.03.14.47.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 03 Oct 2020 14:47:05 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Patrick Steinhardt <ps@pks.im>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH 10/10] luks2: Rename source disk variabled named 'disk' to
 'source' as in luks.c.
Date: Sat,  3 Oct 2020 16:46:03 -0500
Message-Id: <e083b25e2095ee72a77bfe7b6ba058d96e29fdf1.1601760922.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1601760922.git.development@efficientek.com>
References: <cover.1601760922.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::c41;
 envelope-from=development@efficientek.com; helo=mail-oo1-xc41.google.com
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
X-List-Received-Date: Sat, 03 Oct 2020 21:47:12 -0000

This makes it more obvious to the reader that the disk referred to is the
source disk, as opposed to say the disk holding the cryptodisk.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/disk/luks2.c | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
index 01474d60c..c7f2f3405 100644
--- a/grub-core/disk/luks2.c
+++ b/grub-core/disk/luks2.c
@@ -416,7 +416,7 @@ luks2_verify_key (grub_luks2_digest_t *d, grub_uint8_t *candidate_key,
 
 static grub_err_t
 luks2_decrypt_key (grub_uint8_t *out_key,
-		   grub_disk_t disk, grub_cryptodisk_t crypt,
+		   grub_disk_t source, grub_cryptodisk_t crypt,
 		   grub_luks2_keyslot_t *k,
 		   const grub_uint8_t *passphrase, grub_size_t passphraselen)
 {
@@ -492,7 +492,7 @@ luks2_decrypt_key (grub_uint8_t *out_key,
     }
 
   grub_errno = GRUB_ERR_NONE;
-  ret = grub_disk_read (disk, 0, k->area.offset, k->area.size, split_key);
+  ret = grub_disk_read (source, 0, k->area.offset, k->area.size, split_key);
   if (ret)
     {
       grub_error (GRUB_ERR_IO, "Read error: %s\n", grub_errmsg);
@@ -536,7 +536,7 @@ luks2_decrypt_key (grub_uint8_t *out_key,
 }
 
 static grub_err_t
-luks2_recover_key (grub_disk_t disk,
+luks2_recover_key (grub_disk_t source,
 		   grub_cryptodisk_t crypt)
 {
   grub_uint8_t candidate_key[GRUB_CRYPTODISK_MAX_KEYLEN];
@@ -551,7 +551,7 @@ luks2_recover_key (grub_disk_t disk,
   grub_json_t *json = NULL, keyslots;
   grub_err_t ret;
 
-  ret = luks2_read_header (disk, &header);
+  ret = luks2_read_header (source, &header);
   if (ret)
     return ret;
 
@@ -560,7 +560,7 @@ luks2_recover_key (grub_disk_t disk,
       return GRUB_ERR_OUT_OF_MEMORY;
 
   /* Read the JSON area. */
-  ret = grub_disk_read (disk, 0, grub_be_to_cpu64 (header.hdr_offset) + sizeof (header),
+  ret = grub_disk_read (source, 0, grub_be_to_cpu64 (header.hdr_offset) + sizeof (header),
 			grub_be_to_cpu64 (header.hdr_size) - sizeof (header), json_header);
   if (ret)
       goto err;
@@ -577,10 +577,10 @@ luks2_recover_key (grub_disk_t disk,
     }
 
   /* Get the passphrase from the user. */
-  if (disk->partition)
-    part = grub_partition_get_name (disk->partition);
-  grub_printf_ (N_("Enter passphrase for %s%s%s (%s): "), disk->name,
-		disk->partition ? "," : "", part ? : "",
+  if (source->partition)
+    part = grub_partition_get_name (source->partition);
+  grub_printf_ (N_("Enter passphrase for %s%s%s (%s): "), source->name,
+		source->partition ? "," : "", part ? : "",
 		crypt->uuid);
   if (!grub_password_get (passphrase, MAX_PASSPHRASE))
     {
@@ -616,12 +616,12 @@ luks2_recover_key (grub_disk_t disk,
       crypt->log_sector_size = sizeof (unsigned int) * 8
 		- __builtin_clz ((unsigned int) segment.sector_size) - 1;
       if (grub_strcmp (segment.size, "dynamic") == 0)
-	crypt->total_sectors = (grub_disk_get_size (disk) >> (crypt->log_sector_size - disk->log_sector_size))
+	crypt->total_sectors = (grub_disk_get_size (source) >> (crypt->log_sector_size - source->log_sector_size))
 			       - crypt->offset_sectors;
       else
 	crypt->total_sectors = grub_strtoull (segment.size, NULL, 10) >> crypt->log_sector_size;
 
-      ret = luks2_decrypt_key (candidate_key, disk, crypt, &keyslot,
+      ret = luks2_decrypt_key (candidate_key, source, crypt, &keyslot,
 			       (const grub_uint8_t *) passphrase, grub_strlen (passphrase));
       if (ret)
 	{
-- 
2.27.0


