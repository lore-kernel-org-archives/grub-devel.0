Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d5Rta-0004Aw-Mz
	for mharc-grub-devel@gnu.org; Tue, 02 May 2017 03:06:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59663)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1d5RtX-00049d-VI
	for grub-devel@gnu.org; Tue, 02 May 2017 03:06:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1d5RtX-0007JH-1G
	for grub-devel@gnu.org; Tue, 02 May 2017 03:06:47 -0400
Received: from mx1.redhat.com ([209.132.183.28]:33992)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <fu.wei@linaro.org>) id 1d5RtW-0007Iw-RC
	for grub-devel@gnu.org; Tue, 02 May 2017 03:06:46 -0400
Received: from smtp.corp.redhat.com (int-mx01.intmail.prod.int.phx2.redhat.com
	[10.5.11.11])
	(using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mx1.redhat.com (Postfix) with ESMTPS id 89B512DBB85;
	Tue,  2 May 2017 07:06:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.3.2 mx1.redhat.com 89B512DBB85
Authentication-Results: ext-mx05.extmail.prod.ext.phx2.redhat.com;
	dmarc=fail (p=none dis=none) header.from=linaro.org
Authentication-Results: ext-mx05.extmail.prod.ext.phx2.redhat.com;
	spf=fail smtp.mailfrom=fu.wei@linaro.org
DKIM-Filter: OpenDKIM Filter v2.11.0 mx1.redhat.com 89B512DBB85
Received: from Rei-Ayanami.localdomain.com (ovpn-8-44.pek2.redhat.com
	[10.72.8.44])
	by smtp.corp.redhat.com (Postfix) with ESMTP id B57E57D979;
	Tue,  2 May 2017 07:06:39 +0000 (UTC)
From: fu.wei@linaro.org
To: dkiper@net-space.pl, grub-devel@gnu.org, arvidjaar@gmail.com,
	phcoder@gmail.com
Cc: linaro-uefi@lists.linaro.org, Ian.Campbell@citrix.com,
	julien.grall@arm.com, xen-devel@lists.xensource.com, jcm@redhat.com,
	leif.lindholm@linaro.org, sstabellini@kernel.org,
	Fu Wei <fu.wei@linaro.org>
Subject: [PATCH v7 1/3] arm64: add "--nounzip" option support in xen_module
	command
Date: Tue,  2 May 2017 15:06:25 +0800
Message-Id: <20170502070627.11389-2-fu.wei@linaro.org>
In-Reply-To: <20170502070627.11389-1-fu.wei@linaro.org>
References: <20170502070627.11389-1-fu.wei@linaro.org>
X-Scanned-By: MIMEDefang 2.79 on 10.5.11.11
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-4.5.16
	(mx1.redhat.com [10.5.110.29]);
	Tue, 02 May 2017 07:06:46 +0000 (UTC)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.132.183.28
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
X-List-Received-Date: Tue, 02 May 2017 07:06:48 -0000

From: Fu Wei <fu.wei@linaro.org>

This patch adds "--nounzip" option support in order to
be compatible with the module command of multiboot on other architecture,
by this way we can simplify grub-mkconfig support code.

This patch also allow us to use zip compressed module(like Linux kernel
"vmlinuz*" for Dom0).

Signed-off-by: Fu Wei <fu.wei@linaro.org>
---
 grub-core/loader/arm64/xen_boot.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/grub-core/loader/arm64/xen_boot.c b/grub-core/loader/arm64/xen_boot.c
index a914eb8..0878364 100644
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
2.9.3


