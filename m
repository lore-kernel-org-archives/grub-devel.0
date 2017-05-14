Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d9wLh-0001Ga-Ob
	for mharc-grub-devel@gnu.org; Sun, 14 May 2017 12:26:25 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45350)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1d9wLf-0001F3-MQ
	for grub-devel@gnu.org; Sun, 14 May 2017 12:26:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1d9wLe-0003aW-Mi
	for grub-devel@gnu.org; Sun, 14 May 2017 12:26:23 -0400
Received: from mail-pg0-x241.google.com ([2607:f8b0:400e:c05::241]:36523)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <nvinson234@gmail.com>)
	id 1d9wLe-0003Zc-Hs
	for grub-devel@gnu.org; Sun, 14 May 2017 12:26:22 -0400
Received: by mail-pg0-x241.google.com with SMTP id h64so9016161pge.3
	for <grub-devel@gnu.org>; Sun, 14 May 2017 09:26:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:to:cc:subject:date:message-id:in-reply-to:references
	:in-reply-to:references;
	bh=zaST41jmVjdS9whQIc6AaCdF/1llDC9bBmWSPJQEPHA=;
	b=fgcUx7L6br/jVxVDOURQyXgEQgwLx3F2ffut0WKZs/9RJeLSBoSJDy6fMMOgAy6ZQf
	Hlrk0BXnUY1lSZC9nVe0TjU8PKM9vat/JmISMxaAX8YtFC9hXERYngDadwmH1v6x/ylJ
	8NTfnd5cpzLHdR66UE+MSYA++nAU5ZjU4vGQimNTGpIPdXUDclKV9PT2izrATl1RkOFg
	MFR9ygKwgAE/GKzbiK5LZpfqjiLw9uy+ktg2ZxHld8l2lKHECnOb1ST7EeGlS56e8qpB
	lBznAyv0zL7UYjlbbJ5B8rYAdKdoyPu1z+pQXnijIts4+KLa2twks+i2W4LepJRWJLhp
	rbIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references:in-reply-to:references;
	bh=zaST41jmVjdS9whQIc6AaCdF/1llDC9bBmWSPJQEPHA=;
	b=TyC7/wdayOTDI3rFjtE2vUKuPIuwIu51JZypK+C8Cvq//IneozWl7A970521nplLEk
	faEmdtywpFKFYP8AIBNtBS6euCcVz+zB0HjgfsH7dgkJye6H3l4iPNU1Vqtzdxv18uma
	BJ1rI9/P8igp6dq7sSIviNh2HpkNqAn5hr0PupOqHmBiyjs2bhOghV3lKg5yRzAY+abn
	/ewIQ1PlzI7srXWqENBjdJARaSfORHNqA7+/0ihE/tcE92fN7EFuMmVe2w5bA3gRESj6
	2m8zxG98tUTqqafSySJnmBqafa3GaLjfcsfrCZCplWosQ9TN1OWj6ym9z1E65AxDUxFP
	+x6w==
X-Gm-Message-State: AODbwcDBClhm4FVE2kAqaRJgKUmIaaQvLBd1r3cwqwkomf9ss+264Ocj
	3Lo0h10DqTx6Wg==
X-Received: by 10.84.193.129 with SMTP id f1mr2898435pld.129.1494779181640;
	Sun, 14 May 2017 09:26:21 -0700 (PDT)
Received: from localhost.localdomain ([2601:602:9c01:e86a:2ec2:3a19:cd81:76ab])
	by smtp.googlemail.com with ESMTPSA id
	s18sm16060921pfi.16.2017.05.14.09.26.20
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 14 May 2017 09:26:20 -0700 (PDT)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Cc: skenton@ou.edu
Subject: [GRUB PARTUUID PATCH V4 2/3] Add PARTUUID detection support to
	grub-probe
Date: Sun, 14 May 2017 09:26:12 -0700
Message-Id: <8f3917a78c15286646499eed5887dd1c96b6f233.1494742247.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.13.0
In-Reply-To: <cover.1494742247.git.nvinson234@gmail.com>
References: <cover.1494742247.git.nvinson234@gmail.com>
In-Reply-To: <cover.1494742247.git.nvinson234@gmail.com>
References: <cover.1494742247.git.nvinson234@gmail.com>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400e:c05::241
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
X-List-Received-Date: Sun, 14 May 2017 16:26:24 -0000

Add PARTUUID detection support grub-probe for MBR and GPT partition
schemes.  The Linux kernel supports mounting the root filesystem by
Linux device name or by the Partition [GU]UID.  GRUB's mkconfig,
however, currently only supports specifing the rootfs in the kernel
command-line by Linux device name unless an initramfs is also present.
When an initramfs is present GRUB's mkconfig will set the kernel's root
parameter value to either the Linux device name or to the filesystem
[GU]UID.

Therefore, the only way to protect a Linux system from failing to boot
when its Linux storage device names change is to either manually edit
grub.cfg or /etc/default/grub and append root=PARTUUID=xxx to the
command-line or create an initramfs that understands how to mount
devices by filesystem [G]UID and let grub-mkconfig pass the filesystem
[GU]UID to the initramfs.

The goal of this patch set is to enable root=PARTUUID=xxx support in
grub-mkconfig, so that users don't have to manually edit
/etc/default/grub or grub.cfg, or create an initramfs for the sole
purpose of having a robust bootloader configuration for Linux.
---
 util/grub-probe.c | 51 +++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)

diff --git a/util/grub-probe.c b/util/grub-probe.c
index 21cb80fbe..3656e32e8 100644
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
@@ -182,6 +185,48 @@ probe_partmap (grub_disk_t disk, char delim)
 }
 
 static void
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
+	      {
+		grub_printf ("%08x-%02x",
+			     grub_le_to_cpu32(nt_disk_sig), 1 + p->number);
+	      }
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
+	  disk->partition = p;
+	}
+    }
+}
+
+static void
 probe_cryptodisk_uuid (grub_disk_t disk, char delim)
 {
   grub_disk_memberlist_t list = NULL, tmp;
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
2.13.0


