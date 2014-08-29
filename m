Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XNEi4-0003mL-Vk
	for mharc-grub-devel@gnu.org; Fri, 29 Aug 2014 01:26:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46190)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <raj.khem@gmail.com>) id 1XNByH-0003RO-4X
	for grub-devel@gnu.org; Thu, 28 Aug 2014 22:31:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <raj.khem@gmail.com>) id 1XNBy8-0005WE-3Q
	for grub-devel@gnu.org; Thu, 28 Aug 2014 22:31:25 -0400
Received: from mail-pa0-x22a.google.com ([2607:f8b0:400e:c03::22a]:48124)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <raj.khem@gmail.com>) id 1XNBy7-0005W5-Rg
	for grub-devel@gnu.org; Thu, 28 Aug 2014 22:31:16 -0400
Received: by mail-pa0-f42.google.com with SMTP id lf10so5003727pab.15
	for <grub-devel@gnu.org>; Thu, 28 Aug 2014 19:31:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=from:to:cc:subject:date:message-id;
	bh=jzVoJ9C+iONYHJjdvzka2chxWQuwjox9AnlHJp8BXCs=;
	b=kCQi5zSG8h1V8/rc76o+0anrPJgpiQgOOOEaMzaAnL/6OV+Lw+FEZ13PJNW0QR77L8
	E7rA0CJjkVUCS7rcxi9xvjU5nMBc1TZj4dTj9Y6mQEq3pNt/pF5kjmufyIp/7SYIa49T
	FPv/as6cuKn+dT++yGZWKMM1r/F529EewfO122Z57XjdGzodVcrbgHLFIDewW29Px2W5
	gT0Kco7UgiTvwO7JAkYQGDBlseOiY1w97iObxhrm+2yGwnoG7W6xG+wYmHQI6Fy7xSY3
	NnUXIY01YcE9y8z10oxrH8v2loMBBfGkvQyVVso3RQhJBDKO3YPIUg0QgkBFqdTWZDvE
	vNxw==
X-Received: by 10.66.120.176 with SMTP id ld16mr11696018pab.84.1409279474259; 
	Thu, 28 Aug 2014 19:31:14 -0700 (PDT)
Received: from localhost.localdomain (c-98-207-177-218.hsd1.ca.comcast.net.
	[98.207.177.218])
	by mx.google.com with ESMTPSA id ic5sm5035284pbb.3.2014.08.28.19.31.13
	for <multiple recipients>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-SHA bits=128/128);
	Thu, 28 Aug 2014 19:31:13 -0700 (PDT)
From: Khem Raj <raj.khem@gmail.com>
To: grub-devel@gnu.org
Subject: [PATCH] Fix build with glibc 2.20
Date: Thu, 28 Aug 2014 19:34:48 -0700
Message-Id: <1409279688-22834-1-git-send-email-raj.khem@gmail.com>
X-Mailer: git-send-email 2.1.0
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400e:c03::22a
X-Mailman-Approved-At: Fri, 29 Aug 2014 01:26:51 -0400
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
X-List-Received-Date: Fri, 29 Aug 2014 02:31:34 -0000

* grub-core/kern/emu/hostfs.c: squahes below warning
  warning: #warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE"

Signed-off-by: Khem Raj <raj.khem@gmail.com>
---
 grub-core/kern/emu/hostfs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/kern/emu/hostfs.c b/grub-core/kern/emu/hostfs.c
index 7e725f6..8dd8e65 100644
--- a/grub-core/kern/emu/hostfs.c
+++ b/grub-core/kern/emu/hostfs.c
@@ -19,7 +19,7 @@
 
 #include <config-util.h>
 
-#define _BSD_SOURCE
+#define _DEFAULT_SOURCE
 #include <grub/fs.h>
 #include <grub/file.h>
 #include <grub/disk.h>
-- 
2.1.0


