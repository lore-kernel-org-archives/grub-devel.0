Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1faIvf-000313-Ug
	for mharc-grub-devel@gnu.org; Tue, 03 Jul 2018 06:53:03 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52856)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <caoj.fnst@cn.fujitsu.com>) id 1faIvd-00030w-6k
	for grub-devel@gnu.org; Tue, 03 Jul 2018 06:53:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <caoj.fnst@cn.fujitsu.com>) id 1faIvZ-0004eh-CB
	for grub-devel@gnu.org; Tue, 03 Jul 2018 06:53:01 -0400
Received: from mail.cn.fujitsu.com ([183.91.158.132]:13962
	helo=heian.cn.fujitsu.com) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <caoj.fnst@cn.fujitsu.com>) id 1faIvZ-0004bj-0n
	for grub-devel@gnu.org; Tue, 03 Jul 2018 06:52:57 -0400
X-IronPort-AV: E=Sophos;i="5.43,368,1503331200"; d="scan'208";a="41789472"
Received: from localhost (HELO cn.fujitsu.com) ([10.167.33.5])
	by heian.cn.fujitsu.com with ESMTP; 03 Jul 2018 18:52:48 +0800
Received: from G08CNEXCHPEKD01.g08.fujitsu.local (unknown [10.167.33.80])
	by cn.fujitsu.com (Postfix) with ESMTP id 7516B4B4438A;
	Tue,  3 Jul 2018 18:52:43 +0800 (CST)
Received: from TSAO.g08.fujitsu.local (10.167.226.60) by
	G08CNEXCHPEKD01.g08.fujitsu.local (10.167.33.89) with Microsoft SMTP
	Server (TLS) id 14.3.399.0; Tue, 3 Jul 2018 18:52:49 +0800
From: Cao jin <caoj.fnst@cn.fujitsu.com>
To: <grub-devel@gnu.org>
CC: <dkiper@net-space.pl>
Subject: [PATCH] grub-setup: debug message cleanup
Date: Tue, 3 Jul 2018 18:51:13 +0800
Message-ID: <20180703105113.14637-1-caoj.fnst@cn.fujitsu.com>
X-Mailer: git-send-email 2.14.3
MIME-Version: 1.0
Content-Type: text/plain
X-Originating-IP: [10.167.226.60]
X-yoursite-MailScanner-ID: 7516B4B4438A.A8175
X-yoursite-MailScanner: Found to be clean
X-yoursite-MailScanner-From: caoj.fnst@cn.fujitsu.com
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 183.91.158.132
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
X-List-Received-Date: Tue, 03 Jul 2018 10:53:02 -0000

variable "root" is initialized after root device probing, and is null in
current place, so, drop it.

Signed-off-by: Cao jin <caoj.fnst@cn.fujitsu.com>
---
 util/setup.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

BTW, I am still not very sure about "root device" in grub, is it the
partition where boot directory resides?

diff --git a/util/setup.c b/util/setup.c
index 8aa5a39a7..7d3bf2c27 100644
--- a/util/setup.c
+++ b/util/setup.c
@@ -298,9 +298,8 @@ SETUP (const char *dir,
   bl.first_block = (struct grub_boot_blocklist *) (core_img
 						   + GRUB_DISK_SECTOR_SIZE
 						   - sizeof (*bl.block));
-  grub_util_info ("root is `%s', dest is `%s'", root, dest);
 
-  grub_util_info ("Opening dest");
+  grub_util_info ("Opening dest `%s'", dest);
   dest_dev = grub_device_open (dest);
   if (! dest_dev)
     grub_util_error ("%s", grub_errmsg);
-- 
2.14.3




