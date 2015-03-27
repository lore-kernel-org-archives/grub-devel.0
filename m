Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YbbsF-0001Ha-Jj
	for mharc-grub-devel@gnu.org; Fri, 27 Mar 2015 17:33:03 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42632)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <srn@prgmr.com>) id 1YbaNJ-0001iC-D4
	for grub-devel@gnu.org; Fri, 27 Mar 2015 15:57:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <srn@prgmr.com>) id 1YbaNF-0001Dv-Dk
	for grub-devel@gnu.org; Fri, 27 Mar 2015 15:57:01 -0400
Received: from mail.prgmr.com ([71.19.149.6]:44984)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <srn@prgmr.com>) id 1YbaNF-0001DY-8o
	for grub-devel@gnu.org; Fri, 27 Mar 2015 15:56:57 -0400
Received: from localhost.localdomain
	(173-228-60-157.dsl.dynamic.fusionbroadband.com [173.228.60.157])
	(Authenticated sender: srn)
	by mail.prgmr.com (Postfix) with ESMTPSA id 6544228C001;
	Fri, 27 Mar 2015 15:58:20 -0400 (EDT)
From: Sarah Newman <srn@prgmr.com>
To: grub-devel@gnu.org
Subject: [PATCH] grub-core/loader/i386/xen.c: Initialized initrd_ctx so we
	don't free a random pointer from the stack.
Date: Fri, 27 Mar 2015 12:56:43 -0700
Message-Id: <1427486203-8265-1-git-send-email-srn@prgmr.com>
X-Mailer: git-send-email 1.9.1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 71.19.149.6
X-Mailman-Approved-At: Fri, 27 Mar 2015 17:33:02 -0400
Cc: Sarah Newman <srn@prgmr.com>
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
X-List-Received-Date: Fri, 27 Mar 2015 19:57:02 -0000

Signed-off-by: Sarah Newman <srn@prgmr.com>
---
 grub-core/loader/i386/xen.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/loader/i386/xen.c b/grub-core/loader/i386/xen.c
index c16b4b2..c4d9689 100644
--- a/grub-core/loader/i386/xen.c
+++ b/grub-core/loader/i386/xen.c
@@ -521,7 +521,7 @@ grub_cmd_initrd (grub_command_t cmd __attribute__ ((unused)),
 {
   grub_size_t size = 0;
   grub_err_t err;
-  struct grub_linux_initrd_context initrd_ctx;
+  struct grub_linux_initrd_context initrd_ctx = { 0, 0, 0 };
   grub_relocator_chunk_t ch;
 
   if (argc == 0)
-- 
1.9.1


