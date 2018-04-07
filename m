Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f4xG6-0006Ho-2i
	for mharc-grub-devel@gnu.org; Sat, 07 Apr 2018 19:28:34 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40323)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1f4xG3-0006Es-6q
	for grub-devel@gnu.org; Sat, 07 Apr 2018 19:28:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1f4xG2-0003Np-0V
	for grub-devel@gnu.org; Sat, 07 Apr 2018 19:28:31 -0400
Received: from mail-pl0-x241.google.com ([2607:f8b0:400e:c01::241]:35792)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <nvinson234@gmail.com>)
	id 1f4xG1-0003NU-Pd
	for grub-devel@gnu.org; Sat, 07 Apr 2018 19:28:29 -0400
Received: by mail-pl0-x241.google.com with SMTP id 61-v6so2853531plb.2
	for <grub-devel@gnu.org>; Sat, 07 Apr 2018 16:28:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:to:subject:date:message-id:in-reply-to:references:in-reply-to
	:references; bh=znXSPr359cbdCZjLqqAEiNtez9K/IRlObiOp5N7RWbk=;
	b=nNuU3F1wK6DNPZg56kfn+BWolfG3V0j1yp/lkd2wQL+iHYBKQKzjYDy9o7RB1XanFN
	7vMae8ekJhODeiuPyeVZlrWSo05PZAJ7jn5aE2Cie+1Hgdmqu9/Jd13BR2fT4i8FrU77
	YzRLbMSGVaDIp1UiqGSlWUIdeO+Xyq2JtY9GoNs2JPofRkA/OV17tdfT8GzDl8RC54Ws
	sEW+Jo6cZCbJydepO943f3HoAs+lzzKZRvgGW2PBlR6nidlxwra63OTabkDbU30GxbQw
	7Y1oj8MR8QPvVZnNIb0ge4jQnGJ7cCt2mJkYNEcirSCl98xLRPIIUtwvjM6xTu+3bwWe
	8/Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:subject:date:message-id:in-reply-to
	:references:in-reply-to:references;
	bh=znXSPr359cbdCZjLqqAEiNtez9K/IRlObiOp5N7RWbk=;
	b=s8ENNomW3xMMdybcYHeLz+/FsvJUCRIHJZO36Zxenngny1N8VZUR46jbes2x4ewMmM
	/2v76jkvhNotvzBVN7Le1VLUYaZyvUY/OwUwM3wXcU8un9VejHlu39/RmIbmHp8Xax9v
	wxCtYIUqgRh3d8107sr5HhZlb6ls1uAh7qQY2ozRFEd0PVpjhwGq0/YYDHtSXwxo2nBg
	QPquiFWMHdBFPwU0FBu4sE0tC2IsDotBS2zAVqL05p2wmlaRmUz2JDD9jKVCuPa0Ilsf
	Yo7etyEA/xUf6lCBkwR9RP5ALouhXEVjOK8CqWkr24ra/GPekW+IwkzY7gWlGwdu5Cqi
	ieJw==
X-Gm-Message-State: ALQs6tBW+Lz707ZPSvYMxv/3Ge3fnmiPFTvD4fvubctcfjoULMDZ0pnS
	s2MRlZp1PTPGorCyGH+2JLOV6g==
X-Google-Smtp-Source: AIpwx48VUX/fwj2eW79YOV8yDkrchOQxJT4GqWF/Y9UADqGo8dY+E+eoWebdvxUbnD0Y8GnJhV8LYQ==
X-Received: by 2002:a17:902:5497:: with SMTP id
	e23-v6mr2913497pli.308.1523143708632; 
	Sat, 07 Apr 2018 16:28:28 -0700 (PDT)
Received: from localhost.localdomain ([2601:602:9c01:e86a:2ec2:3a19:cd81:76ab])
	by smtp.googlemail.com with ESMTPSA id
	85sm26092944pfz.155.2018.04.07.16.28.27 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 07 Apr 2018 16:28:27 -0700 (PDT)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Subject: [GRUB PARTUUID PATCH V9 3/5] Add PARTUUID detection support to
	grub-probe
Date: Sat,  7 Apr 2018 16:28:12 -0700
Message-Id: <8c00bf7f008af353acf64de20c6384abc000e44f.1523131110.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.17.0
In-Reply-To: <cover.1523131110.git.nvinson234@gmail.com>
References: <cover.1523131110.git.nvinson234@gmail.com>
In-Reply-To: <cover.1523131110.git.nvinson234@gmail.com>
References: <cover.1523131110.git.nvinson234@gmail.com>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400e:c01::241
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
X-List-Received-Date: Sat, 07 Apr 2018 23:28:32 -0000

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
2.16.3


