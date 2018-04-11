Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f66MR-0007da-NR
	for mharc-grub-devel@gnu.org; Tue, 10 Apr 2018 23:23:51 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36831)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <caoj.fnst@cn.fujitsu.com>) id 1f66MP-0007d9-9y
	for grub-devel@gnu.org; Tue, 10 Apr 2018 23:23:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <caoj.fnst@cn.fujitsu.com>) id 1f66MM-0002KR-6A
	for grub-devel@gnu.org; Tue, 10 Apr 2018 23:23:49 -0400
Received: from mail.cn.fujitsu.com ([183.91.158.132]:17746
	helo=heian.cn.fujitsu.com) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <caoj.fnst@cn.fujitsu.com>) id 1f66ML-0002Js-QF
	for grub-devel@gnu.org; Tue, 10 Apr 2018 23:23:46 -0400
X-IronPort-AV: E=Sophos;i="5.43,368,1503331200"; d="scan'208";a="38765171"
Received: from bogon (HELO cn.fujitsu.com) ([10.167.33.5])
	by heian.cn.fujitsu.com with ESMTP; 11 Apr 2018 11:23:45 +0800
Received: from G08CNEXCHPEKD02.g08.fujitsu.local (unknown [10.167.33.83])
	by cn.fujitsu.com (Postfix) with ESMTP id BABD44D0EFC7;
	Wed, 11 Apr 2018 11:23:43 +0800 (CST)
Received: from TSAO.g08.fujitsu.local (10.167.226.60) by
	G08CNEXCHPEKD02.g08.fujitsu.local (10.167.33.89) with Microsoft SMTP
	Server (TLS) id 14.3.361.1; Wed, 11 Apr 2018 11:23:42 +0800
From: Cao jin <caoj.fnst@cn.fujitsu.com>
To: <grub-devel@gnu.org>
CC: <dkiper@net-space.pl>
Subject: [PATCH] diskboot: trivial correction on stale comments
Date: Wed, 11 Apr 2018 11:23:10 +0800
Message-ID: <20180411032310.3667-1-caoj.fnst@cn.fujitsu.com>
X-Mailer: git-send-email 2.14.3
MIME-Version: 1.0
Content-Type: text/plain
X-Originating-IP: [10.167.226.60]
X-yoursite-MailScanner-ID: BABD44D0EFC7.ABFBE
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
X-List-Received-Date: Wed, 11 Apr 2018 03:23:50 -0000

diskboot.img now is loaded at 0x8000 and is jumped to with 0:0x8000.

Signed-off-by: Cao jin <caoj.fnst@cn.fujitsu.com>
---
 grub-core/boot/i386/pc/diskboot.S | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/grub-core/boot/i386/pc/diskboot.S b/grub-core/boot/i386/pc/diskboot.S
index 1ee4cf5b2..c1addc0df 100644
--- a/grub-core/boot/i386/pc/diskboot.S
+++ b/grub-core/boot/i386/pc/diskboot.S
@@ -37,8 +37,8 @@
 start:
 _start:
 	/*
-	 * _start is loaded at 0x2000 and is jumped to with
-	 * CS:IP 0:0x2000 in kernel.
+	 * _start is loaded at 0x8000 and is jumped to with
+	 * CS:IP 0:0x8000 in kernel.
 	 */
 
 	/*
-- 
2.14.3




