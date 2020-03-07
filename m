Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jAcJV-0004JG-5F
	for mharc-grub-devel@gnu.org; Sat, 07 Mar 2020 11:28:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:44093)
 by lists.gnu.org with esmtp (Exim 4.90_1) (envelope-from <ps@pks.im>)
 id 1jAcJS-0004Fh-1L
 for grub-devel@gnu.org; Sat, 07 Mar 2020 11:28:31 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <ps@pks.im>) id 1jAcJR-0003Ez-0D
 for grub-devel@gnu.org; Sat, 07 Mar 2020 11:28:29 -0500
Received: from wout5-smtp.messagingengine.com ([64.147.123.21]:54769)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <ps@pks.im>) id 1jAcJQ-0003Bj-OI
 for grub-devel@gnu.org; Sat, 07 Mar 2020 11:28:28 -0500
Received: from compute3.internal (compute3.nyi.internal [10.202.2.43])
 by mailout.west.internal (Postfix) with ESMTP id 46F2A4E8;
 Sat,  7 Mar 2020 11:28:27 -0500 (EST)
Received: from mailfrontend1 ([10.202.2.162])
 by compute3.internal (MEProxy); Sat, 07 Mar 2020 11:28:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=from
 :to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding; s=fm3; bh=FKT3VBW8CFSvK
 2alSuJjTA/kVdxmrqf2w6QWd3vz/vw=; b=r0JlWobGnz2ZwNlJCeTl/dVdqPFP2
 qdQZDSgMyrOeosvChNddfM1KzJIC7GpHHRFpNXAIRtZvXEKo2yv0GMBlvHQC5Aq7
 x4IKvt3A+4mgPRGD21kDOfm4QTIJF2h3kYgEta9qFk9eCx5LsWq1QFNTPG1jDRMY
 0t/30YpoIHGuBYISsGQIJ7ogoboMXyYhrLjfd7jFsvXO1+jjCFLSb1BWI4Kcn7Eu
 o7069NUkGH0Wc3lTrcu9XdtRhae0A+LcRer3h5SjQ4QwxWTC4FoVXbYflcKkIUjh
 +g/uT8B8e2CCjQLt3EEboNWKkAoXMwBqD4gWL+TLwByH/osp76yd3Gtew==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-transfer-encoding:date:from
 :in-reply-to:message-id:mime-version:references:subject:to
 :x-me-proxy:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
 fm2; bh=FKT3VBW8CFSvK2alSuJjTA/kVdxmrqf2w6QWd3vz/vw=; b=IEv3c3Bn
 M15v13SypsxGUH15rG2khtTOMLel1yOxrxwwy1T67bFLVxl5PGQPxd0/Duq7Ua2D
 NbmTZSfM5ihs31gzTycoiepH7Vrb6na7uZ2+LRKytPB1YpDS/j5HQFrWhZBDBmIU
 w+uwIJY+O4JVN6nVMEx2W27wDsbKl+xJ0XNVhwHbKsTl271Iux0ocWDQBAEdjsiI
 opXoIWg72/tYLPTrblDX7YzDqO54Iz7Sauo5epATJJyIO591qrI1DxLVbgkrwQx3
 uztzAZBNdXIZDx8a6ygNUqVlBSX+tlIcgs8UsaAwsgLRh1qew5aSsUYmZoNkNIVJ
 WFykR59EzOwjtg==
X-ME-Sender: <xms:qstjXmGpMW473EOid5lZnJb34ePm9CX6yixnPPg7HDSNbWn1ugf8QA>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedugedruddugedgleduucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhephffvufffkffojghfggfgsedtkeertdertddtnecuhfhrohhmpefrrghtrhhi
 tghkucfuthgvihhnhhgrrhguthcuoehpshesphhkshdrihhmqeenucfkphepjeejrddule
 durddvhedvrddugeenucevlhhushhtvghrufhiiigvpedunecurfgrrhgrmhepmhgrihhl
 fhhrohhmpehpshesphhkshdrihhm
X-ME-Proxy: <xmx:qstjXi7u9dqylb6WKnHiaKI4ElnE_TPTxBgGR9UBpf6CcLSgn3kS9A>
 <xmx:qstjXnYH69lJz8OiUpnUzYe1yRXkn_ma9_DDUb5BTXWAf197qAjI8w>
 <xmx:qstjXod0YnaUr-NfcHYewyK5TjolJTVLVy-FqVjCO97jpM3nxnvvLg>
 <xmx:qstjXmGLMrQ_WHe1SUtrRfV8pno0h51vpvxTwlOFmN6CtQzKVFX6oA>
Received: from vm-mail (x4dbffc0e.dyn.telefonica.de [77.191.252.14])
 by mail.messagingengine.com (Postfix) with ESMTPA id 24050328005A;
 Sat,  7 Mar 2020 11:28:26 -0500 (EST)
Received: from localhost (xps [10.192.0.12])
 by vm-mail (OpenSMTPD) with ESMTPSA id 0248b8c5
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Sat, 7 Mar 2020 16:28:25 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Patrick Steinhardt <ps@pks.im>, Olaf Hering <olaf@aepfle.de>,
 Paul Menzel <pmenzel@molgen.mpg.de>, Daniel Kiper <dkiper@net-space.pl>
Subject: [PATCH 2/2] gnulib: Fix build of base64 when compiling with memory
 debugging
Date: Sat,  7 Mar 2020 17:29:09 +0100
Message-Id: <d6524833181ac069c79f15fadeaa072c618842e7.1583584285.git.ps@pks.im>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1583584285.git.ps@pks.im>
References: <cover.1583584285.git.ps@pks.im>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 64.147.123.21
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
X-List-Received-Date: Sat, 07 Mar 2020 16:28:31 -0000

When building GRUB with memory management debugging enabled, then the
build fails because of `grub_debug_malloc()` and `grub_debug_free()`
being undefined in the luks2 module. The cause is that we patch
"base64.h" to unconditionaly include "config-util.h", which shouldn't be
included for modules at all. As a result, `MM_DEBUG` is defined when
building the module, causing it to use the debug memory allocation
functions. As these are not built into modules, we end up with a linker
error.

Fix the issue by removing the <config-util.h> include altogether. The
sole reason it was included was for the `_GL_ATTRIBUTE_CONST` macro,
which we can simply define as empty in case it's not set.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 grub-core/lib/gnulib-patches/fix-base64.patch | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/grub-core/lib/gnulib-patches/fix-base64.patch b/grub-core/lib/gnulib-patches/fix-base64.patch
index e075b6fab..985db1279 100644
--- a/grub-core/lib/gnulib-patches/fix-base64.patch
+++ b/grub-core/lib/gnulib-patches/fix-base64.patch
@@ -1,14 +1,8 @@
 diff --git a/lib/base64.h b/lib/base64.h
-index 9cd0183b8..a2aaa2d4a 100644
+index 9cd0183b8..185a2afa1 100644
 --- a/lib/base64.h
 +++ b/lib/base64.h
-@@ -18,11 +18,16 @@
- #ifndef BASE64_H
- # define BASE64_H
- 
-+/* Get _GL_ATTRIBUTE_CONST */
-+# include <config-util.h>
-+
+@@ -21,8 +21,14 @@
  /* Get size_t. */
  # include <stddef.h>
  
@@ -17,6 +11,10 @@ index 9cd0183b8..a2aaa2d4a 100644
 +#ifndef GRUB_POSIX_BOOL_DEFINED
 +typedef enum { false = 0, true = 1 } bool;
 +#define GRUB_POSIX_BOOL_DEFINED 1
++#endif
++
++#ifndef _GL_ATTRIBUTE_CONST
++# define _GL_ATTRIBUTE_CONST /* empty */
 +#endif
  
  # ifdef __cplusplus
-- 
2.25.1


