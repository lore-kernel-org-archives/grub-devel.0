Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k5n3i-0005xK-Iu
	for mharc-grub-devel@gnu.org; Wed, 12 Aug 2020 05:28:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39620)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <caoj.fnst@cn.fujitsu.com>)
 id 1k5n3g-0005x6-P8
 for grub-devel@gnu.org; Wed, 12 Aug 2020 05:28:32 -0400
Received: from mail.cn.fujitsu.com ([183.91.158.132]:14169
 helo=heian.cn.fujitsu.com) by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <caoj.fnst@cn.fujitsu.com>) id 1k5n3e-00054h-Th
 for grub-devel@gnu.org; Wed, 12 Aug 2020 05:28:32 -0400
X-IronPort-AV: E=Sophos;i="5.76,303,1592841600"; d="scan'208";a="98027826"
Received: from unknown (HELO cn.fujitsu.com) ([10.167.33.5])
 by heian.cn.fujitsu.com with ESMTP; 12 Aug 2020 17:28:19 +0800
Received: from G08CNEXMBPEKD04.g08.fujitsu.local (unknown [10.167.33.201])
 by cn.fujitsu.com (Postfix) with ESMTP id 5ABDD4CE34F3;
 Wed, 12 Aug 2020 17:28:14 +0800 (CST)
Received: from G08CNEXCHPEKD05.g08.fujitsu.local (10.167.33.203) by
 G08CNEXMBPEKD04.g08.fujitsu.local (10.167.33.201) with Microsoft SMTP Server
 (TLS) id 15.0.1497.2; Wed, 12 Aug 2020 17:28:15 +0800
Received: from TEST.g08.fujitsu.local (10.167.226.147) by
 G08CNEXCHPEKD05.g08.fujitsu.local (10.167.33.209) with Microsoft SMTP Server
 id 15.0.1497.2 via Frontend Transport; Wed, 12 Aug 2020 17:28:15 +0800
From: Cao jin <caoj.fnst@cn.fujitsu.com>
To: <grub-devel@gnu.org>
CC: <daniel.kiper@oracle.com>
Subject: [PATCH] i386/relocator_common.S: drop empty #ifdef
Date: Wed, 12 Aug 2020 17:28:14 +0800
Message-ID: <20200812092814.18450-1-caoj.fnst@cn.fujitsu.com>
X-Mailer: git-send-email 2.21.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-yoursite-MailScanner-ID: 5ABDD4CE34F3.A9553
X-yoursite-MailScanner: Found to be clean
X-yoursite-MailScanner-From: caoj.fnst@cn.fujitsu.com
Received-SPF: none client-ip=183.91.158.132;
 envelope-from=caoj.fnst@cn.fujitsu.com; helo=heian.cn.fujitsu.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/08/12 05:28:19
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
X-List-Received-Date: Wed, 12 Aug 2020 09:28:33 -0000

Signed-off-by: Cao jin <caoj.fnst@cn.fujitsu.com>
---
 grub-core/lib/i386/relocator_common.S | 2 --
 1 file changed, 2 deletions(-)

diff --git a/grub-core/lib/i386/relocator_common.S b/grub-core/lib/i386/relocator_common.S
index 03f427a03..1b5210dd3 100644
--- a/grub-core/lib/i386/relocator_common.S
+++ b/grub-core/lib/i386/relocator_common.S
@@ -29,8 +29,6 @@
 #endif
 
 	.macro DISABLE_PAGING
-#ifdef GRUB_MACHINE_IEEE1275
-#endif
 
 	movl	%cr0, %eax
 	andl	$(~GRUB_MEMORY_CPU_CR0_PAGING_ON), %eax
-- 
2.21.1




