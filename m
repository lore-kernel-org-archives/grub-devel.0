Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UOZeG-0001No-87
	for mharc-grub-devel@gnu.org; Sat, 06 Apr 2013 16:23:40 -0400
Received: from eggs.gnu.org ([208.118.235.92]:36010)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UOZeD-0001Mh-C5
	for grub-devel@gnu.org; Sat, 06 Apr 2013 16:23:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UOZeC-0007NP-0h
	for grub-devel@gnu.org; Sat, 06 Apr 2013 16:23:37 -0400
Received: from mail-la0-x22e.google.com ([2a00:1450:4010:c03::22e]:62647)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UOZeB-0007NB-OG
	for grub-devel@gnu.org; Sat, 06 Apr 2013 16:23:35 -0400
Received: by mail-la0-f46.google.com with SMTP id fq12so4378878lab.33
	for <grub-devel@gnu.org>; Sat, 06 Apr 2013 13:23:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:from:to:subject:date:message-id:x-mailer;
	bh=hVr4JTZjclhE9kVaaDwEC8Zs6xTvh3c1Biuj59PmHm8=;
	b=td0+ua9bWxBUQ9JPwwCNaI46/O133UJ9FLQVq7OedEdudnaDGyD0vY+DHwZ9ISIg2B
	gAfOyR8/qp6uW2/FScf9Yf6lYX65073eBriH4/VUVVswSF9Fs7+P/V2ll5sKP3G6b01T
	Ns/MusF8C8igScqdsUN5max0DUewSys+nsasBLQfJGGfhHkqJm8femNzkWdEy5xodLNw
	2C2mC8q9o8VcwpsSPSY2wuu2LK2qt55MFb6uWtSJg4gQLo5h2qKgWBRWrr5PF7ofe3bY
	m+uiuE8qJxGhwhCv30b09e6x+e2G8ohRanQ0N5tyeqKaJb6mJ5Wk7inS16GXvFR1nQKW
	EamQ==
X-Received: by 10.112.173.39 with SMTP id bh7mr8794174lbc.62.1365279814050;
	Sat, 06 Apr 2013 13:23:34 -0700 (PDT)
Received: from localhost.localdomain ([94.29.72.160])
	by mx.google.com with ESMTPS id m9sm6263574lbm.3.2013.04.06.13.23.33
	(version=TLSv1.2 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 06 Apr 2013 13:23:33 -0700 (PDT)
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: [PATCH] add elfXX.c as extra_dist to grub-core/Makefile.core.def
Date: Sun,  7 Apr 2013 00:22:33 +0400
Message-Id: <1365279753-4915-1-git-send-email-arvidjaar@gmail.com>
X-Mailer: git-send-email 1.8.1.4
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::22e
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
X-List-Received-Date: Sat, 06 Apr 2013 20:23:38 -0000

[  327s] gcc -E -DGRUB_LST_GENERATOR -Dgrub_fs_register=FS_LIST_MARKER -Dgrub_video_register=VIDEO_LIST_MARKER -Dgrub_parttool_register=PARTTOOL_LIST_MARKER -Dgrub_partition_map_register=PARTMAP_LIST_MARKER \
'-Dgrub_term_register_input(...)=INPUT_TERMINAL_LIST_MARKER(__VA_ARGS__)' '-Dgrub_term_register_output(...)=OUTPUT_TERMINAL_LIST_MARKER(__VA_ARGS__)' '-Dgrub_register_command(...)=COMMAND_LIST_MARKER(__VA_ARGS__)' '-Dgrub_register_extcmd(...)=EXTCOMMAND_LIST_MARKER(__VA_ARGS__)' '-Dgrub_register_command_p1(...)=P1COMMAND_LIST_MARKER(__VA_ARGS__)' \
-DHAVE_CONFIG_H -I. -I../../grub-core -I..  -Wall -W -I../../include -I../include  -DGRUB_MACHINE_EFI=1 -DGRUB_MACHINE=X86_64_EFI -DGRUB_TARGET_CPU_X86_64=1 -m64 -nostdinc -isystem /usr/lib64/gcc/x86_64-suse-linux/4.7/include -DGRUB_FILE=\"kern/elf.c\" -I. -I../../grub-core -I.. -I../.. -I../../include -I../include -I../../grub-core/lib/libgcrypt-grub/include -I../../grub-core/lib/libgcrypt-grub/src/     ../../grub-core/kern/elf.c > elf.marker.new || (rm -f elf.marker; exit 1)
[  327s] ../../grub-core/kern/elf.c:132:19: fatal error: elfXX.c: No such file or directory

Signed-off-by: Andrey Borzenkov <arvidjaar@gmail.com>

---
 ChangeLog                   | 5 +++++
 grub-core/Makefile.core.def | 2 ++
 2 files changed, 7 insertions(+)

diff --git a/ChangeLog b/ChangeLog
index 9163911..486271b 100644
--- a/ChangeLog
+++ b/ChangeLog
@@ -1,3 +1,8 @@
+2013-04-07  Andrey Borzenkov <arvidjaar@gmail.com>
+
+	* grub-core/Makefile.core.def: Add kern/elfXX.c to elf module
+	as extra_dist.
+
 2013-04-06  Andrey Borzenkov <arvidjaar@gmail.com>
 
 	* conf/Makefile.extra-dist (EXTRA_DIST): Add
diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index 4b4c024..fece882 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -1316,6 +1316,8 @@ module = {
 module = {
   name = elf;
   common = kern/elf.c;
+
+  extra_dist = kern/elfXX.c;
 };
 
 module = {
-- 
tg: (a636801..) u/elfXX (depends on: master)

