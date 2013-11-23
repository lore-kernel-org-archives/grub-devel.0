Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vk8de-0001Dw-I6
	for mharc-grub-devel@gnu.org; Sat, 23 Nov 2013 03:32:26 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47418)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Vk8dQ-0001C2-8S
	for grub-devel@gnu.org; Sat, 23 Nov 2013 03:32:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Vk8dJ-0002ky-Mn
	for grub-devel@gnu.org; Sat, 23 Nov 2013 03:32:12 -0500
Received: from mail-la0-x22a.google.com ([2a00:1450:4010:c03::22a]:48758)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Vk8dJ-0002kn-DF
	for grub-devel@gnu.org; Sat, 23 Nov 2013 03:32:05 -0500
Received: by mail-la0-f42.google.com with SMTP id ec20so1617476lab.29
	for <grub-devel@gnu.org>; Sat, 23 Nov 2013 00:32:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=from:to:subject:date:message-id;
	bh=YOr3ZHmrQV7ziGic/9P9uiPUegfZwTDOQZDjO58Ut8g=;
	b=LZmfqMZbNEsrIP5qpzvG7utiVk+/Q5+QN7uRMNxk8YoverF3tzLCQ+zpbV/rbzq3Et
	fuDCjkz9ynIR+8PmJ/Ai9z7MWbWjsODyTkMpg6hCpyKk4rzeG0/VnwIrJtqPR7wPtHGR
	fQHMnJTzF/uIPVZYZjDIuiOULMna0TIkD/C7l2ZV89ukFiFxuX6GjheVV54UZPSS4Djz
	pui8SkVeyWyVwQ6SsOPJoTN4Xx59O7JCyGOIUR8t9mLtQF4TOnO6YXeo78rDIsr8k5mp
	hM8cYu7XfeIFEyCVOFvil54SkZIYJAVeE/CzzFDkpmkC+3OoqJ7QxrvzUINt8rlaGvIF
	1yLg==
X-Received: by 10.112.168.170 with SMTP id zx10mr12537402lbb.0.1385195522286; 
	Sat, 23 Nov 2013 00:32:02 -0800 (PST)
Received: from localhost.localdomain (ppp91-76-170-113.pppoe.mtu-net.ru.
	[91.76.170.113]) by mx.google.com with ESMTPSA id
	dm10sm29757793lbc.14.2013.11.23.00.32.01 for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 23 Nov 2013 00:32:01 -0800 (PST)
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: [PATCH] add util/garbage-gen.c to EXTRA_DIST
Date: Sat, 23 Nov 2013 12:31:58 +0400
Message-Id: <1385195518-13964-1-git-send-email-arvidjaar@gmail.com>
X-Mailer: git-send-email 1.8.1.4
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::22a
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
X-List-Received-Date: Sat, 23 Nov 2013 08:32:25 -0000

---
 Makefile.am | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Makefile.am b/Makefile.am
index 0293d25..1a69e2e 100644
--- a/Makefile.am
+++ b/Makefile.am
@@ -73,6 +73,7 @@ CLEANFILES += build-grub-mkfont
 garbage-gen: util/garbage-gen.c
 	$(BUILD_CC) -o $@ $(BUILD_CFLAGS) $(BUILD_CPPFLAGS)  $^
 CLEANFILES += garbage-gen
+EXTRA_DIST += util/garbage-gen.c
 
 build-grub-gen-asciih: util/grub-gen-asciih.c
 	$(BUILD_CC) -o $@ -I$(top_srcdir)/include $(BUILD_CFLAGS) $(BUILD_CPPFLAGS) -DGRUB_MKFONT=1 -DGRUB_BUILD=1 -DGRUB_UTIL=1 $^ $(build_freetype_cflags) $(build_freetype_libs) -Wall -Werror
-- 
tg: (14a94bb..) u/garbage-gen (depends on: master)

