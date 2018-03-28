Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f1D4b-0003CI-Bu
	for mharc-grub-devel@gnu.org; Wed, 28 Mar 2018 11:33:13 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56586)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1f1D4X-0003A5-Q9
	for grub-devel@gnu.org; Wed, 28 Mar 2018 11:33:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1f1D4W-0007d1-Sy
	for grub-devel@gnu.org; Wed, 28 Mar 2018 11:33:09 -0400
Received: from mail-pg0-x243.google.com ([2607:f8b0:400e:c05::243]:42984)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <nvinson234@gmail.com>)
	id 1f1D4W-0007c9-Mq
	for grub-devel@gnu.org; Wed, 28 Mar 2018 11:33:08 -0400
Received: by mail-pg0-x243.google.com with SMTP id f10so1060503pgs.9
	for <grub-devel@gnu.org>; Wed, 28 Mar 2018 08:33:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:to:subject:date:message-id:in-reply-to:references:in-reply-to
	:references; bh=DNDMw9uElYXApwAQU+1L46WtQpFLv7+xCuq2OQwsaEQ=;
	b=U2nPxxmkPE9jzrtzY/pULMqSvUyB/008uO0iH/NWkus91Q4nYQtVYEz4EVCO4ZYwTt
	BaS+wQp49ov87q4WKBMg9CH60RqcTOO17KrGrWLxKGqVetH3gHCIg9Mzn/MY5her7DCm
	T4UBBA95XLU8i9s7DR/7zidMkl5vubhdQ9qc9t62UJwqzw3YhwEWRNdTVJfGjI6DTcWP
	yeXY38bVH7EIS/1+5bf5dke+omsgfiP4xQ1+MpuNeKZyomzfxNIvaBqrIlscVfcCMRBS
	uxsIJ5/ioXGUz5ygL8BYitMHM3kV6pm/LNYcxT2QOQpvEh5krPbL6zDARNkCzqSb4nmC
	nbCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:subject:date:message-id:in-reply-to
	:references:in-reply-to:references;
	bh=DNDMw9uElYXApwAQU+1L46WtQpFLv7+xCuq2OQwsaEQ=;
	b=lcXimtj5NnuzrSHTGC4KJB+xilE7f63p+EuKHEZCdTwiAN0adRKmRW+sgFG+NNPEQ5
	EzdFttY0/TA8xtMFecq01JBff54s/SC6Q72Clo20LGjY1W+S6/2KmgDDplBt5pI1Ri/L
	oMoKVe7acu78zIT+PfpGjuiKb8CPkq0pWQFLFiFGpYPAI5nAG767DWfb8VizuvjTM/hQ
	PdiHH/pVl1n9wKMIfFeFDmEc6QbNsN2Lu7q6SloLL1NedHgr05v0/2sCFLeGoaio4Miq
	iCvZkumIlMQCYrqLqlEqc/IFHXJfQSpQCksuGlLQjcc0dUrMFHlGI9dV7yoFUJ8yaz2G
	FDmQ==
X-Gm-Message-State: AElRT7EjNNl1/3SctQjlPCcWG45Pub7JkY3MVK/JBdYNVpB7+F3Q0HbY
	Mfl74tDjGhZ254x2HwEwVX00/w==
X-Google-Smtp-Source: AIpwx48z0NsxEH0DsgoxqYkdybB/yQGINXyuSzJ7mxAeUdTCwB4CdDzYaWPjXCAcLzE8MYOAeQ9oag==
X-Received: by 10.101.65.10 with SMTP id w10mr2913880pgp.39.1522251187307;
	Wed, 28 Mar 2018 08:33:07 -0700 (PDT)
Received: from localhost.localdomain ([2601:602:9c01:e86a:2ec2:3a19:cd81:76ab])
	by smtp.googlemail.com with ESMTPSA id
	m185sm3887624pfc.88.2018.03.28.08.33.05 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Wed, 28 Mar 2018 08:33:06 -0700 (PDT)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Subject: [GRUB PARTUUID PATCH V8 3/4] Add PARTUUID detection support to
	grub-probe
Date: Wed, 28 Mar 2018 08:32:53 -0700
Message-Id: <baec4ea4571638abf570893b85d520b2730c3a01.1522249571.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.16.3
In-Reply-To: <cover.1522249571.git.nvinson234@gmail.com>
References: <cover.1522249571.git.nvinson234@gmail.com>
In-Reply-To: <cover.1522249571.git.nvinson234@gmail.com>
References: <cover.1522249571.git.nvinson234@gmail.com>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400e:c05::243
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
X-List-Received-Date: Wed, 28 Mar 2018 15:33:12 -0000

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
+	      grub_printf ("%08x-%02x",
+			   grub_le_to_cpu32(nt_disk_sig), 1 + p->number);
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


