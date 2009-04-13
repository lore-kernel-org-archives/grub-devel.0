Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LtG3S-0006sx-Qk
	for mharc-grub-devel@gnu.org; Mon, 13 Apr 2009 02:54:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LtG3R-0006qt-RV
	for grub-devel@gnu.org; Mon, 13 Apr 2009 02:54:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LtG3R-0006pD-16
	for grub-devel@gnu.org; Mon, 13 Apr 2009 02:54:05 -0400
Received: from [199.232.76.173] (port=53410 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LtG3Q-0006p0-MC
	for grub-devel@gnu.org; Mon, 13 Apr 2009 02:54:04 -0400
Received: from mx20.gnu.org ([199.232.41.8]:15375)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <davem@davemloft.net>) id 1LtG3Q-0001kQ-5F
	for grub-devel@gnu.org; Mon, 13 Apr 2009 02:54:04 -0400
Received: from [74.93.104.97] (helo=sunset.davemloft.net)
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1LtG3P-0007A9-HV
	for grub-devel@gnu.org; Mon, 13 Apr 2009 02:54:03 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 549D235C4AC
	for <grub-devel@gnu.org>; Sun, 12 Apr 2009 23:53:54 -0700 (PDT)
Date: Sun, 12 Apr 2009 23:53:54 -0700 (PDT)
Message-Id: <20090412.235354.211857775.davem@davemloft.net>
To: grub-devel@gnu.org
From: David Miller <davem@davemloft.net>
X-Mailer: Mew version 6.2.51 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-kernel: by mx20.gnu.org: Linux 2.6 (newer, 3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: [PATCH]: grub: Add Sun partition support to grub-probe and
 grub-fstest.
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 13 Apr 2009 06:54:06 -0000


Should be self-explanatory, these tools will be used on sparc64 just
like they are on i386-pc

2009-04-12  David S. Miller  <davem@davemloft.net>

	* conf/common.rmk (grub_probe_SOURCES): Add Sun partition module.
	(grub_fstest_SOURCES): Likewise.
---
 conf/common.rmk |    5 +++--
 1 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/conf/common.rmk b/conf/common.rmk
index b0a78b0..185779c 100644
--- a/conf/common.rmk
+++ b/conf/common.rmk
@@ -19,7 +19,7 @@ grub_probe_SOURCES = util/grub-probe.c	\
 	fs/ntfs.c fs/ntfscomp.c fs/reiserfs.c fs/sfs.c		\
 	fs/ufs.c fs/xfs.c fs/afs.c fs/tar.c			\
 	\
-	partmap/pc.c partmap/apple.c partmap/gpt.c 		\
+	partmap/pc.c partmap/apple.c partmap/sun.c partmap/gpt.c\
 	kern/fs.c kern/env.c fs/fshelp.c			\
 	disk/raid.c disk/mdraid_linux.c disk/lvm.c grub_probe_init.c
 
@@ -40,7 +40,8 @@ grub_fstest_SOURCES = util/grub-fstest.c util/hostfs.c util/misc.c 	\
 	fs/ntfs.c fs/ntfscomp.c fs/reiserfs.c fs/sfs.c			\
 	fs/ufs.c fs/xfs.c fs/afs.c fs/tar.c				\
 	\
-	kern/partition.c partmap/pc.c partmap/apple.c partmap/gpt.c 	\
+	kern/partition.c partmap/pc.c partmap/apple.c partmap/sun.c	\
+	partmap/gpt.c							\
 	kern/fs.c kern/env.c fs/fshelp.c disk/raid.c			\
 	disk/raid5_recover.c disk/raid6_recover.c 			\
 	disk/mdraid_linux.c disk/dmraid_nvidia.c disk/lvm.c 		\
-- 
1.6.2.3



