Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k8Pqc-0003Cc-SZ
	for mharc-grub-devel@gnu.org; Wed, 19 Aug 2020 11:17:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33108)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GNUtoo@cyberdimension.org>)
 id 1k8Pqa-0003BF-Ov
 for grub-devel@gnu.org; Wed, 19 Aug 2020 11:17:52 -0400
Received: from cyberdimension.org ([80.67.179.20]:46080
 helo=gnutoo.cyberdimension.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <GNUtoo@cyberdimension.org>)
 id 1k8PqY-000859-QR
 for grub-devel@gnu.org; Wed, 19 Aug 2020 11:17:52 -0400
Received: from gnutoo.cyberdimension.org (localhost [127.0.0.1])
 by cyberdimension.org (OpenSMTPD) with ESMTP id 5a204569;
 Wed, 19 Aug 2020 15:16:23 +0000 (UTC)
Received: from primarylaptop.localdomain (localhost.localdomain [::1])
 by gnutoo.cyberdimension.org (OpenSMTPD) with ESMTP id d0bbc4f6;
 Wed, 19 Aug 2020 15:16:23 +0000 (UTC)
From: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>
To: Patrick Steinhardt <ps@pks.im>, Daniel Kiper <daniel.kiper@oracle.com>,
 Glenn Washburn <development@efficientek.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH] v6 for detached headers and key files
Date: Wed, 19 Aug 2020 17:09:08 +0200
Message-Id: <20200819150914.13673-1-GNUtoo@cyberdimension.org>
X-Mailer: git-send-email 2.28.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=80.67.179.20;
 envelope-from=GNUtoo@cyberdimension.org; helo=gnutoo.cyberdimension.org
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/08/19 11:17:46
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic]
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 19 Aug 2020 15:17:53 -0000

Hi,

Here's a new version of this patchset.

The only change with the v5 is that I fixed the issue that Glenn
Washburn found (in the 4/6 patch, one of the grub_file_seek return
code wasn't properly checked). Thanks for finding the issue.

I also took some time to send it again because I tried to test with
the chainload with Coreboot in order to minimize the risk of 
non-booting computer, and as it took too much time (missing modules,
etc), I ended up dedicating a computer with SeaBIOS for the test.

Denis.


