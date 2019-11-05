Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iRsnt-0005xk-8t
	for mharc-grub-devel@gnu.org; Tue, 05 Nov 2019 01:59:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:51281)
 by lists.gnu.org with esmtp (Exim 4.90_1) (envelope-from <ps@pks.im>)
 id 1iRsno-0005tH-2Z
 for grub-devel@gnu.org; Tue, 05 Nov 2019 01:58:57 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <ps@pks.im>) id 1iRsnm-0004wO-On
 for grub-devel@gnu.org; Tue, 05 Nov 2019 01:58:55 -0500
Received: from out1-smtp.messagingengine.com ([66.111.4.25]:57227)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <ps@pks.im>) id 1iRsnl-0004sx-7J
 for grub-devel@gnu.org; Tue, 05 Nov 2019 01:58:54 -0500
Received: from compute1.internal (compute1.nyi.internal [10.202.2.41])
 by mailout.nyi.internal (Postfix) with ESMTP id B5E1321F16
 for <grub-devel@gnu.org>; Tue,  5 Nov 2019 01:58:49 -0500 (EST)
Received: from mailfrontend2 ([10.202.2.163])
 by compute1.internal (MEProxy); Tue, 05 Nov 2019 01:58:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=from
 :to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding; s=fm2; bh=AEDdkcDu0iI5x
 zBwyTTQ6Grv+0IdTpYlla3PHGZdZz0=; b=MZ63NIRFyT1fdEOL5sehlKihH1Ws+
 eZb5ggY6GAuDD5hqynTRLGuE2Pvpz9Q8VmFEyoUTo1GT5yDvdUgYzTBcioVeDQxP
 z36vOhEn1A/0mLfXdeLGZUNLsGwZrK8fiL7R2kmIA18c7SNGtCPWYqzf07RGKHkj
 2BXiPCig6qGsR0xRIpIvTUXpKfnztXVhHMEU1aLjGVS2HWFoddJbPNj9WsI1eUTe
 5/9iy+NFn5Y46Bctu28Ci+GbT8M5cjj7s8a/M4WXzUOXdDjk0rMyAZTutV6gfW24
 LxkuynzRmjfF30Ju/2Lfs43OyozSwIYztUj9QLJbV8Hfm4em2RNiWZwVw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-transfer-encoding:date:from
 :in-reply-to:message-id:mime-version:references:subject:to
 :x-me-proxy:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
 fm1; bh=AEDdkcDu0iI5xzBwyTTQ6Grv+0IdTpYlla3PHGZdZz0=; b=h0M5pdKr
 ylM6slgCzaRzftCvjkE0tQAVwiTN5qlMNAG/FqlvfIiLf8c96X3gSlnhEVPlMgdp
 2VP0Y6mb6B4zN/LbNx6oqMggEIR+ztV+//caf6oi6RbzLhyZL9jRtE8/RqtY5b0M
 4PVNh3dEr6zLQ5Vt3qQvKY6L9M2Z5rYU/GZdIKPoG+RNZ4anbOg/FO9KKED/I38x
 knZwWGl/8d1oSAH+fxmdhDSo7+onKdSZTbt+nPAXOBSHRbcsEDQb2RlUVUCSFBGP
 /0GmXZvM+Diq/eC8nF4Cx+9lzlhdxWomwEPBrkwgo43cT5bopBaXpBTqtrS2xLLO
 josFnabUA5OBBg==
X-ME-Sender: <xms:qR3BXfp41IjLzq-ofxpPCwTEmmC-7rMUp_tm8qSBMJJ_6CFyE-4Ovw>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedufedruddugedguddtvdcutefuodetggdotefrod
 ftvfcurfhrohhfihhlvgemucfhrghsthforghilhdpqfgfvfdpuffrtefokffrpgfnqfgh
 necuuegrihhlohhuthemuceftddtnecunecujfgurhephffvufffkffojghfggfgsedtke
 ertdertddtnecuhfhrohhmpefrrghtrhhitghkucfuthgvihhnhhgrrhguthcuoehpshes
 phhkshdrihhmqeenucfkphepkeelrdduvddrudektddrjeefnecurfgrrhgrmhepmhgrih
 hlfhhrohhmpehpshesphhkshdrihhmnecuvehluhhsthgvrhfuihiivgeptd
X-ME-Proxy: <xmx:qR3BXd47ZOugAoJw_q__Tp2MdiJJnVjlRpGYc5wEVY4JNQSbOkZung>
 <xmx:qR3BXXnPDBPzW9ZEGXSq_s2suzM0EL2TiU8h08UTF0OJmvNBr3ihhA>
 <xmx:qR3BXfzEGSb6oP2YGyGSV0KT5-cF0TorWvvksCgfG_KXVwI-nsAmzA>
 <xmx:qR3BXUzZSsJC8LIMPkU_C9N4ndrDfiaHQfcnbiGT9xmh3YoXAM0Dsw>
Received: from NSJAIL (x590cb449.dyn.telefonica.de [89.12.180.73])
 by mail.messagingengine.com (Postfix) with ESMTPA id 3FE0B3060061
 for <grub-devel@gnu.org>; Tue,  5 Nov 2019 01:58:49 -0500 (EST)
Received: from localhost (10.192.0.11 [10.192.0.11])
 by NSJAIL (OpenSMTPD) with ESMTPSA id a945a442
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Tue, 5 Nov 2019 06:58:46 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Patrick Steinhardt <ps@pks.im>
Subject: [PATCH v2 3/6] bootstrap: Add gnulib's base64 module
Date: Tue,  5 Nov 2019 07:58:37 +0100
Message-Id: <fad8325da21388a51f2b6bee43219d58fff26057.1572936505.git.ps@pks.im>
X-Mailer: git-send-email 2.23.0
In-Reply-To: <cover.1572936505.git.ps@pks.im>
References: <cover.1572717208.git.ps@pks.im> <cover.1572936505.git.ps@pks.im>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 66.111.4.25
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
X-List-Received-Date: Tue, 05 Nov 2019 06:58:57 -0000

The upcoming support for LUKS2 disc encryption requires us to include a
parser for base64-encoded data, as it is used to represent salts and
digests. As gnulib already has code to decode such data, we can just
add it to the boostrapping configuration in order to make it available
in GRUB.

The gnulib module makes use of booleans via the <stdbool.h> header. As
GRUB does not provide any POSIX wrapper header for this, but instead
implements support for `bool` in <sys/types.h>, we need to patch
base64.h to not use <stdbool.h> anymore. We unfortunately cannot include
<sys/types.h> instead, as it would then use gnulib's internal header
while compiling the gnulib object but our own <sys/types.h> when
including it in a GRUB module. Because of this, the patch replaces the
include with a direct typedef.

A second fix is required to make available `_GL_ATTRIBUTE_CONST`, which
is provided by the configure script. As "base64.h" does not include
<config.h>, it is thus not available and results in a compile error.
This is fixed by adding an include of <config-util.h>.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 bootstrap.conf                                |  3 ++-
 conf/Makefile.extra-dist                      |  1 +
 grub-core/lib/gnulib-patches/fix-base64.patch | 23 +++++++++++++++++++
 3 files changed, 26 insertions(+), 1 deletion(-)
 create mode 100644 grub-core/lib/gnulib-patches/fix-base64.patch

diff --git a/bootstrap.conf b/bootstrap.conf
index 988dda099..22b908f36 100644
--- a/bootstrap.conf
+++ b/bootstrap.conf
@@ -23,6 +23,7 @@ GNULIB_REVISION=d271f868a8df9bbec29049d01e056481b7a1a263
 # directly.
 gnulib_modules="
   argp
+  base64
   error
   fnmatch
   getdelim
@@ -78,7 +79,7 @@ cp -a INSTALL INSTALL.grub
 
 bootstrap_post_import_hook () {
   set -e
-  for patchname in fix-null-deref fix-width no-abort; do
+  for patchname in fix-base64 fix-null-deref fix-width no-abort; do
     patch -d grub-core/lib/gnulib -p2 \
       < "grub-core/lib/gnulib-patches/$patchname.patch"
   done
diff --git a/conf/Makefile.extra-dist b/conf/Makefile.extra-dist
index 46c4e95e2..32b217853 100644
--- a/conf/Makefile.extra-dist
+++ b/conf/Makefile.extra-dist
@@ -28,6 +28,7 @@ EXTRA_DIST += grub-core/gensymlist.sh
 EXTRA_DIST += grub-core/genemuinit.sh
 EXTRA_DIST += grub-core/genemuinitheader.sh
 
+EXTRA_DIST += grub-core/lib/gnulib-patches/fix-base64.patch
 EXTRA_DIST += grub-core/lib/gnulib-patches/fix-null-deref.patch
 EXTRA_DIST += grub-core/lib/gnulib-patches/fix-width.patch
 EXTRA_DIST += grub-core/lib/gnulib-patches/no-abort.patch
diff --git a/grub-core/lib/gnulib-patches/fix-base64.patch b/grub-core/lib/gnulib-patches/fix-base64.patch
new file mode 100644
index 000000000..e075b6fab
--- /dev/null
+++ b/grub-core/lib/gnulib-patches/fix-base64.patch
@@ -0,0 +1,23 @@
+diff --git a/lib/base64.h b/lib/base64.h
+index 9cd0183b8..a2aaa2d4a 100644
+--- a/lib/base64.h
++++ b/lib/base64.h
+@@ -18,11 +18,16 @@
+ #ifndef BASE64_H
+ # define BASE64_H
+ 
++/* Get _GL_ATTRIBUTE_CONST */
++# include <config-util.h>
++
+ /* Get size_t. */
+ # include <stddef.h>
+ 
+-/* Get bool. */
+-# include <stdbool.h>
++#ifndef GRUB_POSIX_BOOL_DEFINED
++typedef enum { false = 0, true = 1 } bool;
++#define GRUB_POSIX_BOOL_DEFINED 1
++#endif
+ 
+ # ifdef __cplusplus
+ extern "C" {
-- 
2.23.0


