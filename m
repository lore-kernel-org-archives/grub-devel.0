Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jWiQ7-0002gL-Cd
	for mharc-grub-devel@gnu.org; Thu, 07 May 2020 11:26:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55858)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hun@n-dimensional.de>)
 id 1jWiQ6-0002eA-6r
 for grub-devel@gnu.org; Thu, 07 May 2020 11:26:42 -0400
Received: from mailout01.mx.bawue.net ([193.7.176.62]:58997)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hun@n-dimensional.de>)
 id 1jWiQ4-0003PY-R6
 for grub-devel@gnu.org; Thu, 07 May 2020 11:26:41 -0400
Received: from infty.fritz.box (p5B1755C9.dip0.t-ipconnect.de [91.23.85.201])
 (Authenticated sender: pdim@bawue.de)
 by smtp.bawue.net (Postfix) with ESMTPSA id 9F26B20379;
 Thu,  7 May 2020 17:26:35 +0200 (CEST)
From: Hans Ulrich Niedermann <hun@n-dimensional.de>
To: grub-devel@gnu.org
Cc: Hans Ulrich Niedermann <hun@n-dimensional.de>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v3 4/6] gitignore: Add trailing slashes for directories
Date: Thu,  7 May 2020 17:25:04 +0200
Message-Id: <20200507152506.328473-5-hun@n-dimensional.de>
X-Mailer: git-send-email 2.26.2
In-Reply-To: <20200507152506.328473-1-hun@n-dimensional.de>
References: <20200507152506.328473-1-hun@n-dimensional.de>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Virus-Scanner: SAV Dynamic Interface 2.6.0, Engine: 3.77.1, SAV: 5.74
 (5F97724F) on relay01.mx.bawue.net using milter-sssp 0.1.0
X-Virus-Scan: Found to be clean.
Received-SPF: pass client-ip=193.7.176.62; envelope-from=hun@n-dimensional.de;
 helo=mailout01.mx.bawue.net
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/05/07 11:26:38
X-ACL-Warn: Detected OS   = Linux 3.11 and newer [fuzzy]
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_LOW=-0.7,
 SPF_PASS=-0.001, URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
X-Spam_action: no action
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
X-List-Received-Date: Thu, 07 May 2020 15:26:42 -0000

Add trailing slashes for all patterns matching directories.

Note that we do *not* add trailing slashes for *symlinks*
to directories.

Signed-off-by: Hans Ulrich Niedermann <hun@n-dimensional.de>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 .gitignore | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/.gitignore b/.gitignore
index 7e1d32df4..7db3a18e5 100644
--- a/.gitignore
+++ b/.gitignore
@@ -16,9 +16,9 @@
 *.pp
 *.trs
 *~
-.deps
-.deps-core
-.deps-util
+.deps/
+.deps-core/
+.deps-util/
 .dirstamp
 00_header
 10_*
@@ -41,8 +41,8 @@ aclocal.m4
 ahci_test
 ascii.bitmaps
 ascii.h
-autom4te.cache
-build-aux
+autom4te.cache/
+build-aux/
 build-grub-gen-asciih
 build-grub-gen-widthspec
 build-grub-mkfont
@@ -174,7 +174,7 @@ xzcompress_test
 /docs/version.texi
 /garbage-gen
 /garbage-gen.exe
-/gnulib
+/gnulib/
 /grub-bios-setup
 /grub-bios-setup.exe
 /grub-core/*.module
@@ -222,7 +222,7 @@ xzcompress_test
 /include/grub/gcrypt/gcrypt.h
 /include/grub/machine
 /lib/libgcrypt-grub
-/m4
+/m4/
 /po/*.gmo
 /po/*.mo
 /po/*.po
-- 
2.26.2


