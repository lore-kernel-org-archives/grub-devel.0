Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ePBoG-0003h0-1D
	for mharc-grub-devel@gnu.org; Wed, 13 Dec 2017 13:31:12 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33771)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <carlo.caione@gmail.com>) id 1ePBnr-0003Pe-Um
	for grub-devel@gnu.org; Wed, 13 Dec 2017 13:31:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <carlo.caione@gmail.com>) id 1ePBnF-0006Sr-FV
	for grub-devel@gnu.org; Wed, 13 Dec 2017 13:30:47 -0500
Received: from mail-wm0-x243.google.com ([2a00:1450:400c:c09::243]:45364)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <carlo.caione@gmail.com>)
	id 1ePBnE-0006PW-Sa
	for grub-devel@gnu.org; Wed, 13 Dec 2017 13:30:09 -0500
Received: by mail-wm0-x243.google.com with SMTP id 9so6837001wme.4
	for <grub-devel@gnu.org>; Wed, 13 Dec 2017 10:30:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=sender:from:to:cc:subject:date:message-id;
	bh=32NDaXB/jq/n7aC5ZDC0FbW7l3hGrn9g/Se0HvcAqSo=;
	b=BitfnQ+eVLmg6Y5uDNhiQv8OpzL0mql37wS6EEoI+UYL55lqGc76z8U2mvwCOkAxy0
	Dz5o4R5QHo5XG5j9PEe542pKQYv2K2rft/nLkwDdzsD4tEEDyCQ2lnoCmj+N8iYY4mDK
	iJwJXY4GTun79sCI+jfGOso5Gi9k1nGWiiLrosKwA/NIyze+Zymno0VRTm2Xh+A2Knaf
	d6nkZW5KJnRBBpeufvXdqQUVH8zm5zNi19hVQ+KDrR00yYgYRzyy9zFJoT07wj4ZkHOt
	Ha40gC6neSViHajTt5SlUx/dlW2Zhc7MEWUPdz0p2WRmCUPBK+y/z6X6hOVeSg0r+BJX
	aKMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:sender:from:to:cc:subject:date:message-id;
	bh=32NDaXB/jq/n7aC5ZDC0FbW7l3hGrn9g/Se0HvcAqSo=;
	b=QpHHc4DPvgr+GW/ZKhA+pNFGm6pDgJhab4lmqMbG27NeEb162zFs15bLhqI0QXv+fa
	87pQmj+uPfhJ55tz+jut+yXO2xwl3xiMZs/jYWnG4uDUCNZXQkLszO/SKZpUbXApPm8g
	sKlHC6CDw0XZUm1RhCykgePPi818gf5yTgszb4yHWmGFjUf9RIKwZAEAvRRkLaejAA4B
	nsn7NsEfhaZ0MS/uNOq1zntzkWYC+vGFjJPnUrSob7EFVFOUzfvwllxTQDGisBdb5AL1
	l1RW3GxxtXOijoaVJ+hzdSbUiD3rX3T5eC2YnHBgjNAl7xfHfN/iLqDjN2JvZUGgeBUg
	68MA==
X-Gm-Message-State: AKGB3mI4MLb9JhS72DLviwrBZmQfXP5iIg3dc5Y6NfOYeKsG1fj64BOT
	FffUK9oQLw5eGn14bfdtqev7l3cQ
X-Google-Smtp-Source: ACJfBotnyqxeYTThnn4PfZiPHK7zDHqWgSs2s0Me9aW7+IM9Y4u+4BURWB5jYAYaIOODIDBQgyl89g==
X-Received: by 10.28.59.69 with SMTP id i66mr2839314wma.130.1513189806946;
	Wed, 13 Dec 2017 10:30:06 -0800 (PST)
Received: from satan.home (host86-156-173-72.range86-156.btcentralplus.com.
	[86.156.173.72]) by smtp.gmail.com with ESMTPSA id
	n74sm19061604wmi.1.2017.12.13.10.30.05
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Wed, 13 Dec 2017 10:30:05 -0800 (PST)
Sender: Carlo Caione <carlo.caione@gmail.com>
From: Carlo Caione <carlo@caione.org>
To: grub-devel@gnu.org,
	linux@endlessm.com
Cc: Carlo Caione <carlo@endlessm.com>
Subject: [PATCH v2] grub-core/commands/probe.c: Add bootable parameter
Date: Wed, 13 Dec 2017 18:30:00 +0000
Message-Id: <20171213183000.27157-1-carlo@caione.org>
X-Mailer: git-send-email 2.14.1
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::243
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
X-List-Received-Date: Wed, 13 Dec 2017 18:31:11 -0000

From: Carlo Caione <carlo@endlessm.com>

Sometimes we are interested in checking whether an msdos partition has
the boot flag set. Introduce a new parameter to the probe command to
check this.

Signed-off-by: Carlo Caione <carlo@endlessm.com>
---
 grub-core/commands/probe.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/grub-core/commands/probe.c b/grub-core/commands/probe.c
index cf2793e1d..f7a5563bf 100644
--- a/grub-core/commands/probe.c
+++ b/grub-core/commands/probe.c
@@ -31,6 +31,7 @@
 #include <grub/env.h>
 #include <grub/extcmd.h>
 #include <grub/i18n.h>
+#include <grub/msdos_partition.h>
 
 GRUB_MOD_LICENSE ("GPLv3+");
 
@@ -45,6 +46,7 @@ static const struct grub_arg_option options[] =
     {"fs",		'f', 0, N_("Determine filesystem type."), 0, 0},
     {"fs-uuid",		'u', 0, N_("Determine filesystem UUID."), 0, 0},
     {"label",		'l', 0, N_("Determine filesystem label."), 0, 0},
+    {"bootable",	'b', 0, N_("Determine if bootable / active flag is set."), 0, 0},
     {0, 0, 0, 0, 0, 0}
   };
 
@@ -154,6 +156,30 @@ grub_cmd_probe (grub_extcmd_context_t ctxt, int argc, char **args)
       grub_device_close (dev);
       return GRUB_ERR_NONE;
     }
+  if (state[6].set)
+    {
+      const char *val = "none";
+      if (dev->disk && dev->disk->partition &&
+          grub_strcmp (dev->disk->partition->partmap->name, "msdos") == 0)
+        {
+          struct grub_msdos_partition_mbr mbr;
+          int index = dev->disk->partition->index;
+          grub_partition_t part = dev->disk->partition;
+          dev->disk->partition = part->parent;
+          if (!grub_disk_read (dev->disk, 0, 0, sizeof (mbr), &mbr))
+            {
+              if (mbr.entries[index].type != GRUB_PC_PARTITION_TYPE_GPT_DISK &&
+                  mbr.entries[index].flag & 0x80)
+                val = "bootable";
+            }
+        }
+      if (state[0].set)
+        grub_env_set (state[0].arg, val);
+      else
+        grub_printf ("%s", val);
+      grub_device_close (dev);
+      return GRUB_ERR_NONE;
+    }
   grub_device_close (dev);
   return grub_error (GRUB_ERR_BAD_ARGUMENT, "unrecognised target");
 }
-- 
2.14.1


