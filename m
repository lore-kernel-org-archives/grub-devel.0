Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YvTLC-0004cT-Mx
	for mharc-grub-devel@gnu.org; Thu, 21 May 2015 12:29:02 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33211)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dannf@dannf.org>) id 1YvTLA-0004bc-1R
	for grub-devel@gnu.org; Thu, 21 May 2015 12:29:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dannf@dannf.org>) id 1YvTL5-0007NA-B9
	for grub-devel@gnu.org; Thu, 21 May 2015 12:28:59 -0400
Received: from complete.lackof.org ([198.49.126.79]:54042)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dannf@dannf.org>) id 1YvTL5-0007Mg-7T
	for grub-devel@gnu.org; Thu, 21 May 2015 12:28:55 -0400
Received: from localhost (c-107-2-141-92.hsd1.co.comcast.net [107.2.141.92])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(Client did not present a certificate)
	by complete.lackof.org (Postfix) with ESMTPSA id BAC6133E0147;
	Thu, 21 May 2015 10:28:52 -0600 (MDT)
From: dann frazier <dann.frazier@canonical.com>
To: grub-devel@gnu.org
Subject: [PATCH] arm64/setjmp: Add missing license macro
Date: Thu, 21 May 2015 10:28:48 -0600
Message-Id: <1432225728-14020-1-git-send-email-dann.frazier@canonical.com>
X-Mailer: git-send-email 2.1.4
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 198.49.126.79
Cc: Leif Lindholm <leif.lindholm@linaro.org>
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
X-List-Received-Date: Thu, 21 May 2015 16:29:00 -0000

Including the setjmp module in an arm64-efi image will cause it to
immediately exit with an "incompatible license" error.

The source file includes a GPLv3+ boilerplate, so fix this by declaring a
GPLv3+ license using the GRUB_MOD_LICENSE macro.

Signed-off-by: dann frazier <dann.frazier@canonical.com>
---
 grub-core/lib/arm64/setjmp.S | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/grub-core/lib/arm64/setjmp.S b/grub-core/lib/arm64/setjmp.S
index adaafe4..eabfd99 100644
--- a/grub-core/lib/arm64/setjmp.S
+++ b/grub-core/lib/arm64/setjmp.S
@@ -17,8 +17,10 @@
  */
 
 #include <grub/symbol.h>
+#include <grub/dl.h>
 
 	.file	"setjmp.S"
+GRUB_MOD_LICENSE "GPLv3+"
 	.text
 
 /*
-- 
2.1.4


