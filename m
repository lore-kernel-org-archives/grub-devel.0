Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f0hmG-0007U1-IH
	for mharc-grub-devel@gnu.org; Tue, 27 Mar 2018 02:08:12 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43612)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1f0hmE-0007SK-31
	for grub-devel@gnu.org; Tue, 27 Mar 2018 02:08:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1f0hmD-0005ou-6j
	for grub-devel@gnu.org; Tue, 27 Mar 2018 02:08:10 -0400
Received: from mail-io0-x242.google.com ([2607:f8b0:4001:c06::242]:37221)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <nvinson234@gmail.com>)
	id 1f0hmD-0005oX-25
	for grub-devel@gnu.org; Tue, 27 Mar 2018 02:08:09 -0400
Received: by mail-io0-x242.google.com with SMTP id y128so26126645iod.4
	for <grub-devel@gnu.org>; Mon, 26 Mar 2018 23:08:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:to:subject:date:message-id:in-reply-to:references:in-reply-to
	:references; bh=Qb0depy72piio0OZa43cmikaA6EAZSP5OKyewpI8BVo=;
	b=fBk0wmnZ8HveDd7pEDwDlLr4qGh+bBtDAzb4VK7G6xfCalYu27clkh0JEwsC2PQCgc
	Pypfx1hgy3YPeve3O5rgq1vEXMC+xqlYhuXupk+VfhLKguG114Ia4eIvj7qFc0cybdut
	DW23a0ZU5x9TY/Ai9cY4ppgmwondZFwb+IUXfGnUyVpPygsW2TXT7DDhG4gs5n0aSMvc
	LXK9UgmBlhflr78FXeGg53QtwWiUXkWQDGjQTulOEpTJQ1P5xc+FfRhmNF9bL+F7wdFE
	/ea2iyr7VJZK6f7bn1S4Rdt2d7t1k+7/ZkVdWDGoYN82n+DF9vKzE6aWYYiLJgT71d1b
	J3lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:subject:date:message-id:in-reply-to
	:references:in-reply-to:references;
	bh=Qb0depy72piio0OZa43cmikaA6EAZSP5OKyewpI8BVo=;
	b=FEe3TomktNI8wACERFYAtQAbUrkHArSCNffPy2GNosiQ1zV0yZR/JXQZLz4rZt95sq
	D+33NlM5n+uTFQlyuTu9YOZDRvq2VgkKmKoCSnKv4dA0rMVp3aWbMl1SW+Z9Acs27ZIB
	LAxfiAaGG3A1cNUKAzCN5tG1nO8dHjnpAddM09+x0vdFfpERNmTpeC3NfwTBcXwRfA1v
	9JprVbRJrAlzuPu4HU94+NpyOdLe4MhU3oC7qpWzQyQ+2LQUP3/wpJsnYhZlic9MlWFZ
	W01NOrrVcWqwUrUCRzfV2kpCrf13a+Kj00iWRNl20lx7QiyiynAvoTL9U+rznfkGgDUb
	S+Hg==
X-Gm-Message-State: AElRT7F4JhTH49rpZauRm7FV/udYNFT3rT8PToH7LWC0x+KUAxdk/6m6
	xWUH/blr4GU5Sxo2O+AfYvw5Ug==
X-Google-Smtp-Source: AG47ELs7LtlUdawBNza6MWMQE6aEFDXbfvTeqF9AnTA8TDw/zoX9hVrq07EkEwZeVXU8cQKg04U0tA==
X-Received: by 10.107.21.131 with SMTP id 125mr43870141iov.74.1522130888073;
	Mon, 26 Mar 2018 23:08:08 -0700 (PDT)
Received: from localhost.localdomain ([2601:602:9c01:e86a:2ec2:3a19:cd81:76ab])
	by smtp.googlemail.com with ESMTPSA id
	t24sm275493iob.41.2018.03.26.23.08.06 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 26 Mar 2018 23:08:07 -0700 (PDT)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Subject: [GRUB PARTUUID PATCH V7 2/4] Update grub_gpt_partentry
Date: Mon, 26 Mar 2018 23:07:57 -0700
Message-Id: <eb924e57c3d6535e60a1e11defeeacc1ed07908d.1522128915.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.16.3
In-Reply-To: <cover.1522128915.git.nvinson234@gmail.com>
References: <cover.1522128915.git.nvinson234@gmail.com>
In-Reply-To: <cover.1522128915.git.nvinson234@gmail.com>
References: <cover.1522128915.git.nvinson234@gmail.com>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4001:c06::242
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
X-List-Received-Date: Tue, 27 Mar 2018 06:08:11 -0000

Rename grub_gpt_part_type to grub_gpt_part_guid and update
grub_gpt_partentry to use this type for both the partition type GUID
string and the partition GUID string entries.  This change ensures that
the two GUID fields are handled more consistently and helps to simplify
the changes needed to add Linux partition GUID support.

Signed-off-by: Nicholas Vinson <nvinson234@gmail.com>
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


