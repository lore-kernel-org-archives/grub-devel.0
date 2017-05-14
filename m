Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d9wLg-0001FU-Bm
	for mharc-grub-devel@gnu.org; Sun, 14 May 2017 12:26:24 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45336)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1d9wLe-0001Ex-Cw
	for grub-devel@gnu.org; Sun, 14 May 2017 12:26:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1d9wLd-0003ZL-9e
	for grub-devel@gnu.org; Sun, 14 May 2017 12:26:22 -0400
Received: from mail-pf0-x243.google.com ([2607:f8b0:400e:c00::243]:34230)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <nvinson234@gmail.com>)
	id 1d9wLd-0003Yp-1x
	for grub-devel@gnu.org; Sun, 14 May 2017 12:26:21 -0400
Received: by mail-pf0-x243.google.com with SMTP id w69so12781298pfk.1
	for <grub-devel@gnu.org>; Sun, 14 May 2017 09:26:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:to:cc:subject:date:message-id:in-reply-to:references
	:in-reply-to:references;
	bh=oHKfJ6wZW2NhKJii1+p1tyX1ahhTN6DugRD9YBYnJxI=;
	b=oyxmNPz2DHWX6TRsDu1GHdnFmOGEgvN6kPDzGmUhjoBrzulI5pryg0qxYnw48NAFff
	pgHbSzqJ83/N3jrv9Ec5aWcA2MqEKTHNrEBcaHgILDMwH7srYgw99EQF2s/I8Zec/4Uh
	ptSbmeMYNafcv4Z4CiYrSk6Wr80uy3mYHhG/FNmMM0RYc21egYs9KZ2uVdeOEizrv4VW
	Dgz/pAVjNJEHMinMw3gVzKcKKD30UPxQzWE9XdU8Wmo0e1jPb/5RfayPLArs0PkXvsl5
	02wh6L0dIgIdKX506ks/K3vYvjITrketPbeXtjMwZo5I0exqg7cEHCSE4xGFA5E2tbaA
	anCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references:in-reply-to:references;
	bh=oHKfJ6wZW2NhKJii1+p1tyX1ahhTN6DugRD9YBYnJxI=;
	b=mSzumk/pBG6TVS7waCJLxyk8AZsXSZYXntqzN+xmtYYs3trOCR0WH3TWqvm9qVXPWk
	8Dl5CJJnjW+hfnXoeMF2+du8/vmkD7Ctv2aGB0p77S1pd/Dx1XhbIBipIqvDIozTpi8Z
	VyqUcSdFm+RlzJa8n3DLQtO8uIZtu9QVlU9GnyAma1BrjoSQytvDs5UxbklElcN+TJds
	yrs20RrrSEQpQ6SXzxY6uF+QeSJ0ZExgSvzKqv2NIlS5QK9xhdPqX+8dmIrYYNSi2vsq
	AfB9lsuiNehkCbPolPKlx10j1BdaA20hAJv2/fol5nkR16/pRD3S64KHNlI3LBaF7u7C
	dWXQ==
X-Gm-Message-State: AODbwcBs5BLGEVKIE1ng5X4xsB5UKsRK6LvNynidRPE1XSMRV/5+PnIu
	2T+H1lu/bkLwvg==
X-Received: by 10.99.123.81 with SMTP id k17mr2048363pgn.125.1494779180018;
	Sun, 14 May 2017 09:26:20 -0700 (PDT)
Received: from localhost.localdomain ([2601:602:9c01:e86a:2ec2:3a19:cd81:76ab])
	by smtp.googlemail.com with ESMTPSA id
	s18sm16060921pfi.16.2017.05.14.09.26.18
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 14 May 2017 09:26:19 -0700 (PDT)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Cc: skenton@ou.edu
Subject: [GRUB PARTUUID PATCH V4 1/3] Update grub_gpt_partentry;
	centralize guid prints
Date: Sun, 14 May 2017 09:26:11 -0700
Message-Id: <33f70592223cbca01db470d9e89cb7a07cd0e1a1.1494742247.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.13.0
In-Reply-To: <cover.1494742247.git.nvinson234@gmail.com>
References: <cover.1494742247.git.nvinson234@gmail.com>
In-Reply-To: <cover.1494742247.git.nvinson234@gmail.com>
References: <cover.1494742247.git.nvinson234@gmail.com>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400e:c00::243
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
X-List-Received-Date: Sun, 14 May 2017 16:26:23 -0000

To help clean the code and simplify the code in util/grub-probe.c, this
patch renames grub_gpt_part_type to grub_gpt_part_guid and updates
grub_gpt_partentry to use this type for both the partition type GUID
string and the partition GUID string entries.

This patch also moves the GUID printing logic in util/grub-probe.c to a
separate function.  This change allows the partuuid logic in the next
commit to use the same printing logic without having to completely
duplicate it.
---
 grub-core/disk/ldm.c         |  2 +-
 grub-core/partmap/gpt.c      |  4 ++--
 include/grub/gpt_partition.h |  8 ++++----
 util/grub-install.c          |  2 +-
 util/grub-probe.c            | 30 +++++++++++++++---------------
 5 files changed, 23 insertions(+), 23 deletions(-)

diff --git a/grub-core/disk/ldm.c b/grub-core/disk/ldm.c
index 0f978ad05..2a22d2d6c 100644
--- a/grub-core/disk/ldm.c
+++ b/grub-core/disk/ldm.c
@@ -135,7 +135,7 @@ msdos_has_ldm_partition (grub_disk_t dsk)
   return has_ldm;
 }
 
-static const grub_gpt_part_type_t ldm_type = GRUB_GPT_PARTITION_TYPE_LDM;
+static const grub_gpt_part_guid_t ldm_type = GRUB_GPT_PARTITION_TYPE_LDM;
 
 /* Helper for gpt_ldm_sector.  */
 static int
diff --git a/grub-core/partmap/gpt.c b/grub-core/partmap/gpt.c
index 83bcba779..103f6796f 100644
--- a/grub-core/partmap/gpt.c
+++ b/grub-core/partmap/gpt.c
@@ -33,10 +33,10 @@ static grub_uint8_t grub_gpt_magic[8] =
     0x45, 0x46, 0x49, 0x20, 0x50, 0x41, 0x52, 0x54
   };
 
-static const grub_gpt_part_type_t grub_gpt_partition_type_empty = GRUB_GPT_PARTITION_TYPE_EMPTY;
+static const grub_gpt_part_guid_t grub_gpt_partition_type_empty = GRUB_GPT_PARTITION_TYPE_EMPTY;
 
 #ifdef GRUB_UTIL
-static const grub_gpt_part_type_t grub_gpt_partition_type_bios_boot = GRUB_GPT_PARTITION_TYPE_BIOS_BOOT;
+static const grub_gpt_part_guid_t grub_gpt_partition_type_bios_boot = GRUB_GPT_PARTITION_TYPE_BIOS_BOOT;
 #endif
 
 /* 512 << 7 = 65536 byte sectors.  */
diff --git a/include/grub/gpt_partition.h b/include/grub/gpt_partition.h
index 1b32f6725..354fe2246 100644
--- a/include/grub/gpt_partition.h
+++ b/include/grub/gpt_partition.h
@@ -22,14 +22,14 @@
 #include <grub/types.h>
 #include <grub/partition.h>
 
-struct grub_gpt_part_type
+struct grub_gpt_part_guid
 {
   grub_uint32_t data1;
   grub_uint16_t data2;
   grub_uint16_t data3;
   grub_uint8_t data4[8];
 } __attribute__ ((aligned(8)));
-typedef struct grub_gpt_part_type grub_gpt_part_type_t;
+typedef struct grub_gpt_part_guid grub_gpt_part_guid_t;
 
 #define GRUB_GPT_PARTITION_TYPE_EMPTY \
   { 0x0, 0x0, 0x0, \
@@ -70,8 +70,8 @@ struct grub_gpt_header
 
 struct grub_gpt_partentry
 {
-  grub_gpt_part_type_t type;
-  grub_uint8_t guid[16];
+  grub_gpt_part_guid_t type;
+  grub_gpt_part_guid_t guid;
   grub_uint64_t start;
   grub_uint64_t end;
   grub_uint64_t attrib;
diff --git a/util/grub-install.c b/util/grub-install.c
index 75e3e5ba6..5d139856c 100644
--- a/util/grub-install.c
+++ b/util/grub-install.c
@@ -714,7 +714,7 @@ is_prep_partition (grub_device_t dev)
       if (grub_disk_read (dev->disk, p->offset, p->index,
 			  sizeof (gptdata), &gptdata) == 0)
 	{
-	  const grub_gpt_part_type_t template = {
+	  const grub_gpt_part_guid_t template = {
 	    grub_cpu_to_le32_compile_time (0x9e1a2d38),
 	    grub_cpu_to_le16_compile_time (0xc612),
 	    grub_cpu_to_le16_compile_time (0x4316),
diff --git a/util/grub-probe.c b/util/grub-probe.c
index 8ac527d2f..21cb80fbe 100644
--- a/util/grub-probe.c
+++ b/util/grub-probe.c
@@ -129,6 +129,20 @@ get_targets_string (void)
   return str;
 }
 
+static int
+print_gpt_guid (grub_gpt_part_guid_t guid)
+{
+  guid.data1 = grub_le_to_cpu32 (guid.data1);
+  guid.data2 = grub_le_to_cpu16 (guid.data2);
+  guid.data3 = grub_le_to_cpu16 (guid.data3);
+
+  return grub_printf ("%08x-%04x-%04x-%02x%02x-%02x%02x%02x%02x%02x%02x",
+		      guid.data1, guid.data2, guid.data3, guid.data4[0],
+		      guid.data4[1], guid.data4[2], guid.data4[3],
+		      guid.data4[4], guid.data4[5], guid.data4[6],
+		      guid.data4[7]);
+}
+
 static void
 do_print (const char *x, void *data)
 {
@@ -641,21 +655,7 @@ probe (const char *path, char **device_names, char delim)
 
               if (grub_disk_read (dev->disk, p->offset, p->index,
                                   sizeof (gptdata), &gptdata) == 0)
-                {
-                  grub_gpt_part_type_t gpttype;
-                  gpttype.data1 = grub_le_to_cpu32 (gptdata.type.data1);
-                  gpttype.data2 = grub_le_to_cpu16 (gptdata.type.data2);
-                  gpttype.data3 = grub_le_to_cpu16 (gptdata.type.data3);
-                  grub_memcpy (gpttype.data4, gptdata.type.data4, 8);
-
-                  grub_printf ("%08x-%04x-%04x-%02x%02x-%02x%02x%02x%02x%02x%02x",
-                               gpttype.data1, gpttype.data2,
-                               gpttype.data3, gpttype.data4[0], 
-                               gpttype.data4[1], gpttype.data4[2],
-                               gpttype.data4[3], gpttype.data4[4],
-                               gpttype.data4[5], gpttype.data4[6],
-                               gpttype.data4[7]);
-                }
+		print_gpt_guid(gptdata.type);
               dev->disk->partition = p;
             }
           putchar (delim);
-- 
2.13.0


