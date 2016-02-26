Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aZGLb-0001Ow-GU
	for mharc-grub-devel@gnu.org; Fri, 26 Feb 2016 06:14:11 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59485)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1aZGLY-0001J2-Fi
	for grub-devel@gnu.org; Fri, 26 Feb 2016 06:14:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1aZGLX-0001Ni-GW
	for grub-devel@gnu.org; Fri, 26 Feb 2016 06:14:08 -0500
Received: from mx1.redhat.com ([209.132.183.28]:56907)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1aZGLX-0001Ne-AW
	for grub-devel@gnu.org; Fri, 26 Feb 2016 06:14:07 -0500
Received: from int-mx10.intmail.prod.int.phx2.redhat.com
	(int-mx10.intmail.prod.int.phx2.redhat.com [10.5.11.23])
	by mx1.redhat.com (Postfix) with ESMTPS id DCE1964447;
	Fri, 26 Feb 2016 11:14:06 +0000 (UTC)
Received: from magi-f22.redhat.com (vpn1-4-165.pek2.redhat.com [10.72.4.165])
	by int-mx10.intmail.prod.int.phx2.redhat.com (8.14.4/8.14.4) with
	ESMTP id u1QBDrII027108; Fri, 26 Feb 2016 06:14:01 -0500
From: fu.wei@linaro.org
To: grub-devel@gnu.org, arvidjaar@gmail.com, phcoder@gmail.com
Subject: [PATCH v3 1/4] i386,
	xen: Add xen_hypervisor and xen_module aliases for i386
Date: Fri, 26 Feb 2016 19:13:28 +0800
Message-Id: <1456485211-32695-2-git-send-email-fu.wei@linaro.org>
In-Reply-To: <1456485211-32695-1-git-send-email-fu.wei@linaro.org>
References: <1456485211-32695-1-git-send-email-fu.wei@linaro.org>
X-Scanned-By: MIMEDefang 2.68 on 10.5.11.23
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-4.5.16
	(mx1.redhat.com [10.5.110.39]);
	Fri, 26 Feb 2016 11:14:07 +0000 (UTC)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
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
X-List-Received-Date: Fri, 26 Feb 2016 11:14:10 -0000

From: Fu Wei <fu.wei@linaro.org>

Signed-off-by: Fu Wei <fu.wei@linaro.org>
---
 grub-core/loader/i386/xen.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/grub-core/loader/i386/xen.c b/grub-core/loader/i386/xen.c
index c4d9689..15b0727 100644
--- a/grub-core/loader/i386/xen.c
+++ b/grub-core/loader/i386/xen.c
@@ -689,6 +689,7 @@ fail:
 }
 
 static grub_command_t cmd_xen, cmd_initrd, cmd_module, cmd_multiboot;
+static grub_command_t cmd_xen_hypervisor, cmd_xen_module;
 
 GRUB_MOD_INIT (xen)
 {
@@ -696,10 +697,14 @@ GRUB_MOD_INIT (xen)
 				   0, N_("Load Linux."));
   cmd_multiboot = grub_register_command ("multiboot", grub_cmd_xen,
 					 0, N_("Load Linux."));
+  cmd_xen_hypervisor = grub_register_command ("xen_hypervisor", grub_cmd_xen,
+					      0, N_("Load Linux."));
   cmd_initrd = grub_register_command ("initrd", grub_cmd_initrd,
 				      0, N_("Load initrd."));
   cmd_module = grub_register_command ("module", grub_cmd_module,
 				      0, N_("Load module."));
+  cmd_xen_module = grub_register_command ("xen_module", grub_cmd_module,
+				      0, N_("Load module."));
   my_mod = mod;
 }
 
@@ -709,4 +714,6 @@ GRUB_MOD_FINI (xen)
   grub_unregister_command (cmd_initrd);
   grub_unregister_command (cmd_multiboot);
   grub_unregister_command (cmd_module);
+  grub_unregister_command (cmd_xen_module);
+  grub_unregister_command (cmd_xen_hypervisor);
 }
-- 
2.5.0


