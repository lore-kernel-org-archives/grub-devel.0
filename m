Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gPHsW-0005Gd-Fq
	for mharc-grub-devel@gnu.org; Tue, 20 Nov 2018 21:04:32 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49286)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tim@tim-landscheidt.de>) id 1gPHsU-0005Fc-4U
	for grub-devel@gnu.org; Tue, 20 Nov 2018 21:04:30 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tim@tim-landscheidt.de>) id 1gPHsQ-0001Au-S3
	for grub-devel@gnu.org; Tue, 20 Nov 2018 21:04:30 -0500
Received: from mezzogiorno.tim-landscheidt.de ([2a01:4f8:d15:2286::2]:33508)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <tim@tim-landscheidt.de>)
	id 1gPHsQ-00014r-Ly
	for grub-devel@gnu.org; Tue, 20 Nov 2018 21:04:26 -0500
Received: from dslb-090-186-106-023.090.186.pools.vodafone-ip.de
	([90.186.106.23]:34584 helo=passepartout.tim-landscheidt.de)
	by mezzogiorno.tim-landscheidt.de with esmtpsa
	(TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256) (Exim 4.84_2)
	(envelope-from <tim@tim-landscheidt.de>) id 1gPHsJ-0005Gr-AZ
	for grub-devel@gnu.org; Wed, 21 Nov 2018 02:04:19 +0000
From: Tim Landscheidt <tim@tim-landscheidt.de>
To: grub-devel@gnu.org
Subject: [PATCH] .gitignore: Add po/*.insert-header and factor out
	po/.gitignore
Date: Wed, 21 Nov 2018 01:50:59 +0000
Message-ID: <87muq3yyn1.fsf@passepartout.tim-landscheidt.de>
User-Agent: Gnus/5.13 (Gnus v5.13) Emacs/26.1 (gnu/linux)
Organization: http://www.tim-landscheidt.de/
MIME-Version: 1.0
Content-Type: text/plain
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a01:4f8:d15:2286::2
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 21 Nov 2018 02:04:31 -0000

Signed-off-by: Tim Landscheidt <tim@tim-landscheidt.de>
---
 .gitignore    | 10 ----------
 po/.gitignore | 11 +++++++++++
 2 files changed, 11 insertions(+), 10 deletions(-)
 create mode 100644 po/.gitignore

diff --git a/.gitignore b/.gitignore
index eca17bec9..ca2d7b288 100644
--- a/.gitignore
+++ b/.gitignore
@@ -153,10 +153,6 @@ partmap_test
 pata_test
 *.pf2
 *.pp
-po/*.mo
-po/grub.pot
-po/POTFILES
-po/stamp-po
 printf_test
 priority_queue_unit_test
 pseries_test
@@ -227,14 +223,8 @@ widthspec.h
 docs/stamp-1
 docs/version-dev.texi
 Makefile.utilgcry.def
-po/*.po
-po/*.gmo
-po/LINGUAS
-po/remove-potcdate.sed
 include/grub/gcrypt/gcrypt.h
 include/grub/gcrypt/g10lib.h
-po/POTFILES.in
-po/POTFILES-shell.in
 /grub-glue-efi
 /grub-render-label
 /grub-glue-efi.exe
diff --git a/po/.gitignore b/po/.gitignore
new file mode 100644
index 000000000..71af96ac4
--- /dev/null
+++ b/po/.gitignore
@@ -0,0 +1,11 @@
+/*.gmo
+/*.insert-header
+/*.mo
+/*.po
+/LINGUAS
+/POTFILES
+/POTFILES-shell.in
+/POTFILES.in
+/grub.pot
+/remove-potcdate.sed
+/stamp-po
-- 
2.17.2


