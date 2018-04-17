Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f8JII-0007Pc-Nv
	for mharc-grub-devel@gnu.org; Tue, 17 Apr 2018 01:36:42 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33152)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1f8JIG-0007Nr-HQ
	for grub-devel@gnu.org; Tue, 17 Apr 2018 01:36:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1f8JIF-00072k-FR
	for grub-devel@gnu.org; Tue, 17 Apr 2018 01:36:40 -0400
Received: from mail-pl0-x244.google.com ([2607:f8b0:400e:c01::244]:38223)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <nvinson234@gmail.com>)
	id 1f8JIF-00071d-A3
	for grub-devel@gnu.org; Tue, 17 Apr 2018 01:36:39 -0400
Received: by mail-pl0-x244.google.com with SMTP id c7-v6so11362156plr.5
	for <grub-devel@gnu.org>; Mon, 16 Apr 2018 22:36:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:to:subject:date:message-id:in-reply-to:references:in-reply-to
	:references; bh=9hQZ2ECAQJzTdUfu9iDTyxCSikb66PupEKug5NUIG6Y=;
	b=LovwkIqJXeFOAJKxYoC5oWw/KE23iBPydch6EsPX30YjbIXvYrgXfQZvkhGNqtqwd/
	E5lsr1QoV9G8ZMNvsQLqV6fs9v/s4ZrpG9nXKs9gRB53Vd8+yWYy9cwrgl7stIdlXJMH
	Lanu07GKVxHZyQxTk4dM7Elw9jrxZ9cRIwdqG1AMpqF1xPvHDmfiWhUY7ff3ItPp+Rnq
	uGQ4EqH6dxMuvSDeN97ELgt0fJB3nEubaaOOn9QTUzfd1UUcckanqQGrZwUTJRPB0reO
	rwRhNDPhyZkBMaXGEocLM7rjcJxWw1H+urh+UlS6a09TC0yCzHp5t25UfiimaJlbCx0v
	BsLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:subject:date:message-id:in-reply-to
	:references:in-reply-to:references;
	bh=9hQZ2ECAQJzTdUfu9iDTyxCSikb66PupEKug5NUIG6Y=;
	b=Jt9DuBbK3Jjgpb8NqincoRiEbOUOpWTTrESRHMBGjvRyKRWp3pDmro3RP4OCYv8Jff
	fXY6BesjAGgHf694DrewzRH0Hp5JSsI+OXLG1TbKzTugK6Oh/9Uk+2ZoqZ2FpJu0Rwx2
	uQUIjTQytYo9i5ORpuYXrD+ktYF4ZQw2sDFKKKn5CGXrMdriJ1l2+0/N+/SFMCD3dC/X
	MpH1JV4PnfFoQRlyznVl9wwO6WFuRvIblpvhIgFfZmHgmREfePqeYceq5RauIQAfMmsU
	pl3fLn0FMGPhBL/obyp941QtmvFtpbOtr9AU6hai/mJMpxnNUD+cxQ2TGPgVNED9Snge
	RmnA==
X-Gm-Message-State: ALQs6tCiRasNr/b53OvRbu1XgMzzs+UoI9f/NAbd6yl90eUp2msdXW8j
	fZUigKhv4/JJ9HWT7v+NzPo6Fw==
X-Google-Smtp-Source: AIpwx4+3mVwSNcdFijrssHo/3pguG96Q2jcGdw49vy3nd/N6QEqd/Pi8Zq/AGG+oV6FotMPSuyVU+Q==
X-Received: by 2002:a17:902:1744:: with SMTP id
	i62-v6mr759092pli.62.1523943397941; 
	Mon, 16 Apr 2018 22:36:37 -0700 (PDT)
Received: from localhost.localdomain ([2601:602:9c01:e86a:2ec2:3a19:cd81:76ab])
	by smtp.googlemail.com with ESMTPSA id
	f12sm23022435pgr.37.2018.04.16.22.36.36 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 16 Apr 2018 22:36:37 -0700 (PDT)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Subject: [GRUB PARTUUID PATCH V10 2/4] Update grub_gpt_partentry
Date: Mon, 16 Apr 2018 22:36:24 -0700
Message-Id: <a72d662264b4733478078c50a4582410aa9f2c30.1523852846.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.17.0
In-Reply-To: <cover.1523852846.git.nvinson234@gmail.com>
References: <cover.1523852846.git.nvinson234@gmail.com>
In-Reply-To: <cover.1523852846.git.nvinson234@gmail.com>
References: <cover.1523852846.git.nvinson234@gmail.com>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400e:c01::244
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
X-List-Received-Date: Tue, 17 Apr 2018 05:36:41 -0000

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
index 9668a68c3..7a93f4329 100644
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
 } GRUB_PACKED;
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
2.17.0


