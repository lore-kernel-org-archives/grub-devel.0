Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f0hmH-0007V9-Q4
	for mharc-grub-devel@gnu.org; Tue, 27 Mar 2018 02:08:13 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43623)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1f0hmF-0007TP-JW
	for grub-devel@gnu.org; Tue, 27 Mar 2018 02:08:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1f0hmE-0005pg-Jy
	for grub-devel@gnu.org; Tue, 27 Mar 2018 02:08:11 -0400
Received: from mail-it0-x244.google.com ([2607:f8b0:4001:c0b::244]:51577)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <nvinson234@gmail.com>)
	id 1f0hmE-0005pR-FO
	for grub-devel@gnu.org; Tue, 27 Mar 2018 02:08:10 -0400
Received: by mail-it0-x244.google.com with SMTP id j137-v6so13612808ita.1
	for <grub-devel@gnu.org>; Mon, 26 Mar 2018 23:08:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:to:subject:date:message-id:in-reply-to:references:in-reply-to
	:references; bh=0S5A79ovEXycBkFfIXF3xUedMe8019ZqedBZ8723biI=;
	b=CtSifnWHMqjmiRwWOEDdzbiAA9PWG06joYMBDqCHpzXEGFRaUvcY5NaFag3UXs9DRN
	MH/NPmGz5XhmV7ANJYY10FJ/mRc4Z89BpI8Q2wfdHfxYV7a/+S6qOZBTPGnHcAyHYwO7
	GEEMNxwSyn13g1b4SPep1pryhwtw/T+ikma4TZ2gZEq5BQOevl/PNYLIysvA9X8UKD9c
	we17lY4170igc0XQwokNEZePtR6K+ZR0gRwyYteFNJqticRxYRDle9XjF2fCY5l8+2VL
	gG9fpXuNRUaQ7NWJpHsQzHFKfK3qHuEfVKJnqby+ElkdG5vD5ZMg2pYfGGcL2/lkAd7t
	okLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:subject:date:message-id:in-reply-to
	:references:in-reply-to:references;
	bh=0S5A79ovEXycBkFfIXF3xUedMe8019ZqedBZ8723biI=;
	b=dvSokxwl/CHMUEkgPWAVhhzyU2SpWuliD9y9PJ3mhXLHfq9iMOH64HV+0bfLUDETSj
	lb5RpAq5S5tol03rpLQhX1QwIgnaR4cXLl0A7qE88rYVhVsnpBIrvW5L7SvA4svgwKMD
	+StruV7KnZvn1DfuVonwwJ+LoVKz16EiwSa8c9aYbnOrjJTGBZ8R0BJvnEcXUbyuMk6L
	TfGlPV97HkYpYOG40IGfwYq6v/j1wJdkq+CTXfndqGct4rrjJi0FxbAc01uNWzY9OUjS
	G6HbEyB9JrmDoNtjUhlLQtTXHMyswABRli213DoNXZkl0dpWPi8137SZRa8mhE6dPk7v
	fvEw==
X-Gm-Message-State: AElRT7Fek4jVPECk/MjsMKYbZb1b016+Rax0EfztCHnAuZBZvkOyV2CG
	U6eE3OQy4CCteLIsBqNxMZZluA==
X-Google-Smtp-Source: AG47ELvEFM5AldjQPUnuPsJ9zsaHg8mPv1cnkl4lMv2NFZlP07ml71yzpea8StWZw8stYNaNsiAM0A==
X-Received: by 2002:a24:2595:: with SMTP id
	g143-v6mr25976368itg.85.1522130889506; 
	Mon, 26 Mar 2018 23:08:09 -0700 (PDT)
Received: from localhost.localdomain ([2601:602:9c01:e86a:2ec2:3a19:cd81:76ab])
	by smtp.googlemail.com with ESMTPSA id
	t24sm275493iob.41.2018.03.26.23.08.08 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 26 Mar 2018 23:08:08 -0700 (PDT)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Subject: [GRUB PARTUUID PATCH V7 3/4] Add PARTUUID detection support to
	grub-probe
Date: Mon, 26 Mar 2018 23:07:58 -0700
Message-Id: <c089177a9bf39e201c11b820e62e2a5269ad5d63.1522128915.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.16.3
In-Reply-To: <cover.1522128915.git.nvinson234@gmail.com>
References: <cover.1522128915.git.nvinson234@gmail.com>
In-Reply-To: <cover.1522128915.git.nvinson234@gmail.com>
References: <cover.1522128915.git.nvinson234@gmail.com>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4001:c0b::244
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
X-List-Received-Date: Tue, 27 Mar 2018 06:08:12 -0000

Add PARTUUID detection support grub-probe for MBR and GPT partition
schemes.

Signed-off-by: Nicholas Vinson <nvinson234@gmail.com>
---
 util/grub-probe.c | 48 ++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/util/grub-probe.c b/util/grub-probe.c
index 21cb80fbe..48ef1e2ec 100644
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
@@ -181,6 +184,45 @@ probe_partmap (grub_disk_t disk, char delim)
     }
 }
 
+static void
+probe_partuuid (grub_disk_t disk, char delim)
+{
+  grub_partition_t p = disk->partition;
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
+	    grub_uint32_t nt_disk_sig;
+	    disk->partition = p->parent;
+
+	    if (grub_disk_read (disk, 0, GRUB_BOOT_MACHINE_WINDOWS_NT_MAGIC,
+				sizeof(nt_disk_sig), &nt_disk_sig) == 0)
+
+		grub_printf ("%08x-%02x",
+			     grub_le_to_cpu32(nt_disk_sig), 1 + p->number);
+	}
+      else if (strcmp(disk->partition->partmap->name, "gpt") == 0)
+	{
+	  struct grub_gpt_partentry gptdata;
+
+	  disk->partition = p->parent;
+
+	  if (grub_disk_read (disk, p->offset, p->index,
+			      sizeof(gptdata), &gptdata) == 0)
+	    print_gpt_guid(gptdata.guid);
+	}
+    }
+  disk->partition = p;
+}
+
 static void
 probe_cryptodisk_uuid (grub_disk_t disk, char delim)
 {
@@ -635,6 +677,12 @@ probe (const char *path, char **device_names, char delim)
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
2.16.3


