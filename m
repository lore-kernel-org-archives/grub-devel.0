Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UGlGn-0005BE-Hj
	for mharc-grub-devel@gnu.org; Sat, 16 Mar 2013 03:11:09 -0400
Received: from eggs.gnu.org ([208.118.235.92]:49659)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UGlGk-0005A8-Ka
	for grub-devel@gnu.org; Sat, 16 Mar 2013 03:11:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UGlGj-0006EW-GJ
	for grub-devel@gnu.org; Sat, 16 Mar 2013 03:11:06 -0400
Received: from mail-la0-x233.google.com ([2a00:1450:4010:c03::233]:54864)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UGlGj-0006EQ-76
	for grub-devel@gnu.org; Sat, 16 Mar 2013 03:11:05 -0400
Received: by mail-la0-f51.google.com with SMTP id fo13so4400639lab.24
	for <grub-devel@gnu.org>; Sat, 16 Mar 2013 00:11:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:from:to:subject:date:message-id:x-mailer;
	bh=s9CzvWACfEm4w0qCeSqUfiBX+uRaGiCEuzhST/lPbV4=;
	b=l49PIPyY+O/ZyNgUmd5AsG3MZmogQIxbkWm3XITcnEdCuFh/MabABOs8EKRbyZJe27
	AmzH4XeXXFwrNrdwxGgyCqjMJXnOjSyJTApDKBEMaqq/bXpCEUSbM74FNGKnX14I1PTF
	yNKHbT29tTCwFFr6Ec7XblXYlME2NGUKvaDHBFz3Kz7xzSSJxDtwJgJdrxdlcYgYVClX
	O0riHnrqYeH267V72yVQ5Zo83JG85Q14jaYhg1AZAtHZqZP5RDS+rBP47SZEofAwKgAE
	eMbT6FJ89zUcs9BerSJUhdfglSvU2vm6/E/fWTsjUENGz51nS+jSS+wyrZAszLtRtK0c
	wiVg==
X-Received: by 10.112.147.67 with SMTP id ti3mr3585838lbb.124.1363417864135;
	Sat, 16 Mar 2013 00:11:04 -0700 (PDT)
Received: from localhost.localdomain (ppp79-139-243-180.pppoe.spdop.ru.
	[79.139.243.180])
	by mx.google.com with ESMTPS id c10sm2823199lbu.11.2013.03.16.00.11.03
	(version=TLSv1.2 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 16 Mar 2013 00:11:03 -0700 (PDT)
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: [PATCH] remove remaining refrence to deleted pit.c
Date: Sat, 16 Mar 2013 11:09:45 +0400
Message-Id: <1363417785-24211-1-git-send-email-arvidjaar@gmail.com>
X-Mailer: git-send-email 1.7.10.4
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::233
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
X-List-Received-Date: Sat, 16 Mar 2013 07:11:07 -0000

make[3]: Entering directory `/home/bor/build/grub/po'
make[3]: *** No rule to make target `.././grub-core/kern/i386/pit.c', needed by `grub.pot-update'.  Stop.

Signed-off-by: Andrey Borzenkov <arvidjaar@gmail.com>

---
 ChangeLog      |    4 ++++
 po/POTFILES.in |    1 -
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/ChangeLog b/ChangeLog
index 4f5a281..62c0a40 100644
--- a/ChangeLog
+++ b/ChangeLog
@@ -1,3 +1,7 @@
+2013-03-16  Andrey Borzenkov <arvidjaar@gmail.com>
+
+	* po/POTFILES.in: Remove deleted po/pit.c.
+
 2013-03-10  Vladimir Serbinenko  <phcoder@gmail.com>
 
 	* grub-core/loader/i386/bsdXX.c (grub_openbsd_find_ramdisk): Use
diff --git a/po/POTFILES.in b/po/POTFILES.in
index 01cc53c..f2368fd 100644
--- a/po/POTFILES.in
+++ b/po/POTFILES.in
@@ -327,7 +327,6 @@
 ./grub-core/kern/i386/multiboot_mmap.c
 ./grub-core/kern/i386/pc/init.c
 ./grub-core/kern/i386/pc/mmap.c
-./grub-core/kern/i386/pit.c
 ./grub-core/kern/i386/qemu/mmap.c
 ./grub-core/kern/i386/tsc.c
 ./grub-core/kern/ia64/dl.c
-- 
tg: (8c64e06..) u/pit.c (depends on: master)

