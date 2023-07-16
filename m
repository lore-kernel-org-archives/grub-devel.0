Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qKzBF-0002BF-Ft
	for mharc-grub-devel@gnu.org; Sun, 16 Jul 2023 06:40:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <damien@zamaudio.com>)
 id 1qKzBD-0002Ak-P0
 for grub-devel@gnu.org; Sun, 16 Jul 2023 06:40:43 -0400
Received: from mail-40136.proton.ch ([185.70.40.136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <damien@zamaudio.com>)
 id 1qKzBA-0004rs-KG
 for grub-devel@gnu.org; Sun, 16 Jul 2023 06:40:43 -0400
Date: Sun, 16 Jul 2023 10:40:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=zamaudio.com;
 s=protonmail3; t=1689504037; x=1689763237;
 bh=GBhgwhf4umIplM07dsbLoW7j9/nGZk4KoOHVJdR7zOA=;
 h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=FEAgNn1RAcT86thYuMCQS5cKs1uk+462fFpG2Gi94h30C5w8i0ygG6Lv6j4Jja/JT
 tukA7gPt3ILk2ZMeO6fygxuEdOhNF00boVyZa4IAES2f99vgHthBjx/EMETk165LGb
 6je0pSzLUVQGZurGLJXD3YEEiAv3VBMCZcayhLD6S3Rr+sFElqHzvW7XQc+NpR5J+/
 jb4KMTZ2Tc6CJaBrSOKU2EFe5gy9IMkLu0IhwC5fqyD/r9wbyXLxKyxx6S3g6Ghho5
 aNo1xNKS4D7eq2zkBoY3f4W3w5//hwjQAOXGNLwRWcSdQnDDK82T4fh8wCKg3ckRgk
 ydLDX/JQPiMIw==
To: grub-devel@gnu.org
From: Damien Zammit <damien@zamaudio.com>
Cc: bug-hurd@gnu.org
Subject: [PATCH v2 grub] hurdhelper: Add helper for loading GNU/Hurd multiboot
 modules
Message-ID: <20230716104020.1416219-1-damien@zamaudio.com>
Feedback-ID: 43209410:user:proton
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=185.70.40.136; envelope-from=damien@zamaudio.com;
 helo=mail-40136.proton.ch
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=unavailable autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 16 Jul 2023 10:40:44 -0000

This adds a new grub module called hurdhelper.

This module simplifies the loading of hurd multiboot modules
by allowing them to be loaded in one line (in order of loading).

A typical use case would be:

 grub> insmod hurdhelper
 grub> multiboot /boot/gnumach-1.8-486-dbg.gz root=3Dpart:2:device:wd0 noid=
e
 grub> hurdmodules pci-arbiter acpi rumpdisk ext2fs exec
 grub> boot

This could, for example, allow hurd to be booted from the grub shell manual=
ly
without remembering and typing dozens of commands.

Signed-off-by: Damien Zammit <damien@zamaudio.com>
---
 grub-core/Makefile.core.def   |   8 ++
 grub-core/loader/hurdhelper.c | 201 ++++++++++++++++++++++++++++++++++
 grub-core/loader/multiboot.c  |   6 +
 include/grub/multiboot.h      |   1 +
 include/grub/multiboot2.h     |   1 +
 5 files changed, 217 insertions(+)
 create mode 100644 grub-core/loader/hurdhelper.c

diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index 8022e1c0a..f2cdc3008 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -1788,6 +1788,14 @@ module =3D {
   enable =3D i386_xen_pvh;
 };
=20
+module =3D {
+  name =3D hurdhelper;
+  common =3D loader/hurdhelper.c;
+  enable =3D x86;
+  enable =3D i386_pc;
+  enable =3D i386_multiboot;
+};
+
 module =3D {
   name =3D xen_boot;
   arm64 =3D loader/arm64/xen_boot.c;
diff --git a/grub-core/loader/hurdhelper.c b/grub-core/loader/hurdhelper.c
new file mode 100644
index 000000000..bc25a6b7a
--- /dev/null
+++ b/grub-core/loader/hurdhelper.c
@@ -0,0 +1,201 @@
+/* hurdhelper.c - helper for loading GNU/Hurd multiboot modules. */
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2022  Free Software Foundation, Inc.
+ *
+ *  GRUB is free software: you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation, either version 3 of the License, or
+ *  (at your option) any later version.
+ *
+ *  GRUB is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
+ */
+
+#include <grub/loader.h>
+#include <grub/command.h>
+#ifdef GRUB_USE_MULTIBOOT2
+#include <grub/multiboot2.h>
+#define GRUB_MULTIBOOT(x) grub_multiboot2_ ## x
+#else
+#include <grub/multiboot.h>
+#define GRUB_MULTIBOOT(x) grub_multiboot_ ## x
+#endif
+#include <grub/cpu/multiboot.h>
+#include <grub/memory.h>
+#include <grub/dl.h>
+#include <grub/err.h>
+
+#define MBI_STRLEN 512
+
+#define HURD_FS_PARAMS1=09=09"--multiboot-command-line=3D${kernel-command-=
line}"
+#define HURD_FS_PARAMS2=09=09"--store-type=3Dtyped"
+#define HURD_FS_PARAMS3=09=09"${root}"
+#define HURD_HOST_PRIV=09=09"--host-priv-port=3D${host-port}"
+#define HURD_DEV_MASTER=09=09"--device-master-port=3D${device-port}"
+#define HURD_PREFIX=09=09"/hurd/"
+#define LIB_PREFIX=09=09"/lib/"
+#define FS_TASK=09=09=09"ext2fs"
+#define EXEC_TASK=09=09"exec"
+#define LD_SO_1=09=09=09"ld.so.1"
+#define STATIC_SUFFIX=09=09".static"
+
+GRUB_MOD_LICENSE ("GPLv3+");
+
+static grub_dl_t my_mod;
+
+static int
+is_fs_task (char *arg)
+{
+  if (!grub_strncmp(arg, FS_TASK, 6))
+    return 1;
+  else
+    return 0;
+}
+
+static int
+is_exec_task (char *arg)
+{
+  if (!grub_strncmp(arg, EXEC_TASK, 4))
+    return 1;
+  else
+    return 0;
+}
+
+static const char *
+lookup_suffix (char *arg)
+{
+  if (is_exec_task(arg))
+    return "";
+  else
+    return STATIC_SUFFIX;
+}
+
+static int
+zalloc_array(char *base[], int members, int size)
+{
+  int i;
+
+  for (i =3D 0; i < members; i++)
+    {
+      base[i] =3D grub_zalloc(size);
+      if (!base[i])
+        goto free_and_fail;
+    }
+  return 0;
+
+free_and_fail:
+  for (i--; i > 0; i--)
+    grub_free(base[i]);
+  return 1;
+}
+
+static grub_err_t
+grub_cmd_hurdmodules (grub_command_t cmd __attribute__ ((unused)),
+=09=09      int argc, char *argv[])
+{
+  int err;
+
+  if (argc < 2)
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("minimum two filenames ex=
pected"));
+
+  /* first module has different args */
+  {
+    char *new_argv[10];
+    err =3D zalloc_array(new_argv, 10, MBI_STRLEN);
+    if (err)
+      return grub_error (GRUB_ERR_OUT_OF_MEMORY, "can't create array for h=
urdhelper");
+    grub_snprintf(new_argv[0], MBI_STRLEN, "%s%s%s", HURD_PREFIX, argv[0],=
 lookup_suffix(argv[0]));
+    grub_snprintf(new_argv[1], MBI_STRLEN, "%s", argv[0]);
+    grub_snprintf(new_argv[2], MBI_STRLEN, "%s", HURD_HOST_PRIV);
+    grub_snprintf(new_argv[3], MBI_STRLEN, "%s", HURD_DEV_MASTER);
+    grub_snprintf(new_argv[4], MBI_STRLEN, "%s", is_fs_task(argv[0]) ? HUR=
D_FS_PARAMS1 : "");
+    grub_snprintf(new_argv[5], MBI_STRLEN, "--next-task=3D${%s-task}", arg=
v[1]);
+    grub_snprintf(new_argv[6], MBI_STRLEN, "%s", is_fs_task(argv[0]) ? HUR=
D_FS_PARAMS2 : "");
+    grub_snprintf(new_argv[7], MBI_STRLEN, "%s", is_fs_task(argv[0]) ? HUR=
D_FS_PARAMS3 : "");
+    grub_snprintf(new_argv[8], MBI_STRLEN, "$(task-create)");
+    grub_snprintf(new_argv[9], MBI_STRLEN, "$(task-resume)");
+    err =3D GRUB_MULTIBOOT (cmd_module) (10, new_argv);
+    grub_free(new_argv[0]);
+    grub_free(new_argv[1]);
+    grub_free(new_argv[2]);
+    grub_free(new_argv[3]);
+    grub_free(new_argv[4]);
+    grub_free(new_argv[5]);
+    grub_free(new_argv[6]);
+    grub_free(new_argv[7]);
+    grub_free(new_argv[8]);
+    grub_free(new_argv[9]);
+    if (err)
+      return err;
+  }
+
+  argc--;
+  argv++;
+  for (; argc > 1 && !is_exec_task(argv[0]); argc--, argv++)
+    {
+      char *new_argv[7];
+      err =3D zalloc_array(new_argv, 7, MBI_STRLEN);
+      if (err)
+        return grub_error (GRUB_ERR_OUT_OF_MEMORY, "can't create array for=
 hurdhelper");
+      grub_snprintf(new_argv[0], MBI_STRLEN, "%s%s%s", HURD_PREFIX, argv[0=
], lookup_suffix(argv[0]));
+      grub_snprintf(new_argv[1], MBI_STRLEN, "%s", argv[0]);
+      grub_snprintf(new_argv[2], MBI_STRLEN, "%s", is_fs_task(argv[0]) ? H=
URD_FS_PARAMS1 : "");
+      grub_snprintf(new_argv[3], MBI_STRLEN, "--next-task=3D${%s-task}", a=
rgv[1]);
+      grub_snprintf(new_argv[4], MBI_STRLEN, "%s", is_fs_task(argv[0]) ? H=
URD_FS_PARAMS2 : "");
+      grub_snprintf(new_argv[5], MBI_STRLEN, "%s", is_fs_task(argv[0]) ? H=
URD_FS_PARAMS3 : "");
+      grub_snprintf(new_argv[6], MBI_STRLEN, "$(%s-task=3Dtask-create)", a=
rgv[0]);
+      err =3D GRUB_MULTIBOOT (cmd_module) (7, new_argv);
+      grub_free(new_argv[0]);
+      grub_free(new_argv[1]);
+      grub_free(new_argv[2]);
+      grub_free(new_argv[3]);
+      grub_free(new_argv[4]);
+      grub_free(new_argv[5]);
+      grub_free(new_argv[6]);
+      if (err)
+        return err;
+    }
+
+  /* exec module has different args */
+  {
+    char *new_argv[4];
+    err =3D zalloc_array(new_argv, 4, MBI_STRLEN);
+    if (err)
+      return grub_error (GRUB_ERR_OUT_OF_MEMORY, "can't create array for h=
urdhelper");
+    grub_snprintf(new_argv[0], MBI_STRLEN, "%s%s", LIB_PREFIX, LD_SO_1);
+    grub_snprintf(new_argv[1], MBI_STRLEN, "%s", EXEC_TASK);
+    grub_snprintf(new_argv[2], MBI_STRLEN, "%s%s", HURD_PREFIX, EXEC_TASK)=
;
+    grub_snprintf(new_argv[3], MBI_STRLEN, "$(%s-task=3Dtask-create)", EXE=
C_TASK);
+    err =3D GRUB_MULTIBOOT (cmd_module) (4, new_argv);
+    grub_free(new_argv[0]);
+    grub_free(new_argv[1]);
+    grub_free(new_argv[2]);
+    grub_free(new_argv[3]);
+    if (err)
+      return err;
+  }
+
+  return GRUB_ERR_NONE;
+}
+
+static grub_command_t cmd_hurdmodules;
+
+GRUB_MOD_INIT(hurdhelper)
+{
+  cmd_hurdmodules =3D
+    grub_register_command ("hurdmodules", grub_cmd_hurdmodules,
+=09=09=09   0, N_("Load a HURD of multiboot modules."));
+
+  my_mod =3D mod;
+}
+
+GRUB_MOD_FINI(hurdhelper)
+{
+  grub_unregister_command (cmd_hurdmodules);
+}
diff --git a/grub-core/loader/multiboot.c b/grub-core/loader/multiboot.c
index facb13f3d..1edb9048d 100644
--- a/grub-core/loader/multiboot.c
+++ b/grub-core/loader/multiboot.c
@@ -440,6 +440,12 @@ grub_cmd_module (grub_command_t cmd __attribute__ ((un=
used)),
   return GRUB_ERR_NONE;
 }
=20
+grub_err_t
+GRUB_MULTIBOOT (cmd_module) (int argc, char *argv[])
+{
+  return grub_cmd_module (NULL, argc, argv);
+}
+
 static grub_command_t cmd_multiboot, cmd_module;
=20
 GRUB_MOD_INIT(multiboot)
diff --git a/include/grub/multiboot.h b/include/grub/multiboot.h
index bd0a9873e..d801c5ecd 100644
--- a/include/grub/multiboot.h
+++ b/include/grub/multiboot.h
@@ -46,6 +46,7 @@ void grub_multiboot_free_mbi (void);
 grub_err_t grub_multiboot_init_mbi (int argc, char *argv[]);
 grub_err_t grub_multiboot_add_module (grub_addr_t start, grub_size_t size,
 =09=09=09=09      int argc, char *argv[]);
+grub_err_t grub_multiboot_cmd_module (int argc, char *argv[]);
 void grub_multiboot_set_bootdev (void);
 void
 grub_multiboot_add_elfsyms (grub_size_t num, grub_size_t entsize,
diff --git a/include/grub/multiboot2.h b/include/grub/multiboot2.h
index 502d34ef1..6f790863c 100644
--- a/include/grub/multiboot2.h
+++ b/include/grub/multiboot2.h
@@ -38,6 +38,7 @@ void grub_multiboot2_free_mbi (void);
 grub_err_t grub_multiboot2_init_mbi (int argc, char *argv[]);
 grub_err_t grub_multiboot2_add_module (grub_addr_t start, grub_size_t size=
,
 =09=09=09=09      int argc, char *argv[]);
+grub_err_t grub_multiboot2_cmd_module (int argc, char *argv[]);
 void grub_multiboot2_set_bootdev (void);
 void
 grub_multiboot2_add_elfsyms (grub_size_t num, grub_size_t entsize,
--=20
2.40.1



