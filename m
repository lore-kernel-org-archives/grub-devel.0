Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lHtEK-0001PK-Bx
	for mharc-grub-devel@gnu.org; Thu, 04 Mar 2021 14:01:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:41212)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vkuzmichev@dev.rtsoft.ru>)
 id 1lHtEI-0001Ol-E8
 for grub-devel@gnu.org; Thu, 04 Mar 2021 14:01:46 -0500
Received: from mail.dev.rtsoft.ru ([213.79.90.226]:51662)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <vkuzmichev@dev.rtsoft.ru>) id 1lHtEE-0006ZF-Td
 for grub-devel@gnu.org; Thu, 04 Mar 2021 14:01:46 -0500
Received: from mail.dev.rtsoft.ru (localhost [127.0.0.1])
 by mail.dev.rtsoft.ru (Postfix) with ESMTP id 6A499846DE
 for <grub-devel@gnu.org>; Thu,  4 Mar 2021 22:01:10 +0300 (MSK)
DKIM-Filter: OpenDKIM Filter v2.11.0 mail.dev.rtsoft.ru 6A499846DE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dev.rtsoft.ru;
 s=mail; t=1614884470;
 bh=wivYG3QtoMR52Dg4aF/57JCVOe21RKNPvcjYFV5gnlw=;
 h=From:To:Subject:Date:From;
 b=Ho4cBoAhjdo5tWC7iL/trN5+FvPZTtBJY1mzeeZLKwF+NS/HTxx5PxfMSugwl42oP
 vlvTm8ylzyOsGmb4szyi9mp7lYNqtb6spNLcvgC9Li0hvxLZLMoXPhx79dYd4hcDqd
 ZTrRGXi79uIVdrxA84wAixZFXFBv0XgwUHgp2dxg=
Received: from vkuzmichev-home.dev.rtsoft.ru (unknown [10.5.40.178])
 by mail.dev.rtsoft.ru (Postfix) with ESMTPSA id EBF6F846D2
 for <grub-devel@gnu.org>; Thu,  4 Mar 2021 22:01:09 +0300 (MSK)
DKIM-Filter: OpenDKIM Filter v2.11.0 mail.dev.rtsoft.ru EBF6F846D2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dev.rtsoft.ru;
 s=mail; t=1614884470;
 bh=wivYG3QtoMR52Dg4aF/57JCVOe21RKNPvcjYFV5gnlw=;
 h=From:To:Subject:Date:From;
 b=Ho4cBoAhjdo5tWC7iL/trN5+FvPZTtBJY1mzeeZLKwF+NS/HTxx5PxfMSugwl42oP
 vlvTm8ylzyOsGmb4szyi9mp7lYNqtb6spNLcvgC9Li0hvxLZLMoXPhx79dYd4hcDqd
 ZTrRGXi79uIVdrxA84wAixZFXFBv0XgwUHgp2dxg=
From: Vitaly Kuzmichev <vkuzmichev@dev.rtsoft.ru>
To: grub-devel@gnu.org
Subject: [PATCH v2] commands/search: Add support to search by PARTUUID
Date: Thu,  4 Mar 2021 22:01:05 +0300
Message-Id: <20210304190105.1345-1-vkuzmichev@dev.rtsoft.ru>
X-Mailer: git-send-email 2.17.1
X-Virus-Scanned: ClamAV using ClamSMTP
Received-SPF: pass client-ip=213.79.90.226;
 envelope-from=vkuzmichev@dev.rtsoft.ru; helo=mail.dev.rtsoft.ru
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 04 Mar 2021 19:01:46 -0000

Improve 'search' grub-shell command with functionality to search for
a partition by PARTUUID string. This is useful on systems where FSUUID
is not guaranteed to be constant, e.g. it is not preserved between
system updates, and modifying grub.cfg is undesired.

V2:
This patch is based on Michael Grzeschik version from 27 May 2019 [1]
with the following changes:

1. Addressed review feedback from Daniel Kiper [2] and Nick Vinson [3].

2. Added support for GPT PARTUUID.

3. Moved MBR disk signature reading from partmap/msdos.c to
commands/search.c to read it only when it is needed.

[1] https://lists.gnu.org/archive/html/grub-devel/2019-05/msg00124.html
[2] https://lists.gnu.org/archive/html/grub-devel/2019-05/msg00131.html
[3] https://lists.gnu.org/archive/html/grub-devel/2019-05/msg00134.html

Signed-off-by: Vitaly Kuzmichev <vkuzmichev@dev.rtsoft.ru>
---
 grub-core/Makefile.core.def          |  5 ++
 grub-core/commands/search.c          | 80 +++++++++++++++++++++++++++-
 grub-core/commands/search_partuuid.c |  5 ++
 grub-core/commands/search_wrap.c     |  8 ++-
 include/grub/search.h                |  2 +
 5 files changed, 97 insertions(+), 3 deletions(-)
 create mode 100644 grub-core/commands/search_partuuid.c

diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index 8022e1c0a..4568943e3 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -1063,6 +1063,11 @@ module = {
   common = commands/search_file.c;
 };
 
+module = {
+  name = search_partuuid;
+  common = commands/search_partuuid.c;
+};
+
 module = {
   name = search_fs_uuid;
   common = commands/search_uuid.c;
diff --git a/grub-core/commands/search.c b/grub-core/commands/search.c
index ed090b3af..5014982fd 100644
--- a/grub-core/commands/search.c
+++ b/grub-core/commands/search.c
@@ -54,6 +54,28 @@ struct search_ctx
   int is_cache;
 };
 
+#ifdef DO_SEARCH_PARTUUID
+#include <grub/gpt_partition.h>
+#include <grub/i386/pc/boot.h>
+
+/* Helper for iterate_device. */
+static char *
+gpt_guid_to_str (grub_gpt_part_guid_t *gpt_guid)
+{
+  /* Convert mixed-endian UUID from bytes to string */
+  return
+    grub_xasprintf (
+      "%08x-%04x-%04x-%02x%02x-%02x%02x%02x%02x%02x%02x",
+	grub_le_to_cpu32(gpt_guid->data1),
+	grub_le_to_cpu16(gpt_guid->data2),
+	grub_le_to_cpu16(gpt_guid->data3),
+	gpt_guid->data4[0], gpt_guid->data4[1],
+	gpt_guid->data4[2], gpt_guid->data4[3],
+	gpt_guid->data4[4], gpt_guid->data4[5],
+	gpt_guid->data4[6], gpt_guid->data4[7]);
+}
+#endif
+
 /* Helper for FUNC_NAME.  */
 static int
 iterate_device (const char *name, void *data)
@@ -66,13 +88,63 @@ iterate_device (const char *name, void *data)
       name[0] == 'f' && name[1] == 'd' && name[2] >= '0' && name[2] <= '9')
     return 1;
 
-#ifdef DO_SEARCH_FS_UUID
+#if defined (DO_SEARCH_FS_UUID) || defined (DO_SEARCH_PARTUUID)
 #define compare_fn grub_strcasecmp
 #else
 #define compare_fn grub_strcmp
 #endif
 
-#ifdef DO_SEARCH_FILE
+#ifdef DO_SEARCH_PARTUUID
+    {
+      struct grub_gpt_partentry gptdata;
+      grub_uint32_t disk_sig;
+      grub_disk_t ptdisk;
+      grub_disk_t disk;
+      char *part_uuid;
+
+      ptdisk = grub_disk_open (name);
+      if (ptdisk && ptdisk->partition && ptdisk->partition->partmap)
+	{
+	  if (grub_strcmp (ptdisk->partition->partmap->name, "gpt") == 0)
+	    {
+	      disk = grub_disk_open (ptdisk->name);
+	      if (disk && grub_disk_read (disk, ptdisk->partition->offset,
+					  ptdisk->partition->index,
+					  sizeof (gptdata), &gptdata) == 0)
+		{
+		  part_uuid = gpt_guid_to_str (&gptdata.guid);
+
+		  if (part_uuid && compare_fn (part_uuid, ctx->key) == 0)
+		    found = 1;
+		  if (part_uuid)
+		    grub_free (part_uuid);
+		}
+	      if (disk)
+		grub_disk_close (disk);
+	    }
+	  else if (grub_strcmp (ptdisk->partition->partmap->name, "msdos") == 0)
+	    {
+	      disk = grub_disk_open (ptdisk->name);
+	      if (disk && grub_disk_read (disk, 0,
+					  GRUB_BOOT_MACHINE_WINDOWS_NT_MAGIC,
+					  sizeof(disk_sig), &disk_sig) == 0)
+		{
+		  part_uuid = grub_xasprintf ("%08x-%02x",
+					      grub_le_to_cpu32(disk_sig),
+					      ptdisk->partition->index + 1);
+		  if (part_uuid && compare_fn (part_uuid, ctx->key) == 0)
+		    found = 1;
+		  if (part_uuid)
+		    grub_free (part_uuid);
+		}
+	      if (disk)
+		grub_disk_close (disk);
+	    }
+	}
+      if (ptdisk)
+	grub_disk_close (ptdisk);
+    }
+#elif defined (DO_SEARCH_FILE)
     {
       char *buf;
       grub_file_t file;
@@ -313,6 +385,8 @@ static grub_command_t cmd;
 
 #ifdef DO_SEARCH_FILE
 GRUB_MOD_INIT(search_fs_file)
+#elif defined (DO_SEARCH_PARTUUID)
+GRUB_MOD_INIT(search_partuuid)
 #elif defined (DO_SEARCH_FS_UUID)
 GRUB_MOD_INIT(search_fs_uuid)
 #else
@@ -327,6 +401,8 @@ GRUB_MOD_INIT(search_label)
 
 #ifdef DO_SEARCH_FILE
 GRUB_MOD_FINI(search_fs_file)
+#elif defined (DO_SEARCH_PARTUUID)
+GRUB_MOD_FINI(search_partuuid)
 #elif defined (DO_SEARCH_FS_UUID)
 GRUB_MOD_FINI(search_fs_uuid)
 #else
diff --git a/grub-core/commands/search_partuuid.c b/grub-core/commands/search_partuuid.c
new file mode 100644
index 000000000..e4aa20b5f
--- /dev/null
+++ b/grub-core/commands/search_partuuid.c
@@ -0,0 +1,5 @@
+#define DO_SEARCH_PARTUUID 1
+#define FUNC_NAME grub_search_partuuid
+#define COMMAND_NAME "search.partuuid"
+#define HELP_MESSAGE N_("Search devices by PARTUUID. If VARIABLE is specified, the first device found is set to a variable.")
+#include "search.c"
diff --git a/grub-core/commands/search_wrap.c b/grub-core/commands/search_wrap.c
index 47fc8eb99..90e7cc9a0 100644
--- a/grub-core/commands/search_wrap.c
+++ b/grub-core/commands/search_wrap.c
@@ -36,6 +36,8 @@ static const struct grub_arg_option options[] =
      0, 0},
     {"fs-uuid",		'u', 0, N_("Search devices by a filesystem UUID."),
      0, 0},
+    {"partuuid",	'p', 0, N_("Search devices by a PARTUUID."),
+     0, 0},
     {"set",		's', GRUB_ARG_OPTION_OPTIONAL,
      N_("Set a variable to the first device found."), N_("VARNAME"),
      ARG_TYPE_STRING},
@@ -71,6 +73,7 @@ enum options
     SEARCH_FILE,
     SEARCH_LABEL,
     SEARCH_FS_UUID,
+    SEARCH_PARTUUID,
     SEARCH_SET,
     SEARCH_NO_FLOPPY,
     SEARCH_HINT,
@@ -186,6 +189,9 @@ grub_cmd_search (grub_extcmd_context_t ctxt, int argc, char **args)
   else if (state[SEARCH_FS_UUID].set)
     grub_search_fs_uuid (id, var, state[SEARCH_NO_FLOPPY].set,
 			 hints, nhints);
+  else if (state[SEARCH_PARTUUID].set)
+    grub_search_partuuid (id, var, state[SEARCH_NO_FLOPPY].set,
+			  hints, nhints);
   else if (state[SEARCH_FILE].set)
     grub_search_fs_file (id, var, state[SEARCH_NO_FLOPPY].set, 
 			 hints, nhints);
@@ -207,7 +213,7 @@ GRUB_MOD_INIT(search)
 			  N_("[-f|-l|-u|-s|-n] [--hint HINT [--hint HINT] ...]"
 			     " NAME"),
 			  N_("Search devices by file, filesystem label"
-			     " or filesystem UUID."
+			     " PARTUUID or filesystem UUID."
 			     " If --set is specified, the first device found is"
 			     " set to a variable. If no variable name is"
 			     " specified, `root' is used."),
diff --git a/include/grub/search.h b/include/grub/search.h
index d80347df3..7ca0b6b03 100644
--- a/include/grub/search.h
+++ b/include/grub/search.h
@@ -25,5 +25,7 @@ void grub_search_fs_uuid (const char *key, const char *var, int no_floppy,
 			  char **hints, unsigned nhints);
 void grub_search_label (const char *key, const char *var, int no_floppy,
 			char **hints, unsigned nhints);
+void grub_search_partuuid (const char *key, const char *var, int no_floppy,
+			  char **hints, unsigned nhints);
 
 #endif
-- 
2.17.1


