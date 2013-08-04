Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1V5xHb-0001W4-Un
	for mharc-grub-devel@gnu.org; Sun, 04 Aug 2013 08:19:35 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50652)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1V5xHQ-0001Vv-RJ
	for grub-devel@gnu.org; Sun, 04 Aug 2013 08:19:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1V5xHI-0008FW-DX
	for grub-devel@gnu.org; Sun, 04 Aug 2013 08:19:24 -0400
Received: from mail-lb0-x22f.google.com ([2a00:1450:4010:c04::22f]:47711)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1V5xHI-0008FL-5Y
	for grub-devel@gnu.org; Sun, 04 Aug 2013 08:19:16 -0400
Received: by mail-lb0-f175.google.com with SMTP id 13so1445427lba.34
	for <grub-devel@gnu.org>; Sun, 04 Aug 2013 05:19:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=from:to:subject:date:message-id:x-mailer;
	bh=9M/nbEEc8Da7kxA+wOoHzfnYm7TMQdV6mMosALBLEus=;
	b=IEADojw9vkmf7L8wLoUiqGIHRxNsBGTfballz8Wj5lo6ARnF9g7xicU2NrXEGhjkdt
	7Q90Hd1qRCOmqDqeTutxtJnqJ/Znym1ySyIA/Bjtj4yF+m9z9f6vnd5kWzSBTRc56WL8
	4lyKHWDamxN/QUC8NR6ckPbKpSsNU1izuBsMHa6aJijUajdJ9Rf5KMzikp3ZGQuBLgwZ
	Va1yONMAmb9Cpqex9B7k+OySpQeLkuv6b0/WCiKY1vkOcFjUIXkqDd3mFfcjfM3R4MC7
	Yozl7mSsUmavDVQ0wYixt0XqhJVWJUKn7UxWsj1IE2C0xUrELjxuLMEVT1LYEC3og/AL
	dMBw==
X-Received: by 10.152.29.103 with SMTP id j7mr6443725lah.7.1375618755060;
	Sun, 04 Aug 2013 05:19:15 -0700 (PDT)
Received: from localhost.localdomain (ppp79-139-160-84.pppoe.spdop.ru.
	[79.139.160.84]) by mx.google.com with ESMTPSA id
	eb20sm6912661lbb.15.2013.08.04.05.19.14 for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 04 Aug 2013 05:19:14 -0700 (PDT)
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: [PATCH] remove unused attribute from grub_biosdisk_iterate pull
	argument
Date: Sun,  4 Aug 2013 16:19:10 +0400
Message-Id: <1375618750-16210-1-git-send-email-arvidjaar@gmail.com>
X-Mailer: git-send-email 1.8.1.4
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::22f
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
X-List-Received-Date: Sun, 04 Aug 2013 12:19:34 -0000

It is not unused anymore.

Signed-off-by: Andrey Borzenkov <arvidjaar@gmail.com>

---
 grub-core/disk/i386/pc/biosdisk.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/disk/i386/pc/biosdisk.c b/grub-core/disk/i386/pc/biosdisk.c
index 7c8dca3..5e6d060 100644
--- a/grub-core/disk/i386/pc/biosdisk.c
+++ b/grub-core/disk/i386/pc/biosdisk.c
@@ -287,7 +287,7 @@ grub_biosdisk_call_hook (grub_disk_dev_iterate_hook_t hook, void *hook_data,
 
 static int
 grub_biosdisk_iterate (grub_disk_dev_iterate_hook_t hook, void *hook_data,
-		       grub_disk_pull_t pull __attribute__ ((unused)))
+		       grub_disk_pull_t pull)
 {
   int num_floppies;
   int drive;
-- 
tg: (30313bb..) u/biosdisk_pull_unused (depends on: master)

