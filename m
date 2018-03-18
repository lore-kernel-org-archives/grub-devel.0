Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1exddK-0006Tn-2Q
	for mharc-grub-devel@gnu.org; Sun, 18 Mar 2018 15:06:18 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33109)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1exddI-0006SF-6q
	for grub-devel@gnu.org; Sun, 18 Mar 2018 15:06:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1exddH-0007vU-68
	for grub-devel@gnu.org; Sun, 18 Mar 2018 15:06:16 -0400
Received: from mail-pl0-x243.google.com ([2607:f8b0:400e:c01::243]:32824)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <nvinson234@gmail.com>)
	id 1exddH-0007ts-0K
	for grub-devel@gnu.org; Sun, 18 Mar 2018 15:06:15 -0400
Received: by mail-pl0-x243.google.com with SMTP id c11-v6so8922666plo.0
	for <grub-devel@gnu.org>; Sun, 18 Mar 2018 12:06:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:to:subject:date:message-id:in-reply-to:references:in-reply-to
	:references; bh=ao9XlIiHlPxeNyIOKXGDqO3M+PzhB4GdU4ZVKs7R9ik=;
	b=oVmJKDnTGGpyymVnxDO3yWJFE3VsgHcpQxSYkePtp9rCQG2qsMgLQ5Y8nOFxhiDSza
	2KfaxTWSb87cRPHaq5gnTcKb0yt1v67b38qf3b2rOUaVzuPuZWxjtYwW0/vjY1jZMoWx
	N09IRga7rL1a6wuid4gm7r+TaeuVKywS41Tjn+RbG24c0lLvHqBCL70vvBbqygXaafhJ
	keqU8dBbiavZmUHV1t5OScEr2GJxhzwvP71ohBxyuJAX+2h8qfoOfs9ECH/YNek8LiPB
	toZpo40weTe2nsX5evgiA7tb/gFADQDseL8snry/XCj4s91/jO/TFKHFNeQd79Rjhbwm
	5JDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:subject:date:message-id:in-reply-to
	:references:in-reply-to:references;
	bh=ao9XlIiHlPxeNyIOKXGDqO3M+PzhB4GdU4ZVKs7R9ik=;
	b=TV2rijilp2fB6NF+SxZbOL0J441ttjGR0k+iPVL1uO1EBXhmetehGoYWXpjnUVQk4h
	eJLfWENQH/NJVTqeGjw3P/EtjqWwHawh01AGCtWszejUSbTPBIL+j8XfzinzmXKFNZhU
	3a3yI6GLvJEXFMOuCG8thESIDVm+xmZaKEE5vSkkW6uT+b5qtd69YcOanfPqZOYxxuZ1
	0q3yKOPLDNZvL04xE7x1akcXEefBOfWEwc3llbrPVw9dT+DbWSCXL9SinNFqYiSkzZLL
	eTwsuqfG7m0K+kzuDJh4LIHVRBp0n1FAaRch5LfPUrgtrC/p7nEQcHjpSh3F+bF9e/n1
	WUPw==
X-Gm-Message-State: AElRT7F1LB0Q5KIWMiSlVS7d11DGpx+WEX8nX0eAwed8jmCq5o8nV4ic
	B+XmzL0X+p4aUD/uUyxXmWiuUQ==
X-Google-Smtp-Source: AG47ELu7QdQm+9ey4P4WOTLhP0D1L7wUZ1ghDNVrarKVru5MKq552kYLfcU+koKuF4VRYA967aIW6g==
X-Received: by 2002:a17:902:8f97:: with SMTP id
	z23-v6mr9804082plo.162.1521399973617; 
	Sun, 18 Mar 2018 12:06:13 -0700 (PDT)
Received: from localhost.localdomain ([2601:602:9c01:e86a:2ec2:3a19:cd81:76ab])
	by smtp.googlemail.com with ESMTPSA id
	188sm18706437pfe.93.2018.03.18.12.06.12 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 18 Mar 2018 12:06:12 -0700 (PDT)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Subject: [GRUB PARTUUID PATCH V6 2/4] Update grub_gpt_partentry
Date: Sun, 18 Mar 2018 12:06:01 -0700
Message-Id: <8bf18a31f2dc5b745573e925a70ffde8956f6fb0.1521398887.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.16.2
In-Reply-To: <cover.1521398887.git.nvinson234@gmail.com>
References: <cover.1521398887.git.nvinson234@gmail.com>
In-Reply-To: <cover.1521398887.git.nvinson234@gmail.com>
References: <cover.1521398887.git.nvinson234@gmail.com>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400e:c01::243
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
X-List-Received-Date: Sun, 18 Mar 2018 19:06:17 -0000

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
2.16.2


