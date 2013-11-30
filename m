Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vmp8Z-0001di-DA
	for mharc-grub-devel@gnu.org; Sat, 30 Nov 2013 13:19:27 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44828)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Vmp8O-0001XS-Aw
	for grub-devel@gnu.org; Sat, 30 Nov 2013 13:19:24 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Vmp8F-0006vs-UH
	for grub-devel@gnu.org; Sat, 30 Nov 2013 13:19:16 -0500
Received: from mail-lb0-x236.google.com ([2a00:1450:4010:c04::236]:53851)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Vmp8F-0006vj-MH
	for grub-devel@gnu.org; Sat, 30 Nov 2013 13:19:07 -0500
Received: by mail-lb0-f182.google.com with SMTP id u14so7779779lbd.13
	for <grub-devel@gnu.org>; Sat, 30 Nov 2013 10:19:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=from:to:subject:date:message-id;
	bh=F9epyjr0zpoQ5dHc4c6I2fCpwrp1BF5DDJG9Yz/sc1I=;
	b=TJ++4bYRntn0V/u674dhQcrqyIN4EhebacBPju/jvKd+JGPT/2t0IJtN6l1+g/jCN6
	WRGgdoeWIpytePfiwRkwmvK+QAy1tshFHqEydAILDnGm+oaIrNLe42Vko/M9j+IzIW78
	S/E5z6huLAoZrR9GH36tcvCIdPZxi4QskXDW8iyOUS7sKA6nuWOEbhli9x40HZKYgOwQ
	qmF9pA+WlrZcnxxleC3QcAIap/2VQX3ec6DPxWHmqCjA5Wc6Hf0bxB9/oq7erIzMI8/A
	nH8TVhZopmj09L2QqsK7bUP9Dtc8S4k1Me4afxaQAY9vMSkIypoV03WxnMI3eMa4C7B2
	0Q/g==
X-Received: by 10.112.154.129 with SMTP id vo1mr290372lbb.31.1385835546407;
	Sat, 30 Nov 2013 10:19:06 -0800 (PST)
Received: from localhost.localdomain (ppp91-76-134-134.pppoe.mtu-net.ru.
	[91.76.134.134])
	by mx.google.com with ESMTPSA id m5sm71381822laj.4.2013.11.30.10.19.05
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 30 Nov 2013 10:19:05 -0800 (PST)
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: [PATCH] fix libgrub.pp build post arm64 merge
Date: Sat, 30 Nov 2013 22:19:02 +0400
Message-Id: <1385835542-27494-1-git-send-email-arvidjaar@gmail.com>
X-Mailer: git-send-email 1.8.1.4
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::236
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
X-List-Received-Date: Sat, 30 Nov 2013 18:19:24 -0000

grub-core/kern/arm64/dl_helper.c:26:28: fatal error: grub/cpu/reloc.h: No such file or directory

---
 grub-core/kern/arm64/dl_helper.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/kern/arm64/dl_helper.c b/grub-core/kern/arm64/dl_helper.c
index b2f7ee5..6f99087 100644
--- a/grub-core/kern/arm64/dl_helper.c
+++ b/grub-core/kern/arm64/dl_helper.c
@@ -23,7 +23,7 @@
 #include <grub/err.h>
 #include <grub/mm.h>
 #include <grub/i18n.h>
-#include <grub/cpu/reloc.h>
+#include <grub/arm64/reloc.h>
 
 static grub_ssize_t
 sign_compress_offset (grub_ssize_t offset, int bitpos)
-- 
tg: (8a952d2..) u/post-arm64-distfiles (depends on: master)

