Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fpTO9-0000oi-0J
	for mharc-grub-devel@gnu.org; Tue, 14 Aug 2018 03:05:11 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46801)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <caoj.fnst@cn.fujitsu.com>) id 1fpTO2-0000lH-LY
	for grub-devel@gnu.org; Tue, 14 Aug 2018 03:05:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <caoj.fnst@cn.fujitsu.com>) id 1fpTNy-0003pp-3r
	for grub-devel@gnu.org; Tue, 14 Aug 2018 03:05:02 -0400
Received: from mail.cn.fujitsu.com ([183.91.158.132]:60376
	helo=heian.cn.fujitsu.com) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <caoj.fnst@cn.fujitsu.com>) id 1fpTNx-0003nS-JR
	for grub-devel@gnu.org; Tue, 14 Aug 2018 03:04:58 -0400
X-IronPort-AV: E=Sophos;i="5.43,368,1503331200"; d="scan'208";a="43442062"
Received: from unknown (HELO cn.fujitsu.com) ([10.167.33.5])
	by heian.cn.fujitsu.com with ESMTP; 14 Aug 2018 15:04:41 +0800
Received: from G08CNEXCHPEKD01.g08.fujitsu.local (unknown [10.167.33.80])
	by cn.fujitsu.com (Postfix) with ESMTP id 334154B6AE10;
	Tue, 14 Aug 2018 15:04:39 +0800 (CST)
Received: from TSAO.g08.fujitsu.local (10.167.226.60) by
	G08CNEXCHPEKD01.g08.fujitsu.local (10.167.33.89) with Microsoft SMTP
	Server (TLS) id 14.3.399.0; Tue, 14 Aug 2018 15:04:41 +0800
From: Cao jin <caoj.fnst@cn.fujitsu.com>
To: <grub-devel@gnu.org>
CC: <dkiper@net-space.pl>
Subject: [PATCH] relocator16.S: comments update
Date: Tue, 14 Aug 2018 15:03:25 +0800
Message-ID: <20180814070325.11975-1-caoj.fnst@cn.fujitsu.com>
X-Mailer: git-send-email 2.17.0
MIME-Version: 1.0
Content-Type: text/plain
X-Originating-IP: [10.167.226.60]
X-yoursite-MailScanner-ID: 334154B6AE10.A7E5F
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
X-List-Received-Date: Tue, 14 Aug 2018 07:05:04 -0000

Signed-off-by: Cao jin <caoj.fnst@cn.fujitsu.com>
---
 grub-core/lib/i386/relocator16.S | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/grub-core/lib/i386/relocator16.S b/grub-core/lib/i386/relocator16.S
index c8d6f86d8..a8b48d2c4 100644
--- a/grub-core/lib/i386/relocator16.S
+++ b/grub-core/lib/i386/relocator16.S
@@ -204,8 +204,8 @@ LOCAL(gate_a20_check_state):
 	ret
 
 LOCAL(gate_a20_done):
-	/* we are in real mode now
-	 * set up the real mode segment registers : DS, SS, ES
+	/* we are in real mode now. Set up the real mode segment registers and
+	 * all the other general purpose registers. cs is updated with ljmp.
 	 */
 	/* movw imm16, %ax.  */
 	.byte	0xb8
@@ -298,7 +298,7 @@ LOCAL(gdt):
 	.byte	0, 0x92, 0xCF, 0
 
 	/* -- 16 bit real mode CS --
-	 * base = 0x00000000, limit 0x0FFFF (1 B Granularity), present
+	 * base = filled by code, limit 0x0FFFF (1 B Granularity), present
 	 * type = 16 bit code execute/read only/conforming, DPL = 0
 	 */
 	.word	0xFFFF
-- 
2.17.0




