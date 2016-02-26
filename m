Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aZGLi-0001aM-RD
	for mharc-grub-devel@gnu.org; Fri, 26 Feb 2016 06:14:18 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59561)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1aZGLf-0001Vq-S4
	for grub-devel@gnu.org; Fri, 26 Feb 2016 06:14:16 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1aZGLc-0001Oq-MK
	for grub-devel@gnu.org; Fri, 26 Feb 2016 06:14:15 -0500
Received: from mx1.redhat.com ([209.132.183.28]:48663)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1aZGLc-0001Oj-GT
	for grub-devel@gnu.org; Fri, 26 Feb 2016 06:14:12 -0500
Received: from int-mx10.intmail.prod.int.phx2.redhat.com
	(int-mx10.intmail.prod.int.phx2.redhat.com [10.5.11.23])
	by mx1.redhat.com (Postfix) with ESMTPS id 27AEC51F;
	Fri, 26 Feb 2016 11:14:12 +0000 (UTC)
Received: from magi-f22.redhat.com (vpn1-4-165.pek2.redhat.com [10.72.4.165])
	by int-mx10.intmail.prod.int.phx2.redhat.com (8.14.4/8.14.4) with
	ESMTP id u1QBDrIJ027108; Fri, 26 Feb 2016 06:14:07 -0500
From: fu.wei@linaro.org
To: grub-devel@gnu.org, arvidjaar@gmail.com, phcoder@gmail.com
Subject: [PATCH v3 2/4] arm64: add "--nounzip" option support in xen_module
	command
Date: Fri, 26 Feb 2016 19:13:29 +0800
Message-Id: <1456485211-32695-3-git-send-email-fu.wei@linaro.org>
In-Reply-To: <1456485211-32695-1-git-send-email-fu.wei@linaro.org>
References: <1456485211-32695-1-git-send-email-fu.wei@linaro.org>
X-Scanned-By: MIMEDefang 2.68 on 10.5.11.23
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 209.132.183.28
Cc: xen-devel@lists.xensource.com, Ian.Campbell@citrix.com, jcm@redhat.com,
	julien.grall@linaro.org, leif.lindholm@linaro.org,
	linaro-uefi@lists.linaro.org, Fu Wei <fu.wei@linaro.org>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 26 Feb 2016 11:14:16 -0000

From: Fu Wei <fu.wei@linaro.org>

This patch adds "--nounzip" option support in order to
be compatible with the module command of i386, then we can
simplify grub-mkconfig support code.

Signed-off-by: Fu Wei <fu.wei@linaro.org>
---
 grub-core/loader/arm64/xen_boot.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/grub-core/loader/arm64/xen_boot.c b/grub-core/loader/arm64/xen_boot.c
index 8ae43d7..d63e631 100644
--- a/grub-core/loader/arm64/xen_boot.c
+++ b/grub-core/loader/arm64/xen_boot.c
@@ -20,6 +20,7 @@
 #include <grub/charset.h>
 #include <grub/command.h>
 #include <grub/err.h>
+#include <grub/env.h>
 #include <grub/file.h>
 #include <grub/fdt.h>
 #include <grub/list.h>
@@ -379,6 +380,20 @@ grub_cmd_xen_module (grub_command_t cmd __attribute__((unused)),
 
   struct xen_boot_binary *module = NULL;
   grub_file_t file = 0;
+  int nounzip = 0;
+
+  if (!argc)
+    {
+      grub_error (GRUB_ERR_BAD_ARGUMENT, N_("filename expected"));
+      goto fail;
+    }
+
+  if (grub_strcmp (argv[0], "--nounzip") == 0)
+    {
+      argv++;
+      argc--;
+      nounzip = 1;
+    }
 
   if (!argc)
     {
@@ -403,6 +418,8 @@ grub_cmd_xen_module (grub_command_t cmd __attribute__((unused)),
 
   grub_dprintf ("xen_loader", "Init module and node info\n");
 
+  if (nounzip)
+    grub_file_filter_disable_compression ();
   file = grub_file_open (argv[0]);
   if (!file)
     goto fail;
-- 
2.5.0


