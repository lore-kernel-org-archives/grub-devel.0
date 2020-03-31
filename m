Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jJEGz-00062w-LF
	for mharc-grub-devel@gnu.org; Tue, 31 Mar 2020 06:37:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50851)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <f.suligoi@asem.it>) id 1jJEGw-00061U-FW
 for grub-devel@gnu.org; Tue, 31 Mar 2020 06:37:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <f.suligoi@asem.it>) id 1jJEGt-0004or-C5
 for grub-devel@gnu.org; Tue, 31 Mar 2020 06:37:29 -0400
Received: from smtp.asem.it ([151.1.184.197]:51648)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <f.suligoi@asem.it>) id 1jJEGs-0004iS-QH
 for grub-devel@gnu.org; Tue, 31 Mar 2020 06:37:27 -0400
Received: from webmail.asem.it by asem.it (smtp.asem.it)
 (SecurityGateway 6.5.2) with ESMTP id SG000176210.MSG 
 for <grub-devel@gnu.org>; Tue, 31 Mar 2020 12:37:16 +0200S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; s=s1024; d=asem.it;
 h=from:to:cc:subject:date:message-id:mime-version:content-type;
 bh=ZI/GEW2xQbtMb0/VSR3eafV0tWQdqsV5TBQlX2qUX8U=;
 b=JY5DTxOGhGwU9q6rfB+NEAuCCf5CkT/uE9ECTUqxpz9dDZqXB8eduShthBTina
 /sERaQ5E5XDlUKb0G95bnNECAayhsEwOVCkY0p4+SdBU5kl2E3+ofEHt9SsO0U
 TMT4kNh330JMk31CEa3tIQrhIdeIzvpNrnpQVzbtoI+fcos=
Received: from ASAS044.asem.intra (172.16.16.44) by ASAS044.asem.intra
 (172.16.16.44) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256_P256) id 15.1.1261.35; Tue, 31
 Mar 2020 12:37:15 +0200
Received: from flavio-x.asem.intra (172.16.17.208) by ASAS044.asem.intra
 (172.16.16.44) with Microsoft SMTP Server id 15.1.1261.35 via Frontend
 Transport; Tue, 31 Mar 2020 12:37:15 +0200
From: Flavio Suligoi <f.suligoi@asem.it>
To: The development of GNU GRUB <grub-devel@gnu.org>, Paul Menzel
 <pmenzel@molgen.mpg.de>
CC: Flavio Suligoi <f.suligoi@asem.it>
Subject: [PATCH v1] version: add a module to get GRUB version
Date: Tue, 31 Mar 2020 12:37:13 +0200
Message-ID: <1585651033-26768-1-git-send-email-f.suligoi@asem.it>
X-Mailer: git-send-email 2.7.4
MIME-Version: 1.0
Content-Type: text/plain
X-SGHeloLookup-Result: pass smtp.helo=webmail.asem.it (ip=172.16.16.44)
X-SGSPF-Result: none (smtp.asem.it)
X-SGOP-RefID: str=0001.0A090215.5E831D5C.000A, ss=1, re=0.000, recu=0.000,
 reip=0.000, cl=1, cld=1, fgs=0 (_st=1 _vt=0 _iwf=0)
X-detected-operating-system: by eggs.gnu.org: Windows NT kernel [generic]
 [fuzzy]
X-Received-From: 151.1.184.197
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
X-List-Received-Date: Tue, 31 Mar 2020 10:37:32 -0000

Sometimes, writing a custom grub.cfg configuration file,
especially with embedded systems, it is indispensable
to know the version of the running GRUB.
This is essential for every automatic sw update procedure.

Additionally to the standard GRUB version, I added a
supplementary "OEM" version, to keep track of the OEM
custom GRUB version.

For further script test and processing, the version
can be also saved in an environment variable.

Command syntax:

grub> help version
Usage: version [OPTIONS]

Print GRUB or GRUB+OEM version.
If --set is specified, the version is assigned to variable.

-s, --set=VARNAME       Assign return value to variable VARNAME.
-o, --oem               Add OEM version.
-h, --help              Display this help and exit.
-u, --usage             Display the usage of this command and exit.
grub>

Signed-off-by: Flavio Suligoi <f.suligoi@asem.it>
Reviewed-by: Paul Menzel <pmenzel@molgen.mpg.de>

---

v1: - cosmetic changes


 Makefile.am                  |  2 +-
 docs/grub.texi               |  9 +++++
 grub-core/Makefile.core.def  |  5 +++
 grub-core/commands/version.c | 93 ++++++++++++++++++++++++++++++++++++++++++++
 include/oem.h                | 25 ++++++++++++
 5 files changed, 133 insertions(+), 1 deletion(-)
 create mode 100644 grub-core/commands/version.c
 create mode 100644 include/oem.h

diff --git a/Makefile.am b/Makefile.am
index bf9c1ba..151a437 100644
--- a/Makefile.am
+++ b/Makefile.am
@@ -425,7 +425,7 @@ if COND_i386_coreboot
 FS_PAYLOAD_MODULES ?= $(shell cat grub-core/fs.lst)
 default_payload.elf: grub-mkstandalone grub-mkimage FORCE
 	test -f $@ && rm $@ || true
-	pkgdatadir=. ./grub-mkstandalone --grub-mkimage=./grub-mkimage -O i386-coreboot -o $@ --modules='ahci pata ehci uhci ohci usb_keyboard usbms part_msdos ext2 fat at_keyboard part_gpt usbserial_usbdebug cbfs' --install-modules='ls linux search configfile normal cbtime cbls memrw iorw minicmd lsmmap lspci halt reboot hexdump pcidump regexp setpci lsacpi chain test serial multiboot cbmemc linux16 gzio echo help syslinuxcfg xnu $(FS_PAYLOAD_MODULES) password_pbkdf2 $(EXTRA_PAYLOAD_MODULES)' --fonts= --themes= --locales= -d grub-core/ /boot/grub/grub.cfg=$(srcdir)/coreboot.cfg
+	pkgdatadir=. ./grub-mkstandalone --grub-mkimage=./grub-mkimage -O i386-coreboot -o $@ --modules='ahci pata ehci uhci ohci usb_keyboard usbms part_msdos ext2 fat at_keyboard part_gpt usbserial_usbdebug cbfs' --install-modules='ls linux search configfile normal cbtime cbls memrw iorw minicmd lsmmap lspci halt reboot hexdump pcidump regexp setpci lsacpi chain test serial multiboot cbmemc linux16 gzio echo help syslinuxcfg xnu $(FS_PAYLOAD_MODULES) password_pbkdf2 version $(EXTRA_PAYLOAD_MODULES)' --fonts= --themes= --locales= -d grub-core/ /boot/grub/grub.cfg=$(srcdir)/coreboot.cfg
 endif
 
 endif
diff --git a/docs/grub.texi b/docs/grub.texi
index 83979af..514e974 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -4013,6 +4013,7 @@ you forget a command, you can run the command @command{help}
 * uppermem::                    Set the upper memory size
 @comment * vbeinfo::                     List available video modes
 * verify_detached::             Verify detached digital signature
+* version::                     Show GRUB (or GRUB+OEM) version
 * videoinfo::                   List available video modes
 @comment * xen_*::              Xen boot commands for AArch64
 * wrmsr::                       Write values to model-specific registers
@@ -5374,6 +5375,14 @@ successfully.  If validation fails, it is set to a non-zero value.
 @xref{Using digital signatures}, for more information.
 @end deffn
 
+@node version
+@subsection version
+@deffn Command version [@option{--set} var] [@option{--oem}]
+Display GRUB version. If option @option{--oem} is given, display also
+the OEM version.
+If option @option{--set} is given, store the version instead of printing it.
+@end deffn
+
 @node videoinfo
 @subsection videoinfo
 
diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index 48b82e7..357d750 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -2534,3 +2534,8 @@ module = {
   common = commands/i386/wrmsr.c;
   enable = x86;
 };
+
+module = {
+  name = version;
+  common = commands/version.c;
+};
diff --git a/grub-core/commands/version.c b/grub-core/commands/version.c
new file mode 100644
index 0000000..5191d2b
--- /dev/null
+++ b/grub-core/commands/version.c
@@ -0,0 +1,93 @@
+/* version.c - command to print GRUB version and GRUB+OEM version  */
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2020  Free Software Foundation, Inc.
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
+#include <grub/dl.h>
+#include <grub/command.h>
+#include <grub/misc.h>
+#include <grub/mm.h>
+#include <grub/env.h>
+#include <grub/extcmd.h>
+#include <grub/i18n.h>
+#include <oem.h>
+
+GRUB_MOD_LICENSE ("GPLv3+");
+
+static const struct grub_arg_option options[] =
+{
+  { "set", 's', 0, N_("Assign return value to variable VARNAME."), N_("VARNAME"),
+    ARG_TYPE_STRING },
+  { "oem", 'o', 0, N_("Add OEM version."), 0, 0 },
+  { 0, 0, 0, 0, 0, 0 }
+};
+
+static grub_err_t
+grub_cmd_version (grub_extcmd_context_t ctxt,
+                  int argc,
+                  char **args __attribute__ ((unused)))
+{
+  char *buf = 0;
+  unsigned int package_len, oem_len;
+
+  if (argc > 0) {
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("no argument(s) required"));
+  }
+
+  package_len = sizeof (PACKAGE_VERSION);
+  oem_len = sizeof (PACKAGE_VERSION_OEM);
+
+  buf = grub_malloc (package_len + oem_len + 1);
+  if (!buf)
+    return grub_errno;
+
+  /* Package version */
+  grub_strcpy (buf, PACKAGE_VERSION);
+
+  /* OEM version required? */
+  if (ctxt->state[1].set) {
+    grub_strncpy (buf + package_len -1, "_", 1);
+    grub_strncpy (buf + package_len, PACKAGE_VERSION_OEM, oem_len);
+  }
+
+  /* Set env variable required? */
+  if (ctxt->state[0].set) {
+    grub_env_set (ctxt->state[0].arg, buf);
+  } else {
+    grub_printf ("%s", buf);
+  }
+
+  grub_free(buf);
+
+  return 0;
+}
+
+static grub_extcmd_t cmd;
+
+GRUB_MOD_INIT(version)
+{
+  cmd = grub_register_extcmd ("version", grub_cmd_version, 0,
+                              N_("[OPTIONS]"),
+                              N_("\nPrint GRUB or GRUB+OEM version.\n"
+                              N_("If --set is specified, the version is "
+                              "assigned to variable.")), options);
+}
+
+GRUB_MOD_FINI(version)
+{
+  grub_unregister_extcmd (cmd);
+}
diff --git a/include/oem.h b/include/oem.h
new file mode 100644
index 0000000..d38d589
--- /dev/null
+++ b/include/oem.h
@@ -0,0 +1,25 @@
+/* oem.h - Misc info for OEM customization  */
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2020  Free Software Foundation, Inc.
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
+#ifndef GRUB_OEM_CUSTOMIZATION_HEADER
+#define GRUB_OEM_CUSTOMIZATION_HEADER	1
+
+#define PACKAGE_VERSION_OEM	"v1.0.0"
+
+#endif	/* ! GRUB_OEM_CUSTOMIZATION_HEADER */
-- 
2.7.4


