Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1exddM-0006WR-IN
	for mharc-grub-devel@gnu.org; Sun, 18 Mar 2018 15:06:20 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33121)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1exddK-0006Tu-4T
	for grub-devel@gnu.org; Sun, 18 Mar 2018 15:06:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1exddJ-0007xL-2f
	for grub-devel@gnu.org; Sun, 18 Mar 2018 15:06:18 -0400
Received: from mail-pl0-x242.google.com ([2607:f8b0:400e:c01::242]:44353)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <nvinson234@gmail.com>)
	id 1exddI-0007ws-Sb
	for grub-devel@gnu.org; Sun, 18 Mar 2018 15:06:16 -0400
Received: by mail-pl0-x242.google.com with SMTP id 9-v6so8922810ple.11
	for <grub-devel@gnu.org>; Sun, 18 Mar 2018 12:06:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:to:subject:date:message-id:in-reply-to:references:in-reply-to
	:references; bh=6/nmFjaKBi4LdSfNbp1BuTM2pZmOQm1oHXe/I7pMBIw=;
	b=S42am+4JCpnE3tkZpvfw0preL5DB8BCSywqeMBWo1FtCJH8y/8jaKU/KLjxbGohWCk
	rhIBhU69p1OuJuDdO84iFHiXblPuyQBpTAilx6+BxIhQYptuhcQ0Kpqfw64xRbptJ2mt
	iw4YszpmrGYDfq2ooMu0gJHfscIC3U1y6iUXWZGpsFGs/297+PIN9IX//BgxTX3P1nXj
	vdowrLZC2M19F9s0LwWpaIShORN9ZVqslsZu7ZIvwZdzI5JkvPLJkjMlTiNhr1fFnRzp
	FYhhMUk6hVSXFmGchXf9Xv1jXkGnmmdWQHCdTWiK7j/NYvEuHHGXI80zeg/kHHVaOd3R
	sJGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:subject:date:message-id:in-reply-to
	:references:in-reply-to:references;
	bh=6/nmFjaKBi4LdSfNbp1BuTM2pZmOQm1oHXe/I7pMBIw=;
	b=imgstgaf+gVFBae4tXzScdXCkFudGKQJmbzwIY6vGY29FC6yAtmbfe/bmbGlDuWysY
	75Jzs6PsC/4P9kUtCubIuFHbnGCT63eVM5rP2UvIQgBj1tm7KpPB7fqd/oUGceJSIOTn
	LUuW3P7I64Xg9T3i1Z7HyV2A9SeDhvBxt+HUHI0TaQPqdczqdvr0x000M6KvkRAGerkr
	BKqoho+xAb7iYVfojKEVtbSyIRKdub9bigbyZBdhUa/uSYq0eTvKi7wYbTyZL+Xam05u
	01DHI0dF6Ng7+Csx7IYAd2Z8cd/f3+vQyHEUtqtQjCiFIqroPh8dXh5Eb3cPSATVZsIE
	jnkg==
X-Gm-Message-State: AElRT7E4O8L3gzzhDPu1uFkvjrjSOxEwXmEGPdyTm3/eIy4pnPJLkHl6
	Vn5dGftTp4mtV5YJNQMDdUuo+Q==
X-Google-Smtp-Source: AG47ELsLiKYupuw83p/ZmjCA2LwW9mDLZ7LPb17FFMcQxGu2L4wNizI6d4wMFkV7JGS5Vq7lYBmqGw==
X-Received: by 2002:a17:902:a709:: with SMTP id
	w9-v6mr6207649plq.378.1521399975539; 
	Sun, 18 Mar 2018 12:06:15 -0700 (PDT)
Received: from localhost.localdomain ([2601:602:9c01:e86a:2ec2:3a19:cd81:76ab])
	by smtp.googlemail.com with ESMTPSA id
	188sm18706437pfe.93.2018.03.18.12.06.13 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 18 Mar 2018 12:06:13 -0700 (PDT)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Subject: [GRUB PARTUUID PATCH V6 3/4] Add PARTUUID detection support to
	grub-probe
Date: Sun, 18 Mar 2018 12:06:02 -0700
Message-Id: <ab074447c01db4fefa0cab2361b0c53a9aeb3a78.1521398887.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.16.2
In-Reply-To: <cover.1521398887.git.nvinson234@gmail.com>
References: <cover.1521398887.git.nvinson234@gmail.com>
In-Reply-To: <cover.1521398887.git.nvinson234@gmail.com>
References: <cover.1521398887.git.nvinson234@gmail.com>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400e:c01::242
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
X-List-Received-Date: Sun, 18 Mar 2018 19:06:19 -0000

Add PARTUUID detection support grub-probe for MBR and GPT partition
schemes.

Signed-off-by: Nicholas Vinson <nvinson234@gmail.com>
---
 util/grub-probe.c | 51 +++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)

diff --git a/util/grub-probe.c b/util/grub-probe.c
index 21cb80fbe..0ae73c591 100644
--- a/util/grub-probe.c
+++ b/util/grub-probe.c
@@ -28,6 +28,7 @@
 #include <grub/partition.h>
 #include <grub/msdos_partition.h>
 #include <grub/gpt_partition.h>
+#include <grub/i386/pc/boot.h>
 #include <grub/emu/hostdisk.h>
 #include <grub/emu/getroot.h>
 #include <grub/term.h>
@@ -62,6 +63,7 @@ enum {
   PRINT_DRIVE,
   PRINT_DEVICE,
   PRINT_PARTMAP,
+  PRINT_PARTUUID,
   PRINT_ABSTRACTION,
   PRINT_CRYPTODISK_UUID,
   PRINT_HINT_STR,
@@ -85,6 +87,7 @@ static const char *targets[] =
     [PRINT_DRIVE]              = "drive",
     [PRINT_DEVICE]             = "device",
     [PRINT_PARTMAP]            = "partmap",
+    [PRINT_PARTUUID]           = "partuuid",
     [PRINT_ABSTRACTION]        = "abstraction",
     [PRINT_CRYPTODISK_UUID]    = "cryptodisk_uuid",
     [PRINT_HINT_STR]           = "hints_string",
@@ -181,6 +184,48 @@ probe_partmap (grub_disk_t disk, char delim)
     }
 }
 
+static void
+probe_partuuid (grub_disk_t disk, char delim)
+{
+  /*
+   * Nested partitions not supported for now.
+   * Non-nested partitions must have disk->partition->parent == NULL
+   */
+  if (disk->partition && disk->partition->parent == NULL)
+    {
+      if (strcmp(disk->partition->partmap->name, "msdos") == 0)
+	{
+	    /*
+	     * The partition GUID for MSDOS is the partition number (starting
+	     * with 1) prepended with the NT disk signature.
+	     */
+            grub_uint32_t nt_disk_sig;
+	    grub_partition_t p = disk->partition;
+	    disk->partition = p->parent;
+
+	    if (grub_disk_read (disk, 0, GRUB_BOOT_MACHINE_WINDOWS_NT_MAGIC,
+				sizeof(nt_disk_sig), &nt_disk_sig) == 0)
+
+		grub_printf ("%08x-%02x",
+			     grub_le_to_cpu32(nt_disk_sig), 1 + p->number);
+	    disk->partition = p;
+	}
+      else if (strcmp(disk->partition->partmap->name, "gpt") == 0)
+	{
+	  grub_partition_t p = disk->partition;
+	  struct grub_gpt_partentry gptdata;
+
+	  disk->partition = p->parent;
+
+	  if (grub_disk_read (disk, p->offset, p->index,
+			      sizeof(gptdata), &gptdata) == 0)
+	    print_gpt_guid(gptdata.guid);
+
+	  disk->partition = p;
+	}
+    }
+}
+
 static void
 probe_cryptodisk_uuid (grub_disk_t disk, char delim)
 {
@@ -635,6 +680,12 @@ probe (const char *path, char **device_names, char delim)
 	/* Check if dev->disk itself is contained in a partmap.  */
 	probe_partmap (dev->disk, delim);
 
+      else if (print == PRINT_PARTUUID)
+	{
+	  probe_partuuid (dev->disk, delim);
+	  putchar (delim);
+	}
+
       else if (print == PRINT_MSDOS_PARTTYPE)
 	{
 	  if (dev->disk->partition
-- 
2.16.2


