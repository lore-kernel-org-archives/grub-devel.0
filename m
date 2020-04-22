Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jRLIj-0003SA-Ni
	for mharc-grub-devel@gnu.org; Wed, 22 Apr 2020 15:44:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51410)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <hun@n-dimensional.de>) id 1jRLIi-0003Q9-DX
 for grub-devel@gnu.org; Wed, 22 Apr 2020 15:44:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.90_1)
 (envelope-from <hun@n-dimensional.de>) id 1jRLIh-0005Ma-Ki
 for grub-devel@gnu.org; Wed, 22 Apr 2020 15:44:52 -0400
Received: from mailout01.mx.bawue.net ([193.7.176.62]:57654)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hun@n-dimensional.de>)
 id 1jRLIh-0005KE-6H
 for grub-devel@gnu.org; Wed, 22 Apr 2020 15:44:51 -0400
Received: from infty.fritz.box (p5B0825D9.dip0.t-ipconnect.de [91.8.37.217])
 (Authenticated sender: pdim@bawue.de)
 by smtp.bawue.net (Postfix) with ESMTPSA id 821F4204EA;
 Wed, 22 Apr 2020 21:44:46 +0200 (CEST)
From: Hans Ulrich Niedermann <hun@n-dimensional.de>
To: grub-devel@gnu.org
Cc: Hans Ulrich Niedermann <hun@n-dimensional.de>
Subject: [PATCH] gitignore: Add a few forgotten files
Date: Wed, 22 Apr 2020 21:44:39 +0200
Message-Id: <20200422194439.320988-1-hun@n-dimensional.de>
X-Mailer: git-send-email 2.25.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Virus-Scanner: SAV Dynamic Interface 2.6.0, Engine: 3.77.1, SAV: 5.74
 (8B47E652) on relay01.mx.bawue.net using milter-sssp 0.1.0
X-Virus-Scan: Found to be clean.
Received-SPF: pass client-ip=193.7.176.62; envelope-from=hun@n-dimensional.de;
 helo=mailout01.mx.bawue.net
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/04/22 15:44:49
X-ACL-Warn: Detected OS   = Linux 3.11 and newer [fuzzy]
X-Received-From: 193.7.176.62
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
X-List-Received-Date: Wed, 22 Apr 2020 19:44:52 -0000

Add a few forgotten files to .gitignore which are generated when
building grub:

    /30_uefi-firmware
    /ChangeLog
    /docs/*.info-*

Signed-off-by: Hans Ulrich Niedermann <hun@n-dimensional.de>
---
 .gitignore | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.gitignore b/.gitignore
index 819cd185d..149b3713a 100644
--- a/.gitignore
+++ b/.gitignore
@@ -3,6 +3,7 @@
 10_*
 20_linux_xen
 30_os-prober
+/30_uefi-firmware
 40_custom
 41_custom
 *.1
@@ -18,6 +19,7 @@ build-grub-gen-asciih
 build-grub-gen-widthspec
 build-grub-mkfont
 cdboot_test
+/ChangeLog
 cmp_test
 config.cache
 config.guess
@@ -31,6 +33,7 @@ configure
 core_compress_test
 DISTLIST
 docs/*.info
+/docs/*.info-*
 docs/stamp-vti
 docs/version.texi
 ehci_test
-- 
2.25.3


