Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dO1Ro-0006Ve-1I
	for mharc-grub-devel@gnu.org; Thu, 22 Jun 2017 08:42:56 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45154)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pali.rohar@gmail.com>) id 1dO1Rl-0006Rs-9B
	for grub-devel@gnu.org; Thu, 22 Jun 2017 08:42:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pali.rohar@gmail.com>) id 1dO1Rh-0005xH-9Y
	for grub-devel@gnu.org; Thu, 22 Jun 2017 08:42:53 -0400
Received: from mail-wr0-x241.google.com ([2a00:1450:400c:c0c::241]:35304)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <pali.rohar@gmail.com>)
	id 1dO1Rh-0005wz-0i
	for grub-devel@gnu.org; Thu, 22 Jun 2017 08:42:49 -0400
Received: by mail-wr0-x241.google.com with SMTP id z45so4414115wrb.2
	for <grub-devel@gnu.org>; Thu, 22 Jun 2017 05:42:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:to:cc:subject:date:message-id:in-reply-to:references:reply-to;
	bh=E48iAjxhqZ/68RdwLRGdkoizxluJ4YmVWUEQWtebrA4=;
	b=E2fmaRSpaqkMI/6Hu5134hVoNMP98doqZbpOSgwgt15i84lm3YQfIVAmGAc0y6/Vn0
	INhx0tRT8iNFXMZ3wuujqH3iyG5RXmITWlKmidmUwATRPZc231mydHZscfoJ23/poCcW
	lGWK9SMhC4ggWpzOXbDhl245rm20Q5ZUF4C+Uh+uBZt0GPTB9kUDUh1jdFTNY2GyNIBu
	cZDNMk6WdwAZMMNeWXC0DmgCV56vtLz4okGW+FQCQtqqC5XQtBMgOw6e1XSaZGNOy7Lj
	QPa4pmV1GnQ7iq3SL+8xq3dYniNXFao41rDrI0UTtHQJ7OaBFc1a2D8cZ60uDI7X3kzA
	OYaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references:reply-to;
	bh=E48iAjxhqZ/68RdwLRGdkoizxluJ4YmVWUEQWtebrA4=;
	b=sUmUBXmYc+R5lqXz6VBPo7FNRtm+ct7VwTW6LcTU/oNRmEitdGa6Qtz+gX75WgR9aH
	3bNOrRX08eZdAMpsICX9y1T424x3u8zYgE+5ixSu20GKiYaKnAcoMhG4zhXaFZLoHOxI
	ZAmr0kit/w2imcSXEmLCv3JKuRAjtAPuYxu/tp4koiB+afVv4yFEAH9VAfEoVtgHmaSB
	hRvVIByyqL//TT+KPFHCF48K08wvqben10sdxc/LOS3EKKeB4AfpqZdZWCuEArkBhBcC
	3Z+RgM4uzK1+U0mIEJ288zuZiHDiXcbPtxpH5BiGwknjNvRO3kAm+CuauXuaB6kudZWR
	qwLw==
X-Gm-Message-State: AKS2vOxUuh8jII8ONel5XUMdA2LhmavToldsikAu3KDw316xTehp6x9M
	QaTAKhcSmlcHL5FF
X-Received: by 10.223.147.132 with SMTP id 4mr2033035wrp.107.1498135367451;
	Thu, 22 Jun 2017 05:42:47 -0700 (PDT)
Received: from localhost.localdomain (ip-88-212-34-237.antik.sk.
	[88.212.34.237])
	by smtp.gmail.com with ESMTPSA id 2sm657604wrn.24.2017.06.22.05.42.45
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 22 Jun 2017 05:42:46 -0700 (PDT)
From: =?UTF-8?q?Pali=20Roh=C3=A1r?= <pali.rohar@gmail.com>
To: grub-devel@gnu.org
Cc: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali.rohar@gmail.com>
Subject: [PATCH v2] * grub-core/fs/udf.c: Add support for UUID
Date: Thu, 22 Jun 2017 14:42:16 +0200
Message-Id: <1498135336-12098-1-git-send-email-pali.rohar@gmail.com>
X-Mailer: git-send-email 1.7.9.5
In-Reply-To: <1491849330-10140-1-git-send-email-pali.rohar@gmail.com>
References: <1491849330-10140-1-git-send-email-pali.rohar@gmail.com>
Reply-To: =?UTF-8?q?Pali=20Roh=C3=A1r?= <pali.rohar@gmail.com>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c0c::241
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
X-List-Received-Date: Thu, 22 Jun 2017 12:42:54 -0000

Use same algorithm as in libblkid from util-linux v2.30.

1. Take first 16 bytes from UTF-8 encoded string of VolumeSetIdentifier
2. If all bytes are hexadecimal digits, convert to lowercase and use as UUID
3. If first 8 bytes are not all hexadecimal digits, convert those 8 bytes
   to their hexadecimal representation, resulting in 16 bytes for UUID
4. Otherwise, compose UUID from two parts:
   1. part: converted first 8 bytes (which are hexadecimal digits) to lowercase
   2. part: encoded following 4 bytes to their hexadecimal representation (16 bytes)

So UUID would always have 16 hexadecimal digits in lowercase variant.

According to UDF specification, first 16 Unicode characters of
VolumeSetIdentifier should be unique value and first 8 should be
hexadecimal characters.

In most cases all 16 characters are hexadecimal, but e.g. MS Windows
format.exe set only first 8 as hexadecimal and remaining as fixed
(non-unique) which violates specification.
---
Changes since v1:
* Fixed handling strings in 8 bit OSTA compressed Unicode format
* Use xdigit instead of alnum
* Compatibility with blkid from util-linux v2.30
---
 grub-core/fs/udf.c |  121 +++++++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 120 insertions(+), 1 deletion(-)

diff --git a/grub-core/fs/udf.c b/grub-core/fs/udf.c
index e7a4d4e..ce12a49 100644
--- a/grub-core/fs/udf.c
+++ b/grub-core/fs/udf.c
@@ -321,6 +321,32 @@ struct grub_udf_partmap
   };
 } GRUB_PACKED;
 
+struct grub_udf_pvd
+{
+  struct grub_udf_tag tag;
+  grub_uint32_t seq_num;
+  grub_uint32_t pvd_num;
+  grub_uint8_t ident[32];
+  grub_uint16_t vol_seq_num;
+  grub_uint16_t max_vol_seq_num;
+  grub_uint16_t interchange_level;
+  grub_uint16_t max_interchange_level;
+  grub_uint32_t charset_list;
+  grub_uint32_t max_charset_list;
+  grub_uint8_t volset_ident[128];
+  struct grub_udf_charspec desc_charset;
+  struct grub_udf_charspec expl_charset;
+  struct grub_udf_extent_ad vol_abstract;
+  struct grub_udf_extent_ad vol_copyright;
+  struct grub_udf_regid app_ident;
+  struct grub_udf_timestamp recording_time;
+  struct grub_udf_regid imp_ident;
+  grub_uint8_t imp_use[64];
+  grub_uint32_t pred_vds_loc;
+  grub_uint16_t flags;
+  grub_uint8_t reserved[22];
+} GRUB_PACKED;
+
 struct grub_udf_lvd
 {
   struct grub_udf_tag tag;
@@ -348,6 +374,7 @@ struct grub_udf_aed
 struct grub_udf_data
 {
   grub_disk_t disk;
+  struct grub_udf_pvd pvd;
   struct grub_udf_lvd lvd;
   struct grub_udf_pd pds[GRUB_UDF_MAX_PDS];
   struct grub_udf_partmap *pms[GRUB_UDF_MAX_PMS];
@@ -692,7 +719,17 @@ grub_udf_mount (grub_disk_t disk)
 	}
 
       tag.tag_ident = U16 (tag.tag_ident);
-      if (tag.tag_ident == GRUB_UDF_TAG_IDENT_PD)
+      if (tag.tag_ident == GRUB_UDF_TAG_IDENT_PVD)
+	{
+	  if (grub_disk_read (disk, block << lbshift, 0,
+			      sizeof (struct grub_udf_pvd),
+			      &data->pvd))
+	    {
+	      grub_error (GRUB_ERR_BAD_FS, "not an UDF filesystem");
+	      goto fail;
+	    }
+	}
+      else if (tag.tag_ident == GRUB_UDF_TAG_IDENT_PD)
 	{
 	  if (data->npd >= GRUB_UDF_MAX_PDS)
 	    {
@@ -1225,6 +1262,87 @@ grub_udf_label (grub_device_t device, char **label)
   return grub_errno;
 }
 
+static char *
+gen_uuid_from_volset (char *volset_ident)
+{
+  grub_size_t i;
+  grub_size_t len;
+  grub_size_t nonhexpos;
+  grub_uint8_t buf[17];
+  char *uuid;
+
+  len = grub_strlen (volset_ident);
+  if (len < 8)
+    return NULL;
+
+  uuid = grub_malloc (17);
+  if (!uuid)
+    return NULL;
+
+  if (len > 16)
+    len = 16;
+
+  grub_memset (buf, 0, sizeof (buf));
+  grub_memcpy (buf, volset_ident, len);
+
+  nonhexpos = 16;
+  for (i = 0; i < 16; ++i)
+    {
+      if (!grub_isxdigit (buf[i]))
+        {
+          nonhexpos = i;
+          break;
+        }
+    }
+
+  if (nonhexpos < 8)
+    {
+      grub_snprintf (uuid, 17, "%02x%02x%02x%02x%02x%02x%02x%02x",
+                    buf[0], buf[1], buf[2], buf[3],
+                    buf[4], buf[5], buf[6], buf[7]);
+    }
+  else if (nonhexpos < 16)
+    {
+      for (i = 0; i < 8; ++i)
+        uuid[i] = grub_tolower (buf[i]);
+      grub_snprintf (uuid+8, 9, "%02x%02x%02x%02x",
+                    buf[8], buf[9], buf[10], buf[11]);
+    }
+  else
+    {
+      for (i = 0; i < 16; ++i)
+        uuid[i] = grub_tolower (buf[i]);
+      uuid[16] = 0;
+    }
+
+  return uuid;
+}
+
+static grub_err_t
+grub_udf_uuid (grub_device_t device, char **uuid)
+{
+  char *volset_ident;
+  struct grub_udf_data *data;
+  data = grub_udf_mount (device->disk);
+
+  if (data)
+    {
+      volset_ident = read_dstring (data->pvd.volset_ident, sizeof (data->pvd.volset_ident), 0);
+      if (volset_ident)
+        {
+          *uuid = gen_uuid_from_volset (volset_ident);
+          grub_free (volset_ident);
+        }
+      else
+        *uuid = 0;
+      grub_free (data);
+    }
+  else
+    *uuid = 0;
+
+  return grub_errno;
+}
+
 static struct grub_fs grub_udf_fs = {
   .name = "udf",
   .dir = grub_udf_dir,
@@ -1232,6 +1350,7 @@ static struct grub_fs grub_udf_fs = {
   .read = grub_udf_read,
   .close = grub_udf_close,
   .label = grub_udf_label,
+  .uuid = grub_udf_uuid,
 #ifdef GRUB_UTIL
   .reserved_first_sector = 1,
   .blocklist_install = 1,
-- 
1.7.9.5


