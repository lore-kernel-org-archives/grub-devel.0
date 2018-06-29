Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fYsIz-0004r6-6M
	for mharc-grub-devel@gnu.org; Fri, 29 Jun 2018 08:15:13 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49904)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <GNUtoo@no-log.org>) id 1fYsIw-0004oN-VT
	for grub-devel@gnu.org; Fri, 29 Jun 2018 08:15:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <GNUtoo@no-log.org>) id 1fYsIv-0001o7-VS
	for grub-devel@gnu.org; Fri, 29 Jun 2018 08:15:10 -0400
Received: from cyberdimension.org ([2001:910:1314:ffff::1]:48116
	helo=gnutoo.cyberdimension.org)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <GNUtoo@no-log.org>) id 1fYsIv-0001gJ-7u
	for grub-devel@gnu.org; Fri, 29 Jun 2018 08:15:09 -0400
Received: from second-laptop.localdomain (localhost.localdomain [IPv6:::1])
	by gnutoo.cyberdimension.org (OpenSMTPD) with ESMTP id c13f26df;
	Fri, 29 Jun 2018 12:13:53 +0000 (UTC)
From: Denis 'GNUtoo' Carikli <GNUtoo@no-log.org>
To: grub-devel@gnu.org
Cc: Denis 'GNUtoo' Carikli <GNUtoo@no-log.org>
Subject: [PATCH] multiboot_elfxx.c: fix compilation by fixing undeclared
	variable
Date: Fri, 29 Jun 2018 14:15:11 +0200
Message-Id: <20180629121511.29415-1-GNUtoo@no-log.org>
X-Mailer: git-send-email 2.18.0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2001:910:1314:ffff::1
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
X-List-Received-Date: Fri, 29 Jun 2018 12:15:12 -0000

Without that fix we have:
  In file included from ../../include/grub/command.h:25:0,
                   from ../../grub-core/loader/multiboot.c:30:
  ../../grub-core/loader/multiboot_elfxx.c: In function 'grub_multiboot_load_elf64':
  ../../grub-core/loader/multiboot_elfxx.c:130:28: error: 'relocatable' undeclared (first use in this function)
     "load_base_addr=0x%x\n", relocatable,

Signed-off-by: Denis 'GNUtoo' Carikli <GNUtoo@no-log.org>
---
 grub-core/loader/multiboot_elfxx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/loader/multiboot_elfxx.c b/grub-core/loader/multiboot_elfxx.c
index ae36d9d49..70cd1db51 100644
--- a/grub-core/loader/multiboot_elfxx.c
+++ b/grub-core/loader/multiboot_elfxx.c
@@ -127,7 +127,7 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_t *mld)
     mld->load_base_addr = mld->link_base_addr;
 
   grub_dprintf ("multiboot_loader", "relocatable=%d, link_base_addr=0x%x, "
-		"load_base_addr=0x%x\n", relocatable,
+		"load_base_addr=0x%x\n", mld->relocatable,
 		mld->link_base_addr, mld->load_base_addr);
 
   /* Load every loadable segment in memory.  */
-- 
2.18.0


