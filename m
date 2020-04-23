Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jRkaI-0001x4-98
	for mharc-grub-devel@gnu.org; Thu, 23 Apr 2020 18:44:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39610)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <hun@n-dimensional.de>) id 1jRkaF-0001rp-8c
 for grub-devel@gnu.org; Thu, 23 Apr 2020 18:44:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.90_1)
 (envelope-from <hun@n-dimensional.de>) id 1jRkaE-000772-A1
 for grub-devel@gnu.org; Thu, 23 Apr 2020 18:44:39 -0400
Received: from relay01.mx.bawue.net ([193.7.176.67]:33454 helo=smtp.bawue.net)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hun@n-dimensional.de>)
 id 1jRkaD-00072V-NZ
 for grub-devel@gnu.org; Thu, 23 Apr 2020 18:44:37 -0400
Received: from infty.fritz.box (p5B0825D9.dip0.t-ipconnect.de [91.8.37.217])
 (Authenticated sender: pdim@bawue.de)
 by smtp.bawue.net (Postfix) with ESMTPSA id 60ED920468;
 Fri, 24 Apr 2020 00:44:32 +0200 (CEST)
From: Hans Ulrich Niedermann <hun@n-dimensional.de>
To: grub-devel@gnu.org
Cc: Hans Ulrich Niedermann <hun@n-dimensional.de>
Subject: [PATCH 3/5] gitignore: Consistent leading slash is easier to read
Date: Fri, 24 Apr 2020 00:43:49 +0200
Message-Id: <20200423224351.413371-4-hun@n-dimensional.de>
X-Mailer: git-send-email 2.25.3
In-Reply-To: <20200423224351.413371-1-hun@n-dimensional.de>
References: <20200423224351.413371-1-hun@n-dimensional.de>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Virus-Scanner: SAV Dynamic Interface 2.6.0, Engine: 3.77.1, SAV: 5.74
 (4DC516D4) on relay01.mx.bawue.net using milter-sssp 0.1.0
X-Virus-Scan: Found to be clean.
Received-SPF: pass client-ip=193.7.176.67; envelope-from=hun@n-dimensional.de;
 helo=smtp.bawue.net
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/04/23 18:44:26
X-ACL-Warn: Detected OS   = Linux 3.11 and newer [fuzzy]
X-Received-From: 193.7.176.67
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 23 Apr 2020 22:44:39 -0000

As all gitignore patterns containing a left or middle slash match
only relative to the .gitignore file's directory, we write them
all in the same manner with a leading slash.

This makes the file significantly easier to read.

Signed-off-by: Hans Ulrich Niedermann <hun@n-dimensional.de>
---
 .gitignore | 88 +++++++++++++++++++++++++++---------------------------
 1 file changed, 44 insertions(+), 44 deletions(-)

diff --git a/.gitignore b/.gitignore
index 0f6d6dd4e..7e1d32df4 100644
--- a/.gitignore
+++ b/.gitignore
@@ -167,35 +167,35 @@ widthspec.h
 xzcompress_test
 
 # Ignore patterns relative to this .gitignore file's directory
-docs/*.info
-docs/stamp-1
-docs/stamp-vti
-docs/version-dev.texi
-docs/version.texi
+/docs/*.info
+/docs/stamp-1
+/docs/stamp-vti
+/docs/version-dev.texi
+/docs/version.texi
 /garbage-gen
 /garbage-gen.exe
 /gnulib
 /grub-bios-setup
 /grub-bios-setup.exe
-grub-core/*.module
-grub-core/*.module.exe
-grub-core/*.pp
-grub-core/Makefile.core.am
-grub-core/Makefile.gcry.def
-grub-core/bootinfo.txt
-grub-core/build-grub-module-verifier
-grub-core/build-grub-pe2elf.exe
-grub-core/contrib
-grub-core/gdb_grub
-grub-core/genmod.sh
-grub-core/gensyminfo.sh
-grub-core/gmodule.pl
-grub-core/grub.chrp
-grub-core/kernel.img.bin
-grub-core/lib/gnulib
-grub-core/lib/libgcrypt-grub
-grub-core/modinfo.sh
-grub-core/rs_decoder.h
+/grub-core/*.module
+/grub-core/*.module.exe
+/grub-core/*.pp
+/grub-core/Makefile.core.am
+/grub-core/Makefile.gcry.def
+/grub-core/bootinfo.txt
+/grub-core/build-grub-module-verifier
+/grub-core/build-grub-pe2elf.exe
+/grub-core/contrib
+/grub-core/gdb_grub
+/grub-core/genmod.sh
+/grub-core/gensyminfo.sh
+/grub-core/gmodule.pl
+/grub-core/grub.chrp
+/grub-core/kernel.img.bin
+/grub-core/lib/gnulib
+/grub-core/lib/libgcrypt-grub
+/grub-core/modinfo.sh
+/grub-core/rs_decoder.h
 /grub-editenv
 /grub-editenv.exe
 /grub-file
@@ -217,24 +217,24 @@ grub-core/rs_decoder.h
 /grub-render-label.exe
 /grub-syslinux2cfg
 /grub-syslinux2cfg.exe
-include/grub/cpu
-include/grub/gcrypt/g10lib.h
-include/grub/gcrypt/gcrypt.h
-include/grub/machine
-lib/libgcrypt-grub
+/include/grub/cpu
+/include/grub/gcrypt/g10lib.h
+/include/grub/gcrypt/gcrypt.h
+/include/grub/machine
+/lib/libgcrypt-grub
 /m4
-po/*.gmo
-po/*.mo
-po/*.po
-po/LINGUAS
-po/Makefile.in.in
-po/Makevars
-po/Makevars.template
-po/POTFILES
-po/POTFILES-shell.in
-po/POTFILES.in
-po/Rules-quot
-po/grub.pot
-po/remove-potcdate.sed
-po/stamp-po
-util/bash-completion.d/grub
+/po/*.gmo
+/po/*.mo
+/po/*.po
+/po/LINGUAS
+/po/Makefile.in.in
+/po/Makevars
+/po/Makevars.template
+/po/POTFILES
+/po/POTFILES-shell.in
+/po/POTFILES.in
+/po/Rules-quot
+/po/grub.pot
+/po/remove-potcdate.sed
+/po/stamp-po
+/util/bash-completion.d/grub
-- 
2.25.3


