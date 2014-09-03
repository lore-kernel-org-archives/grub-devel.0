Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XP5fS-0005pu-Ii
	for mharc-grub-devel@gnu.org; Wed, 03 Sep 2014 04:11:50 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59601)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <raj.khem@gmail.com>) id 1XP5fI-0005oZ-5U
	for grub-devel@gnu.org; Wed, 03 Sep 2014 04:11:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <raj.khem@gmail.com>) id 1XP5f9-0001b5-0z
	for grub-devel@gnu.org; Wed, 03 Sep 2014 04:11:40 -0400
Received: from mail-pd0-x22e.google.com ([2607:f8b0:400e:c02::22e]:35321)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <raj.khem@gmail.com>) id 1XP5f8-0001ai-Px
	for grub-devel@gnu.org; Wed, 03 Sep 2014 04:11:30 -0400
Received: by mail-pd0-f174.google.com with SMTP id ft15so10471837pdb.5
	for <grub-devel@gnu.org>; Wed, 03 Sep 2014 01:11:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=from:to:cc:subject:date:message-id;
	bh=74t0pCqfa88grR5JgUTFL4bWWr9rHwlisl/6MzjGsyo=;
	b=aNZyckhhbYLUXqxYrlzjbLw0fISAaJA0xcDgQDhxrkeTBAI2XNFjmoY4G7eiTb+oh+
	ay/kqoRM88Q9QNTLnfzjLvMobA6IK0jLRPVnXYjTL4U6nKR0YaBzCCYoI/3igdAQdUXg
	UnBKE9pTvQohnwFkgJlQuTr3xb2tiJWcQSzmV050AH0eUkkuNskRftSMzFaj/gs4+NUS
	i7EJLTqG+gojznDHQJHXu3ERKVK5n8cYJahb0vezlJFyRmlcLP+xoylQaU/xzCbpFjY5
	IgshMJVqQ8r2lvmaiW8zmdwKkcONZ62PnrE208jwlfP3nTgiCNuToCdrNIJGCUWmw2jE
	1mgw==
X-Received: by 10.66.190.169 with SMTP id gr9mr53795242pac.3.1409731884348;
	Wed, 03 Sep 2014 01:11:24 -0700 (PDT)
Received: from haswell.localdomain (c-98-207-177-218.hsd1.ca.comcast.net.
	[98.207.177.218]) by mx.google.com with ESMTPSA id
	yp10sm17316958pac.18.2014.09.03.01.11.23 for <multiple recipients>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-SHA bits=128/128);
	Wed, 03 Sep 2014 01:11:23 -0700 (PDT)
From: Khem Raj <raj.khem@gmail.com>
To: grub-devel@gnu.org
Subject: [PATCH V2] Fix build with glibc 2.20
Date: Wed,  3 Sep 2014 01:15:08 -0700
Message-Id: <1409732108-24146-1-git-send-email-raj.khem@gmail.com>
X-Mailer: git-send-email 2.1.0
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400e:c02::22e
Cc: Khem Raj <raj.khem@gmail.com>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 03 Sep 2014 08:11:49 -0000

* grub-core/kern/emu/hostfs.c: squahes below warning
  warning: #warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE"

Signed-off-by: Khem Raj <raj.khem@gmail.com>

Upstream-Status: Submitted
---
 grub-core/kern/emu/hostfs.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/grub-core/kern/emu/hostfs.c b/grub-core/kern/emu/hostfs.c
index 7e725f6..823116d 100644
--- a/grub-core/kern/emu/hostfs.c
+++ b/grub-core/kern/emu/hostfs.c
@@ -19,7 +19,11 @@
 
 #include <config-util.h>
 
+/* Legacy feature macro.*/
 #define _BSD_SOURCE
+/* New feature macro that provides everything _BSD_SOURCE and
+ *    _SVID_SOURCE provided and possibly more.  */
+#define _DEFAULT_SOURCE
 #include <grub/fs.h>
 #include <grub/file.h>
 #include <grub/disk.h>
-- 
2.1.0


