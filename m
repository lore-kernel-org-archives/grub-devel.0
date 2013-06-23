Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Uqct9-0000dr-V1
	for mharc-grub-devel@gnu.org; Sun, 23 Jun 2013 01:30:59 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50012)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Uqct7-0000dl-Ka
	for grub-devel@gnu.org; Sun, 23 Jun 2013 01:30:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Uqct6-0004GQ-75
	for grub-devel@gnu.org; Sun, 23 Jun 2013 01:30:57 -0400
Received: from mail-la0-x231.google.com ([2a00:1450:4010:c03::231]:33690)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Uqct6-0004G4-0F
	for grub-devel@gnu.org; Sun, 23 Jun 2013 01:30:56 -0400
Received: by mail-la0-f49.google.com with SMTP id ea20so8932066lab.36
	for <grub-devel@gnu.org>; Sat, 22 Jun 2013 22:30:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=from:to:subject:date:message-id:x-mailer;
	bh=z+xzvPPdWuDP9zt88o1McX/rKqCu5c1lWOEx6LI6Vqc=;
	b=aLLB6HTJRx3MEw4mfTC1G+6mjmFTcaVr/O0jG4KXAu42mIqItmu2xz9xZ4TD+YEPpK
	EhPtQ7mdW5V1oeQ4vch7reiLtnHSkracnSYV48RR6ZAOZhrzH74Eo5pBgzMNlW5jFuzM
	crxI0ZkVFVi1lZroih0w6OZ6gztMXZ09/zg+oEiqqLfMKZ2Dzf8LbY17/Pc1T0iM+6sj
	FOrE/gl9f7qPu0/4OhoFz7mjhezoIm7LargqGpCLdxUkdu5i6+UhfEfiFLRwQjRZnhoe
	3ASeokQSqrI1WIDfpnScnYfhQFPzl2QJiy0mM6tjKj+kioTZiukF43pX6O0nnfggYddB
	ch+w==
X-Received: by 10.112.17.74 with SMTP id m10mr10391261lbd.18.1371965454940;
	Sat, 22 Jun 2013 22:30:54 -0700 (PDT)
Received: from localhost.localdomain (ppp79-139-160-84.pppoe.spdop.ru.
	[79.139.160.84])
	by mx.google.com with ESMTPSA id y5sm4322232lae.2.2013.06.22.22.30.54
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 22 Jun 2013 22:30:54 -0700 (PDT)
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: [PATCH] fix grub-mknetdir --help output
Date: Sun, 23 Jun 2013 09:30:50 +0400
Message-Id: <1371965450-21417-1-git-send-email-arvidjaar@gmail.com>
X-Mailer: git-send-email 1.8.1.4
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::231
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
X-List-Received-Date: Sun, 23 Jun 2013 05:30:58 -0000

Remove stray line. It

a) incorrect, because grub-mknetdir does not install grub on hard drive
b) causes --help to fail immediately due to

Usage: grub-mknetdir [OPTION]
gettext: missing arguments

It was this way for quite some time, but became obvious only recently
when all utilities started to use "set -e" by default.

Signed-off-by: Andrey Borzenkov <arvidjaar@gmail.com>

---
 util/grub-mknetdir.in | 1 -
 1 file changed, 1 deletion(-)

diff --git a/util/grub-mknetdir.in b/util/grub-mknetdir.in
index 97d4155..b7b59da 100644
--- a/util/grub-mknetdir.in
+++ b/util/grub-mknetdir.in
@@ -37,7 +37,6 @@ itanium_dir="${libdir}/@PACKAGE@/ia64-efi"
 # Print the usage.
 usage () {
     gettext_printf "Usage: %s [OPTION]\n" "$self"
-    gettext; echo "Install GRUB on your drive."; echo
     echo
     print_option_help "-h, --help" "$(gettext "print this message and exit")"
     grub_print_install_files_help
-- 
tg: (2cca311..) u/grub-mknetdir-gettext (depends on: master)

