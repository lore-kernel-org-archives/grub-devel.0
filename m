Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f1D4a-0003Bd-Ql
	for mharc-grub-devel@gnu.org; Wed, 28 Mar 2018 11:33:12 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56558)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1f1D4W-00039B-Ls
	for grub-devel@gnu.org; Wed, 28 Mar 2018 11:33:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1f1D4V-0007bA-HK
	for grub-devel@gnu.org; Wed, 28 Mar 2018 11:33:08 -0400
Received: from mail-pf0-x241.google.com ([2607:f8b0:400e:c00::241]:38230)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <nvinson234@gmail.com>)
	id 1f1D4V-0007aU-B2
	for grub-devel@gnu.org; Wed, 28 Mar 2018 11:33:07 -0400
Received: by mail-pf0-x241.google.com with SMTP id y69so1111437pfb.5
	for <grub-devel@gnu.org>; Wed, 28 Mar 2018 08:33:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:to:subject:date:message-id:in-reply-to:references:in-reply-to
	:references; bh=FjsMKbS6PQ/BmFD1phjrjG0tge9bJjd3xXHQokbrylo=;
	b=lzZs4wRL4VSL6oZIz1hnCHhR6mHehivxPo9mbWcBRYyt8ReW+9YpkFCOKPb9mTaiYf
	Qiq0fWxDovpxodQVjNBiZOjSzLJGLZWYtUxBvllFZ5UJWlhwJ88edYfPauophW9CCwBh
	dwCpLm+rNpvscYoHzrPkt7WZlK0h7D9tpa2ufTjn3uB2EHJIqSqOcR8MfQY0KrPKU+1i
	rtKhaipilCTe/NHQ4ErF78R4RcOP5d+1+juzPsc0cbOhfIbr+ZklIwFWk0T2Nv+loAwQ
	i0rLKVlPN/H+S1TCaATVscii4/+SiAJXoOLhjkVpgAoqqwwAmiBlYu80LmtH/92XaUCC
	NvFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:subject:date:message-id:in-reply-to
	:references:in-reply-to:references;
	bh=FjsMKbS6PQ/BmFD1phjrjG0tge9bJjd3xXHQokbrylo=;
	b=IgPKNZUF+9D7p8+Oz5pc6th/nyeZOKwwkJ9ipmYa/zQY/JdIKaupe9QmLBZV1v4CSh
	+oOCXPQEfI2RfwUp/pk3UIFDOqW7hbwyAW4g+O3sorWzVAgXrm+XRC18rl3XkToIeRV4
	oTlVwj7roQJm2yQ/vWCNG8YglqSGzjpRTard17PYBIV1CXJu8aQR8arQREMXU+R6KfVx
	MUCbSS1Umr1elvRsGAZavh9qNBFNQCS2vE2Fs98Dq1+rxG3MrrPcxpLWywptkoMQXr9j
	KVFDVMZ0VrqM7PPC2u6vzquR7cWU1/mJoFmIUZIj4e18aFztKW08P7cl4VpuMCE74esk
	l8sQ==
X-Gm-Message-State: AElRT7H6F55cgq3Af7cHpj0HtjcL36S2FWiSvA4+o1aUd1it1IrfHRtI
	GQ1L/g+UH4Ht26tsv69RnnPRlA==
X-Google-Smtp-Source: AIpwx4+YLR1x580MaPfOevtyhmp9qsmFqxdGh5EeSHdgV6Dk3TGweNsKIxlMuWBUZTQYDILLrx6clQ==
X-Received: by 10.101.69.198 with SMTP id m6mr2898356pgr.244.1522251185963;
	Wed, 28 Mar 2018 08:33:05 -0700 (PDT)
Received: from localhost.localdomain ([2601:602:9c01:e86a:2ec2:3a19:cd81:76ab])
	by smtp.googlemail.com with ESMTPSA id
	m185sm3887624pfc.88.2018.03.28.08.33.04 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Wed, 28 Mar 2018 08:33:05 -0700 (PDT)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Subject: [GRUB PARTUUID PATCH V8 2/4] Update grub_gpt_partentry
Date: Wed, 28 Mar 2018 08:32:52 -0700
Message-Id: <eb924e57c3d6535e60a1e11defeeacc1ed07908d.1522249571.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.16.3
In-Reply-To: <cover.1522249571.git.nvinson234@gmail.com>
References: <cover.1522249571.git.nvinson234@gmail.com>
In-Reply-To: <cover.1522249571.git.nvinson234@gmail.com>
References: <cover.1522249571.git.nvinson234@gmail.com>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400e:c00::241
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
X-List-Received-Date: Wed, 28 Mar 2018 15:33:09 -0000

Rename grub_gpt_part_type to grub_gpt_part_guid and update
grub_gpt_partentry to use this type for both the partition type GUID
string and the partition GUID string entries.  This change ensures that
the two GUID fields are handled more consistently and helps to simplify
the changes needed to add Linux partition GUID support.

Signed-off-by: Nicholas Vinson <nvinson234@gmail.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

---
 grub-core/disk/ldm.c         | 2 +-
 grub-core/partmap/gpt.c      | 4 ++--
 include/grub/gpt_partition.h | 8 ++++----
 util/grub-install.c          | 2 +-
 4 files changed, 8 insertions(+), 8 deletions(-)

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
index 690f180c5..78d0138cb 100644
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
-- 
2.16.3


