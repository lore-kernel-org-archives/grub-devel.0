Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VhYOc-0003cw-Jt
	for mharc-grub-devel@gnu.org; Sat, 16 Nov 2013 00:26:14 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57161)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VhYOS-0003c7-KZ
	for grub-devel@gnu.org; Sat, 16 Nov 2013 00:26:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VhYOK-0003X1-8G
	for grub-devel@gnu.org; Sat, 16 Nov 2013 00:26:04 -0500
Received: from mail-lb0-x232.google.com ([2a00:1450:4010:c04::232]:37121)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VhYOJ-0003Wx-W5
	for grub-devel@gnu.org; Sat, 16 Nov 2013 00:25:56 -0500
Received: by mail-lb0-f178.google.com with SMTP id y6so3399743lbh.9
	for <grub-devel@gnu.org>; Fri, 15 Nov 2013 21:25:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=from:to:subject:date:message-id;
	bh=6zxXBVaBzNE26uSf1BG6SURcFmZ5/HVzLRAqki4mqFg=;
	b=vt6bisvNQOHwxdeMGwrOBefRl3RkQiaeofW8acqdbCtsdUngC+C8KBh/zyOKqQLP/0
	YcIpBnl7tncvfEN9YfUsbZ88d2tsiDwBa6BLQmPlaHoJFyv3DVdppuJ7oeEnihu7F641
	JQ9XS6xt7J63R/bsxk2G+2rJR6N0YthNyFHIsKO/m3U2BhE8uS0kJcbKuOecEm1Av/1s
	a6c/BHV62rBQO8QiEsCIV81Fd2MDegwOBllxNRwAcY+a2JvDs0FcFFGmv1Nc/WhLLe8q
	vbdxEH7flQjX1DmQYG+FTdAaUTwmxwCUiM4HNxhlyDik49wksslYiAg2mjn6b+P5AfJ4
	MUdA==
X-Received: by 10.152.27.67 with SMTP id r3mr1469277lag.50.1384579554884;
	Fri, 15 Nov 2013 21:25:54 -0800 (PST)
Received: from localhost.localdomain (ppp91-76-174-89.pppoe.mtu-net.ru.
	[91.76.174.89])
	by mx.google.com with ESMTPSA id vx8sm4410882lbb.8.2013.11.15.21.25.54
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 15 Nov 2013 21:25:54 -0800 (PST)
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: [PATCH] MIPS grub_machine_get_bootlocation arguments are used
Date: Sat, 16 Nov 2013 09:25:51 +0400
Message-Id: <1384579551-31536-1-git-send-email-arvidjaar@gmail.com>
X-Mailer: git-send-email 1.8.1.4
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::232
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
X-List-Received-Date: Sat, 16 Nov 2013 05:26:13 -0000

---
 grub-core/kern/mips/arc/init.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/grub-core/kern/mips/arc/init.c b/grub-core/kern/mips/arc/init.c
index f12026e..cb6c228 100644
--- a/grub-core/kern/mips/arc/init.c
+++ b/grub-core/kern/mips/arc/init.c
@@ -355,8 +355,7 @@ get_device_name_iter (grub_disk_t disk __attribute__ ((unused)),
 }
 
 void
-grub_machine_get_bootlocation (char **device __attribute__ ((unused)),
-			       char **path __attribute__ ((unused)))
+grub_machine_get_bootlocation (char **device, char **path)
 {
   char *loaddev = boot_location;
   char *pptr, *partptr;
-- 
tg: (59ba9d1..) u/get_bootlocation (depends on: master)

