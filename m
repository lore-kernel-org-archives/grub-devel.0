Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lf2S6-0004oK-3A
	for mharc-grub-devel@gnu.org; Wed, 04 Mar 2009 20:32:46 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lf2S3-0004nN-FX
	for grub-devel@gnu.org; Wed, 04 Mar 2009 20:32:43 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lf2S2-0004mk-SA
	for grub-devel@gnu.org; Wed, 04 Mar 2009 20:32:42 -0500
Received: from [199.232.76.173] (port=33244 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lf2S1-0004mf-1D
	for grub-devel@gnu.org; Wed, 04 Mar 2009 20:32:41 -0500
Received: from mx20.gnu.org ([199.232.41.8]:35432)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <davem@davemloft.net>) id 1Lf2S0-0006sn-IM
	for grub-devel@gnu.org; Wed, 04 Mar 2009 20:32:40 -0500
Received: from [74.93.104.97] (helo=sunset.davemloft.net)
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1Lf2Rz-0007FR-SI
	for grub-devel@gnu.org; Wed, 04 Mar 2009 20:32:40 -0500
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id C5FECC8D983
	for <grub-devel@gnu.org>; Wed,  4 Mar 2009 17:32:25 -0800 (PST)
Date: Wed, 04 Mar 2009 17:32:25 -0800 (PST)
Message-Id: <20090304.173225.205647546.davem@davemloft.net>
To: grub-devel@gnu.org
From: David Miller <davem@davemloft.net>
X-Mailer: Mew version 6.1 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-kernel: by mx20.gnu.org: Linux 2.6 (newer, 3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: [PATCH 5/10]: Fix multiboot2 build on sparc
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
X-List-Received-Date: Thu, 05 Mar 2009 01:32:43 -0000


2009-03-03 David S. Miller <davem@davemloft.net>

	* loader/ieee1275/multiboot2.c (grub_mb2_arch_boot): Handle
	sparc like powerpc.
---
 loader/ieee1275/multiboot2.c |    2 +-
 1 files changed, 1 insertions(+), 1 deletions(-)

diff --git a/loader/ieee1275/multiboot2.c b/loader/ieee1275/multiboot2.c
index c253fc9..6d0e781 100644
--- a/loader/ieee1275/multiboot2.c
+++ b/loader/ieee1275/multiboot2.c
@@ -115,7 +115,7 @@ grub_mb2_arch_unload (struct multiboot_tag_header *tags)
 void
 grub_mb2_arch_boot (grub_addr_t entry_addr, void *tags)
 {
-#if defined(__powerpc__)
+#if defined(__powerpc__) || defined(__sparc__)
   kernel_entry_t entry = (kernel_entry_t) entry_addr;
   entry (MULTIBOOT2_BOOTLOADER_MAGIC, tags, grub_ieee1275_entry_fn, 0, 0);
 #elif defined(__i386__)
-- 
1.6.2



