Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hVAfq-0002KQ-MU
	for mharc-grub-devel@gnu.org; Mon, 27 May 2019 04:08:02 -0400
Received: from eggs.gnu.org ([209.51.188.92]:54209)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mgr@pengutronix.de>) id 1hVAfo-0002Ih-EO
	for grub-devel@gnu.org; Mon, 27 May 2019 04:08:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mgr@pengutronix.de>) id 1hVAfn-0004yh-7O
	for grub-devel@gnu.org; Mon, 27 May 2019 04:08:00 -0400
Received: from metis.ext.pengutronix.de
	([2001:67c:670:201:290:27ff:fe1d:cc33]:60517)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <mgr@pengutronix.de>) id 1hVAfm-0004lR-Vt
	for grub-devel@gnu.org; Mon, 27 May 2019 04:07:59 -0400
Received: from dude.hi.pengutronix.de ([2001:67c:670:100:1d::7])
	by metis.ext.pengutronix.de with esmtps
	(TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256) (Exim 4.89)
	(envelope-from <mgr@pengutronix.de>)
	id 1hVAfX-0005bD-AF; Mon, 27 May 2019 10:07:43 +0200
Received: from mgr by dude.hi.pengutronix.de with local (Exim 4.92)
	(envelope-from <mgr@pengutronix.de>)
	id 1hVAfX-0005h7-01; Mon, 27 May 2019 10:07:43 +0200
From: Michael Grzeschik <m.grzeschik@pengutronix.de>
To: grub-devel@gnu.org
Cc: kernel@pengutronix.de
Subject: [PATCH] grub2: add support to search for partuuid
Date: Mon, 27 May 2019 10:07:39 +0200
Message-Id: <20190527080739.13208-1-m.grzeschik@pengutronix.de>
X-Mailer: git-send-email 2.20.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-SA-Exim-Connect-IP: 2001:67c:670:100:1d::7
X-SA-Exim-Mail-From: mgr@pengutronix.de
X-SA-Exim-Scanned: No (on metis.ext.pengutronix.de);
	SAEximRunCond expanded to false
X-PTX-Original-Recipient: grub-devel@gnu.org
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2001:67c:670:201:290:27ff:fe1d:cc33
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
X-List-Received-Date: Mon, 27 May 2019 08:08:01 -0000

With this feature the grub-shell is able to search for partuuid strings.
This reduces the complexity to find the correct boot partition on
systems with unspecified device connectivity.

Signed-off-by: Michael Grzeschik <m.grzeschik@pengutronix.de>
---
 grub-core/Makefile.core.def          |  5 +++++
 grub-core/commands/search.c          | 25 ++++++++++++++++++++++++-
 grub-core/commands/search_partuuid.c |  5 +++++
 grub-core/commands/search_wrap.c     |  8 +++++++-
 grub-core/partmap/msdos.c            |  9 +++++++++
 include/grub/disk.h                  |  2 ++
 6 files changed, 52 insertions(+), 2 deletions(-)
 create mode 100644 grub-core/commands/search_partuuid.c

diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index 474a63e68..208feb934 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -1070,6 +1070,11 @@ module = {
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
index ed090b3af..3ac93943b 100644
--- a/grub-core/commands/search.c
+++ b/grub-core/commands/search.c
@@ -72,7 +72,26 @@ iterate_device (const char *name, void *data)
 #define compare_fn grub_strcmp
 #endif
 
-#ifdef DO_SEARCH_FILE
+#ifdef (DO_SEARCH_PARTUUID)
+    {
+      grub_disk_t disk;
+      char *part_uuid;
+      char *uuid;
+
+      disk = grub_disk_open (name);
+      if (disk && disk->partition)
+	{
+          part_uuid = grub_xasprintf ("%08x-%02x", disk->nt_disk_sig,
+                                      disk->partition->index + 1);
+          if (compare_fn (part_uuid, ctx->key) == 0)
+		    found = 1;
+          if (part_uuid)
+            grub_free (part_uuid);
+        }
+      if (disk)
+        grub_disk_close (disk);
+    }
+#elif defined (DO_SEARCH_FILE)
     {
       char *buf;
       grub_file_t file;
@@ -313,6 +332,8 @@ static grub_command_t cmd;
 
 #ifdef DO_SEARCH_FILE
 GRUB_MOD_INIT(search_fs_file)
+#elif defined (DO_SEARCH_PARTUUID)
+GRUB_MOD_INIT(search_partuuid)
 #elif defined (DO_SEARCH_FS_UUID)
 GRUB_MOD_INIT(search_fs_uuid)
 #else
@@ -327,6 +348,8 @@ GRUB_MOD_INIT(search_label)
 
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
index d7fd26b94..ba36dbac2 100644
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
+			 hints, nhints);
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
diff --git a/grub-core/partmap/msdos.c b/grub-core/partmap/msdos.c
index 7b8e45076..8a4af5931 100644
--- a/grub-core/partmap/msdos.c
+++ b/grub-core/partmap/msdos.c
@@ -19,6 +19,7 @@
 
 #include <grub/partition.h>
 #include <grub/msdos_partition.h>
+#include <grub/i386/pc/boot.h>
 #include <grub/disk.h>
 #include <grub/mm.h>
 #include <grub/misc.h>
@@ -134,6 +135,14 @@ grub_partition_msdos_iterate (grub_disk_t disk,
      first loop.  */
   lastaddr = !p.offset;
 
+  if (!disk->nt_disk_sig) {
+    grub_uint32_t nt_disk_sig;
+
+    if (grub_disk_read (disk, 0, GRUB_BOOT_MACHINE_WINDOWS_NT_MAGIC,
+                     sizeof(nt_disk_sig), &nt_disk_sig) == 0)
+      disk->nt_disk_sig = grub_le_to_cpu32(nt_disk_sig);
+  }
+
   while (1)
     {
       int i;
diff --git a/include/grub/disk.h b/include/grub/disk.h
index 316659fee..b489f957b 100644
--- a/include/grub/disk.h
+++ b/include/grub/disk.h
@@ -133,6 +133,8 @@ struct grub_disk
   /* The id used by the disk cache manager.  */
   unsigned long id;
 
+  grub_uint32_t nt_disk_sig;
+
   /* The partition information. This is machine-specific.  */
   struct grub_partition *partition;
 
-- 
2.20.1


