Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aWSxJ-0002gI-Il
	for mharc-grub-devel@gnu.org; Thu, 18 Feb 2016 13:05:33 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49223)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1aWSxG-0002es-O6
	for grub-devel@gnu.org; Thu, 18 Feb 2016 13:05:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1aWSxD-0004w5-Hg
	for grub-devel@gnu.org; Thu, 18 Feb 2016 13:05:30 -0500
Received: from mail-wm0-x232.google.com ([2a00:1450:400c:c09::232]:38721)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1aWSxD-0004vW-8g
	for grub-devel@gnu.org; Thu, 18 Feb 2016 13:05:27 -0500
Received: by mail-wm0-x232.google.com with SMTP id a4so37402996wme.1
	for <grub-devel@gnu.org>; Thu, 18 Feb 2016 10:05:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=from:to:subject:date:message-id;
	bh=OuVJrXvx/WvtDgIXpcXyYGAn7790sOXwu01ya5n8UWc=;
	b=Y2DxMIvVhE50drnVMBzB3/cmzwWbc8pP3m3u9k6T6xG/3z+XN53iD4Q4RRsyBAAcQJ
	TgavO8+D/OI7/cVbu/vzRKpIXFTxpNvBBL1fLfgL08UXvpTOdTgUk9N7wNalbgVBJ574
	+DVaW0K0/KMvHFSbtBG55hL1tBFY0hcr4Fbng=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:from:to:subject:date:message-id;
	bh=OuVJrXvx/WvtDgIXpcXyYGAn7790sOXwu01ya5n8UWc=;
	b=EAnsn/9QspLeAGtyDJKislpnXNiCaSS+GueTaRm/ApIzF02NULK/cHGjHmPPOnPQLq
	mh0eEdyJ/UDTHyAsrKMNlWy0/Dx28X9TzzYTss99GTJsaLkIZeGYu5nmNpggXcJ7YS9/
	wdYkzWXfL8Y5PNozsOyYhaGZ3guI1EyLE9GgFkKm/GaPQQNl92CdHgMvxIOHLE0RmT2d
	QvfDsdMCTH0IuXYf9/RGIOp2djiQXvlKmP/3hEZFiVFtzYNzK+Q9mZtGXivBowQRlfZt
	yzNeESTt9OkM8QEdDzGYjAI7r1WtcNA0EkInpffMhgea9nfGHcIniHrE9JaNZrFFi/Gg
	C+Xg==
X-Gm-Message-State: AG10YORD3KLInaIikty3tCMEnYKuDZiGrs6yUBHQMZlZt1WU1JqyFOMbRtsOaQEwF0HTcU6g
X-Received: by 10.28.95.6 with SMTP id t6mr4460492wmb.59.1455818726261;
	Thu, 18 Feb 2016 10:05:26 -0800 (PST)
Received: from mohikan.mushroom.smurfnet.nu
	(cpc92308-cmbg19-2-0-cust814.5-4.cable.virginm.net. [82.24.251.47])
	by smtp.gmail.com with ESMTPSA id d9sm7608273wjf.43.2016.02.18.10.05.25
	for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-SHA bits=128/128);
	Thu, 18 Feb 2016 10:05:25 -0800 (PST)
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Subject: [PATCH] efidisk: Respect block_io_protocol buffer alignment
Date: Thu, 18 Feb 2016 18:05:22 +0000
Message-Id: <1455818722-21670-1-git-send-email-leif.lindholm@linaro.org>
X-Mailer: git-send-email 2.1.4
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::232
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 18 Feb 2016 18:05:32 -0000

Returned from the OpenProtocol operation, the grub_efi_block_io_media
structure contains the io_align field, specifying the minimum alignment
required for buffers used in any data transfers with the device.

Make grub_efidisk_readwrite() allocate a temporary buffer, aligned to
this boundary, if the buffer passed to it does not already meet the
requirements.

Also sanity check the io_align field in grub_efidisk_open() for
power-of-two-ness and bail if invalid.

Reported-by: Jeremy Linton <jeremy.linton@arm.com>
---

v4 - Improved alignment checking as suggested by Vladimir, and moved
     the error exit as requested by Andrei.

 grub-core/disk/efi/efidisk.c | 48 +++++++++++++++++++++++++++++++++++++-------
 1 file changed, 41 insertions(+), 7 deletions(-)

diff --git a/grub-core/disk/efi/efidisk.c b/grub-core/disk/efi/efidisk.c
index 1c00e3e..e4f4c25 100644
--- a/grub-core/disk/efi/efidisk.c
+++ b/grub-core/disk/efi/efidisk.c
@@ -493,8 +493,15 @@ grub_efidisk_open (const char *name, struct grub_disk *disk)
   m = d->block_io->media;
   /* FIXME: Probably it is better to store the block size in the disk,
      and total sectors should be replaced with total blocks.  */
-  grub_dprintf ("efidisk", "m = %p, last block = %llx, block size = %x\n",
-		m, (unsigned long long) m->last_block, m->block_size);
+  grub_dprintf ("efidisk",
+		"m = %p, last block = %llx, block size = %x, io align = %x\n",
+		m, (unsigned long long) m->last_block, m->block_size,
+		m->io_align);
+
+  /* Ensure required buffer alignment is a power of two (or is zero). */
+  if (m->io_align & (m->io_align - 1))
+    return grub_error (GRUB_ERR_IO, "invalid buffer alignment %d", m->io_align);
+
   disk->total_sectors = m->last_block + 1;
   /* Don't increase this value due to bug in some EFI.  */
   disk->max_agglomerate = 0xa0000 >> (GRUB_DISK_CACHE_BITS + GRUB_DISK_SECTOR_BITS);
@@ -524,15 +531,42 @@ grub_efidisk_readwrite (struct grub_disk *disk, grub_disk_addr_t sector,
 {
   struct grub_efidisk_data *d;
   grub_efi_block_io_t *bio;
+  grub_efi_status_t status;
+  grub_size_t io_align, num_bytes;
+  char *aligned_buf;
 
   d = disk->data;
   bio = d->block_io;
 
-  return efi_call_5 ((wr ? bio->write_blocks : bio->read_blocks), bio,
-		     bio->media->media_id,
-		     (grub_efi_uint64_t) sector,
-		     (grub_efi_uintn_t) size << disk->log_sector_size,
-		     buf);
+  /* Set alignment to 1 if 0 specified */
+  io_align = bio->media->io_align ? bio->media->io_align : 1;
+  num_bytes = size << disk->log_sector_size;
+
+  if ((grub_addr_t) buf & (io_align - 1))
+    {
+      aligned_buf = grub_memalign (io_align, num_bytes);
+      if (! aligned_buf)
+	return GRUB_EFI_OUT_OF_RESOURCES;
+      if (wr)
+	grub_memcpy (aligned_buf, buf, num_bytes);
+    }
+  else
+    {
+      aligned_buf = buf;
+    }
+
+  status =  efi_call_5 ((wr ? bio->write_blocks : bio->read_blocks), bio,
+			bio->media->media_id, (grub_efi_uint64_t) sector,
+			(grub_efi_uintn_t) num_bytes, aligned_buf);
+
+  if ((grub_addr_t) buf & (io_align - 1))
+    {
+      if (!wr)
+	grub_memcpy (buf, aligned_buf, num_bytes);
+      grub_free (aligned_buf);
+    }
+
+  return status;
 }
 
 static grub_err_t
-- 
2.1.4


