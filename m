Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f12kn-00013f-63
	for mharc-grub-devel@gnu.org; Wed, 28 Mar 2018 00:32:05 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38162)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1f12kl-00013V-8f
	for grub-devel@gnu.org; Wed, 28 Mar 2018 00:32:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1f12kk-0008WN-45
	for grub-devel@gnu.org; Wed, 28 Mar 2018 00:32:03 -0400
Received: from mail-it0-x243.google.com ([2607:f8b0:4001:c0b::243]:33241)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <nvinson234@gmail.com>)
	id 1f12kj-0008W9-W5
	for grub-devel@gnu.org; Wed, 28 Mar 2018 00:32:02 -0400
Received: by mail-it0-x243.google.com with SMTP id z143-v6so18118442itc.0
	for <grub-devel@gnu.org>; Tue, 27 Mar 2018 21:32:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:to:subject:date:message-id:in-reply-to:references;
	bh=DNDMw9uElYXApwAQU+1L46WtQpFLv7+xCuq2OQwsaEQ=;
	b=oTwFeCc/sshwMvHGGnyJmHUa/CJWz037NsPdeopitaQGlV69aWMVGUBhfhUHZozy1f
	SAXZN8n2N+mbchoQXSHX2R6TyjIp8xTlWHV5ExaXAmY78fZQ8Ov+xHbR6plX7jhOt3p0
	bQQv5D1YvbnTkRplD+j2sJBg99BS8dEnIyN0SbUUSGp/3RL19Edl6oJl2STHyBMDx+0e
	k5X6Zf6Rlwv4e5SuZzA4pOq/0/YFdYKC3AB+PQZdvztos/YsSDOmWFwSAyB9FBUL8Tzm
	JMXb1WE+/73beu1SIwqM6ooSqgh60Ryw/S+lErZNVJ4zFZAVjRd/U5DTIgrhM4m8YYJX
	MVaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:subject:date:message-id:in-reply-to
	:references;
	bh=DNDMw9uElYXApwAQU+1L46WtQpFLv7+xCuq2OQwsaEQ=;
	b=L2qAWRxRB5gNFdpNjQsHKet54wMZI9x7KoJ4KAJ3VRQEPOsglBUx3Uz8mT1vuu/kbO
	czXSTbLeqlrq8RJiQSHi3Pr7gAuaTGSlFiJVpArXqPQ3nJ3B4jcLI8gn/qq4lM9Dw0Cb
	YJ26qOcgEB+h6XBI5tcNRINZpZNMtwFtwcylzimPhbPxIWTUceHaFGc+hhk8qPQDJKAC
	4CSJgSRNQ9L/+ap5Gf9pNjpi6NyL3etB8T6Q+QaVwuVYKKKopHn/9tbv/74C7tLJdjhR
	LmPhGE1gl9bI05VFynwrclLlvT/Xj7abkNPWpDOj7yUPJr310mkxMnXjiru6b6BDqJT9
	pB7w==
X-Gm-Message-State: ALQs6tDJk6Sxf2hG1/zRZj72+f+wstM3RGvKYh4esyXfTBPflfhOaTGS
	Ws80wAMnBWnQ2Bz7wWvCHXw7wQ==
X-Google-Smtp-Source: AIpwx4/enzR90+PEGv9quftO11tNn0b1NKxr/F78MfRGcBoYxKtU3/jgWkt1tf62941KedanZO2pmQ==
X-Received: by 2002:a24:22c2:: with SMTP id
	o185-v6mr846160ito.60.1522211520674; 
	Tue, 27 Mar 2018 21:32:00 -0700 (PDT)
Received: from localhost.localdomain ([2601:602:9c01:e86a:2ec2:3a19:cd81:76ab])
	by smtp.googlemail.com with ESMTPSA id
	w9-v6sm1973533itc.2.2018.03.27.21.31.59 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 27 Mar 2018 21:31:59 -0700 (PDT)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Subject: [GRUB PARTUUID PATCH V7.1 3/4] Add PARTUUID detection support to
	grub-probe
Date: Tue, 27 Mar 2018 21:31:44 -0700
Message-Id: <baec4ea4571638abf570893b85d520b2730c3a01.1522210091.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.16.3
In-Reply-To: <cover.1522128915.git.nvinson234@gmail.com>
References: <cover.1522128915.git.nvinson234@gmail.com>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4001:c0b::243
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
X-List-Received-Date: Wed, 28 Mar 2018 04:32:04 -0000

Add PARTUUID detection support grub-probe for MBR and GPT partition
schemes.

Signed-off-by: Nicholas Vinson <nvinson234@gmail.com>
---
 util/grub-probe.c | 46 ++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)

diff --git a/util/grub-probe.c b/util/grub-probe.c
index 21cb80fbe..8a013548a 100644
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
@@ -181,6 +184,43 @@ probe_partmap (grub_disk_t disk, char delim)
     }
 }
 
+static void
+probe_partuuid (grub_disk_t disk, char delim)
+{
+  grub_partition_t p = disk->partition;
+
+  /*
+   * Nested partitions not supported for now.
+   * Non-nested partitions must have disk->partition->parent == NULL
+   */
+  if (p && p->parent == NULL)
+    {
+      disk->partition = p->parent;
+      if (strcmp(p->partmap->name, "msdos") == 0)
+	{
+	    /*
+	     * The partition GUID for MSDOS is the partition number (starting
+	     * with 1) prepended with the NT disk signature.
+	     */
+	    grub_uint32_t nt_disk_sig;
+
+	    if (grub_disk_read (disk, 0, GRUB_BOOT_MACHINE_WINDOWS_NT_MAGIC,
+				sizeof(nt_disk_sig), &nt_disk_sig) == 0)
+		grub_printf ("%08x-%02x",
+			     grub_le_to_cpu32(nt_disk_sig), 1 + p->number);
+	}
+      else if (strcmp(p->partmap->name, "gpt") == 0)
+	{
+	  struct grub_gpt_partentry gptdata;
+
+	  if (grub_disk_read (disk, p->offset, p->index,
+			      sizeof(gptdata), &gptdata) == 0)
+	    print_gpt_guid(gptdata.guid);
+	}
+      disk->partition = p;
+    }
+}
+
 static void
 probe_cryptodisk_uuid (grub_disk_t disk, char delim)
 {
@@ -635,6 +675,12 @@ probe (const char *path, char **device_names, char delim)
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


