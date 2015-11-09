Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zvn49-0005gk-QB
	for mharc-grub-devel@gnu.org; Mon, 09 Nov 2015 09:05:01 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:32842)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <wefu@redhat.com>) id 1Zvn45-0005gT-5B
	for grub-devel@gnu.org; Mon, 09 Nov 2015 09:05:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <wefu@redhat.com>) id 1Zvn41-0003Hc-US
	for grub-devel@gnu.org; Mon, 09 Nov 2015 09:04:57 -0500
Received: from mx1.redhat.com ([209.132.183.28]:40474)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <wefu@redhat.com>) id 1Zvn41-0003HX-P7
	for grub-devel@gnu.org; Mon, 09 Nov 2015 09:04:53 -0500
Received: from int-mx09.intmail.prod.int.phx2.redhat.com
	(int-mx09.intmail.prod.int.phx2.redhat.com [10.5.11.22])
	by mx1.redhat.com (Postfix) with ESMTPS id 35EB4C0B60E6;
	Mon,  9 Nov 2015 14:04:52 +0000 (UTC)
Received: from magi-f22.redhat.com (vpn1-6-175.pek2.redhat.com [10.72.6.175])
	by int-mx09.intmail.prod.int.phx2.redhat.com (8.14.4/8.14.4) with
	ESMTP id tA9E4gwx024736; Mon, 9 Nov 2015 09:04:43 -0500
From: fu.wei@linaro.org
To: grub-devel@gnu.org, arvidjaar@gmail.com, phcoder@gmail.com
Subject: [PATCH] arm64: Add the missing license macro in fdt module
Date: Mon,  9 Nov 2015 22:04:27 +0800
Message-Id: <1447077867-8902-1-git-send-email-fu.wei@linaro.org>
X-Scanned-By: MIMEDefang 2.68 on 10.5.11.22
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 209.132.183.28
Cc: xen-devel@lists.xensource.com, Ian.Campbell@citrix.com,
	stefano.stabellini@eu.citrix.com, jcm@redhat.com,
	leif.lindholm@linaro.org, linaro-uefi@lists.linaro.org,
	Fu Wei <fu.wei@linaro.org>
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
X-List-Received-Date: Mon, 09 Nov 2015 14:05:01 -0000

From: Fu Wei <fu.wei@linaro.org>

Signed-off-by: Fu Wei <fu.wei@linaro.org>
---
 grub-core/loader/arm64/fdt.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/grub-core/loader/arm64/fdt.c b/grub-core/loader/arm64/fdt.c
index 5202c14..901bd7b 100644
--- a/grub-core/loader/arm64/fdt.c
+++ b/grub-core/loader/arm64/fdt.c
@@ -25,6 +25,8 @@
 #include <grub/file.h>
 #include <grub/efi/efi.h>
 
+GRUB_MOD_LICENSE ("GPLv3+");
+
 static void *loaded_fdt;
 static void *fdt;
 
-- 
2.5.0


