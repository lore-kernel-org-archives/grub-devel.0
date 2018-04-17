Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f8JIJ-0007Qk-Sh
	for mharc-grub-devel@gnu.org; Tue, 17 Apr 2018 01:36:43 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33172)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1f8JIH-0007Og-MO
	for grub-devel@gnu.org; Tue, 17 Apr 2018 01:36:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1f8JIG-000745-OT
	for grub-devel@gnu.org; Tue, 17 Apr 2018 01:36:41 -0400
Received: from mail-pl0-x243.google.com ([2607:f8b0:400e:c01::243]:44149)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <nvinson234@gmail.com>)
	id 1f8JIG-00072w-Iv
	for grub-devel@gnu.org; Tue, 17 Apr 2018 01:36:40 -0400
Received: by mail-pl0-x243.google.com with SMTP id s13-v6so4106431plq.11
	for <grub-devel@gnu.org>; Mon, 16 Apr 2018 22:36:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:to:subject:date:message-id:in-reply-to:references:in-reply-to
	:references; bh=9QCLzx77j3BIurklZYgU1NC44PJiYGPiahvs4lwMVa4=;
	b=jTrQByn1drPaqfZBM21Ex06rRBJO3RHePT2l9hFkbW1KmQZ3Ag12fqv5q68CcbTuP8
	nBJ9yFSBsflOeF9wYj2QkbFqxe5LNZe0pdeDquPRA3Iom6WFYqFR7vogJUA2l9VrjaJ5
	6LeFYLfIHi7k5V4Cf2F+Ka9aQ77ZLkO/jbJw2gOqQW9NG48egCqNXW6yWaLpFYlPOvJz
	tpvZC7Au+Odg9YiHRfQVnoRx98Gs9gn3iq4MYj+N3oQNEiAERBO5Xt3a23B8rhbPy4ah
	OZv5ZR3t/ABckpyCx+drTd97YJxtTnEDq4Ldj1B1Vl5cRiT1AGT8WqDjpp7r59Rr7Zxt
	qtfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:subject:date:message-id:in-reply-to
	:references:in-reply-to:references;
	bh=9QCLzx77j3BIurklZYgU1NC44PJiYGPiahvs4lwMVa4=;
	b=nfsMXaONOcKgGpFA7vTO7UBwnUVX3vL8UGe/sx0C1js/fMdN0C04vQEkLsqUPpB3/i
	p3WjvCFufiuJq0/9AzAQwj2DBa9bN8miOf6aPLml1S+y8cziQHs/9Iq3R+FWNG1y6w0b
	opDY/dsdrSdT6ayTmfihCPpz+nlyMnXgygZVpW9OyzwRzL0sv+HbPbZLc/dbNzrpjb/T
	JHq6QGRzL94R3ZKc1rKfjuUGLcG+/OvOzMm/HSsBmifdhH3HAQY2gHIX9pstVQAzl0ZF
	MyBxBD4lv6t61acyBrpNSHx2ZTPHYKUTkiv4EUOX+8Rx+yrKr2boaOLB2GYDz7Qi6Smu
	RxBA==
X-Gm-Message-State: ALQs6tCxyuhsgFT+8oO9Ru9ZE28NpV3ZQS/ttBy38og68js1RYI0GpDz
	1mIXgRvRwZtbOUTsAWsR4sA9xw==
X-Google-Smtp-Source: AIpwx4+zP4IEA6JHFBW23cPxfysmlCi7FIZPiUUX9Yn52aSWRjsfarVHT3k7nqdxctLaPsjur8+ZPQ==
X-Received: by 2002:a17:902:a582:: with SMTP id
	az2-v6mr769261plb.210.1523943399288; 
	Mon, 16 Apr 2018 22:36:39 -0700 (PDT)
Received: from localhost.localdomain ([2601:602:9c01:e86a:2ec2:3a19:cd81:76ab])
	by smtp.googlemail.com with ESMTPSA id
	f12sm23022435pgr.37.2018.04.16.22.36.37 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 16 Apr 2018 22:36:38 -0700 (PDT)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Subject: [GRUB PARTUUID PATCH V10 3/4] Add PARTUUID detection support to
	grub-probe
Date: Mon, 16 Apr 2018 22:36:25 -0700
Message-Id: <03fa86adfc6305434691d92c480736d180915f89.1523852846.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.17.0
In-Reply-To: <cover.1523852846.git.nvinson234@gmail.com>
References: <cover.1523852846.git.nvinson234@gmail.com>
In-Reply-To: <cover.1523852846.git.nvinson234@gmail.com>
References: <cover.1523852846.git.nvinson234@gmail.com>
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
X-List-Received-Date: Tue, 17 Apr 2018 05:36:42 -0000

Add PARTUUID detection support grub-probe for MBR and GPT partition
schemes.

Signed-off-by: Nicholas Vinson <nvinson234@gmail.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

---
 util/grub-probe.c | 46 ++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)

diff --git a/util/grub-probe.c b/util/grub-probe.c
index 21cb80fbe..e91ae730e 100644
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
2.17.0


