Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UQFpb-0001WG-VV
	for mharc-grub-devel@gnu.org; Thu, 11 Apr 2013 07:38:19 -0400
Received: from eggs.gnu.org ([208.118.235.92]:38987)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <vladimir.testov@rosalab.ru>) id 1UQFpY-0001WA-Jz
	for grub-devel@gnu.org; Thu, 11 Apr 2013 07:38:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <vladimir.testov@rosalab.ru>) id 1UQFpU-0001Le-8n
	for grub-devel@gnu.org; Thu, 11 Apr 2013 07:38:16 -0400
Received: from collab.rosalab.ru ([217.199.216.181]:44051)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <vladimir.testov@rosalab.ru>) id 1UQFpU-0001LW-1V
	for grub-devel@gnu.org; Thu, 11 Apr 2013 07:38:12 -0400
Received: from localhost (localhost.localdomain [127.0.0.1])
	by collab.rosalab.ru (Postfix) with ESMTP id 23EDA29C33E
	for <grub-devel@gnu.org>; Thu, 11 Apr 2013 15:38:11 +0400 (MSK)
X-Virus-Scanned: amavisd-new at rosalab.ru
Received: from collab.rosalab.ru ([127.0.0.1])
	by localhost (collab.rosalab.ru [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id f2IU+fncInbt for <grub-devel@gnu.org>;
	Thu, 11 Apr 2013 15:38:10 +0400 (MSK)
Received: from icedphoenix.localnet (unknown [10.168.1.56])
	by collab.rosalab.ru (Postfix) with ESMTPSA id 89DA029C33C
	for <grub-devel@gnu.org>; Thu, 11 Apr 2013 15:38:10 +0400 (MSK)
From: Vladimir Testov <vladimir.testov@rosalab.ru>
To: grub-devel@gnu.org
Subject: [PATCH] [9/11] [gfxmenu/list] minmax functions (taken from GRUB2
	source code)
Date: Thu, 11 Apr 2013 15:38:10 +0400
Message-ID: <1915075.qEp6UshPKv@icedphoenix>
User-Agent: KMail/4.9.5 (Linux/3.5.0-26-generic; KDE/4.9.5; x86_64; ; )
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="nextPart1909732.BynjKupryi"
Content-Transfer-Encoding: 7Bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 217.199.216.181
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
X-List-Received-Date: Thu, 11 Apr 2013 11:38:18 -0000

This is a multi-part message in MIME format.

--nextPart1909732.BynjKupryi
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="us-ascii"

functions currently included in grub2 source code.
(grub_min, grub_max)

patch only for compatibility so someone could make grub2 binaries from 
grub-2.00.tar.gz

-- 
With best regards,
_______________________________
Vladimir Testov, ROSA Laboratory.
www.rosalab.ru
--nextPart1909732.BynjKupryi
Content-Disposition: attachment; filename="grub-2.00-minmax.patch"
Content-Transfer-Encoding: 7Bit
Content-Type: text/x-patch; charset="UTF-8"; name="grub-2.00-minmax.patch"

diff -Naur grub-2.00/include/grub/misc.h grub-minmax/include/grub/misc.h
--- grub-2.00/include/grub/misc.h	2012-06-22 19:26:38.000000000 +0400
+++ grub-minmax/include/grub/misc.h	2013-04-10 14:18:35.899855927 +0400
@@ -52,6 +52,9 @@
 
 #define grub_dprintf(condition, fmt, args...) grub_real_dprintf(GRUB_FILE, __LINE__, condition, fmt, ## args)
 
+#define grub_max(a, b) (((a) > (b)) ? (a) : (b))
+#define grub_min(a, b) (((a) < (b)) ? (a) : (b))
+
 void *EXPORT_FUNC(grub_memmove) (void *dest, const void *src, grub_size_t n);
 char *EXPORT_FUNC(grub_strcpy) (char *dest, const char *src);
 char *EXPORT_FUNC(grub_strncpy) (char *dest, const char *src, int c);

--nextPart1909732.BynjKupryi--


