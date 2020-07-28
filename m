Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k0IO3-00072g-S7
	for mharc-grub-devel@gnu.org; Tue, 28 Jul 2020 01:42:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43572)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <caoj.fnst@cn.fujitsu.com>)
 id 1k0IO2-00072W-UB
 for grub-devel@gnu.org; Tue, 28 Jul 2020 01:42:50 -0400
Received: from mail.cn.fujitsu.com ([183.91.158.132]:51196
 helo=heian.cn.fujitsu.com) by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <caoj.fnst@cn.fujitsu.com>) id 1k0IO0-0005Fj-0W
 for grub-devel@gnu.org; Tue, 28 Jul 2020 01:42:50 -0400
X-IronPort-AV: E=Sophos;i="5.75,405,1589212800"; d="scan'208";a="96975691"
Received: from unknown (HELO cn.fujitsu.com) ([10.167.33.5])
 by heian.cn.fujitsu.com with ESMTP; 28 Jul 2020 13:42:10 +0800
Received: from G08CNEXMBPEKD05.g08.fujitsu.local (unknown [10.167.33.204])
 by cn.fujitsu.com (Postfix) with ESMTP id 0EF334CE5059;
 Tue, 28 Jul 2020 13:42:05 +0800 (CST)
Received: from G08CNEXCHPEKD05.g08.fujitsu.local (10.167.33.203) by
 G08CNEXMBPEKD05.g08.fujitsu.local (10.167.33.204) with Microsoft SMTP Server
 (TLS) id 15.0.1497.2; Tue, 28 Jul 2020 13:42:04 +0800
Received: from TEST.g08.fujitsu.local (10.167.226.147) by
 G08CNEXCHPEKD05.g08.fujitsu.local (10.167.33.209) with Microsoft SMTP Server
 id 15.0.1497.2 via Frontend Transport; Tue, 28 Jul 2020 13:42:04 +0800
From: Cao jin <caoj.fnst@cn.fujitsu.com>
To: <grub-devel@gnu.org>
CC: <daniel.kiper@oracle.com>, <phcoder@gmail.com>
Subject: [PATCH] realmode.S: update comments
Date: Tue, 28 Jul 2020 13:42:04 +0800
Message-ID: <20200728054204.22688-1-caoj.fnst@cn.fujitsu.com>
X-Mailer: git-send-email 2.21.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-yoursite-MailScanner-ID: 0EF334CE5059.ACC67
X-yoursite-MailScanner: Found to be clean
X-yoursite-MailScanner-From: caoj.fnst@cn.fujitsu.com
Received-SPF: none client-ip=183.91.158.132;
 envelope-from=caoj.fnst@cn.fujitsu.com; helo=heian.cn.fujitsu.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/07/28 01:42:36
X-ACL-Warn: Detected OS   = ???
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 SPF_HELO_NONE=0.001, SPF_NONE=0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 28 Jul 2020 05:42:51 -0000

Commit b81d609e4c forget to update it.

Signed-off-by: Cao jin <caoj.fnst@cn.fujitsu.com>
---
 grub-core/kern/i386/realmode.S | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/kern/i386/realmode.S b/grub-core/kern/i386/realmode.S
index 998fdc756..265cdcb9d 100644
--- a/grub-core/kern/i386/realmode.S
+++ b/grub-core/kern/i386/realmode.S
@@ -77,7 +77,7 @@ protstack:
  *  description.
  */
 
-	.p2align	5	/* force 4-byte alignment */
+	.p2align	5	/* force 32-byte alignment */
 gdt:
 	.word	0, 0
 	.byte	0, 0, 0, 0
-- 
2.21.1




