Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j9U8S-0000IT-Qb
	for mharc-grub-devel@gnu.org; Wed, 04 Mar 2020 08:32:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:43577)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <glaubitz@physik.fu-berlin.de>) id 1j9U8Q-0000IH-BQ
 for grub-devel@gnu.org; Wed, 04 Mar 2020 08:32:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <glaubitz@physik.fu-berlin.de>) id 1j9U8M-00018K-S3
 for grub-devel@gnu.org; Wed, 04 Mar 2020 08:32:26 -0500
Received: from outpost18.zedat.fu-berlin.de ([130.133.4.111]:43281)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1j9U8M-00016D-M0
 for grub-devel@gnu.org; Wed, 04 Mar 2020 08:32:22 -0500
Received: from relay1.zedat.fu-berlin.de ([130.133.4.67])
 by outpost.zedat.fu-berlin.de (Exim 4.93) with esmtps (TLS1.2)
 tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1j9U8K-000mqc-H0; Wed, 04 Mar 2020 14:32:20 +0100
Received: from z6.physik.fu-berlin.de ([160.45.32.137] helo=z6)
 by relay1.zedat.fu-berlin.de (Exim 4.85)
 with esmtps (TLSv1.2:ECDHE-RSA-AES256-GCM-SHA384:256)
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id <1j9U8K-003hSL-Es>; Wed, 04 Mar 2020 14:32:20 +0100
Received: from glaubitz by z6 with local (Exim 4.93)
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1j9U7n-005WIm-Gx; Wed, 04 Mar 2020 14:31:47 +0100
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: grub-devel@gnu.org
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Subject: [PATCH] build: Add soft-float handling for SuperH (sh4)
Date: Wed,  4 Mar 2020 14:31:34 +0100
Message-Id: <20200304133133.1315732-1-glaubitz@physik.fu-berlin.de>
X-Mailer: git-send-email 2.25.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Originating-IP: 160.45.32.137
X-ZEDAT-Hint: RV
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 130.133.4.111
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
X-List-Received-Date: Wed, 04 Mar 2020 13:32:27 -0000

While GRUB has no platform support for SuperH (sh4) yet, this change
adds the target-specific handling of soft-floats such that the GRUB
utilities can be built on this target.

Signed-off-by: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
---
 configure.ac | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/configure.ac b/configure.ac
index f19489418..4766f4190 100644
--- a/configure.ac
+++ b/configure.ac
@@ -854,6 +854,11 @@ if test x"$platform" != xemu ; then
        AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[]], [[]])],
 		         [grub_cv_target_cc_soft_float="-mno-inline-float-divide -mno-inline-sqrt"], [])
     fi
+    if test "x$target_cpu" = xsh4; then
+       CFLAGS="$TARGET_CFLAGS -m4-nofpu -Werror"
+       AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[]], [[]])],
+		         [grub_cv_target_cc_soft_float="-m4-nofpu"], [])
+    fi
     for cand in "-msoft-float -Xclang -msoft-float -Xclang -no-implicit-float" \
 		"-Xclang -msoft-float -Xclang -no-implicit-float" \
 		"-Xclang -msoft-float" "-msoft-float"; do
-- 
2.25.1


