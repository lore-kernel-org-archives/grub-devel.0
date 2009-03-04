Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LehEG-0007o8-PZ
	for mharc-grub-devel@gnu.org; Tue, 03 Mar 2009 21:53:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LehEC-0007m5-II
	for grub-devel@gnu.org; Tue, 03 Mar 2009 21:53:00 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LehE9-0007ko-Vs
	for grub-devel@gnu.org; Tue, 03 Mar 2009 21:52:58 -0500
Received: from [199.232.76.173] (port=33220 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LehE9-0007kX-GD
	for grub-devel@gnu.org; Tue, 03 Mar 2009 21:52:57 -0500
Received: from [74.93.104.97] (port=55353 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1LehE8-00044x-Qo
	for grub-devel@gnu.org; Tue, 03 Mar 2009 21:52:57 -0500
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 5DBAF35C054
	for <grub-devel@gnu.org>; Tue,  3 Mar 2009 18:15:31 -0800 (PST)
Date: Tue, 03 Mar 2009 18:15:31 -0800 (PST)
Message-Id: <20090303.181531.149682578.davem@davemloft.net>
To: grub-devel@gnu.org
From: David Miller <davem@davemloft.net>
X-Mailer: Mew version 6.1 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: [PATCH 6/7]: Fix sparc build of grub_mb2_arch_boot()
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
X-List-Received-Date: Wed, 04 Mar 2009 02:53:01 -0000


This isn't %100 correct, but it gets the tree building.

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
1.6.1.2.253.ga34a



