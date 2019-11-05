Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iRsnq-0005uC-9V
	for mharc-grub-devel@gnu.org; Tue, 05 Nov 2019 01:58:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:51284)
 by lists.gnu.org with esmtp (Exim 4.90_1) (envelope-from <ps@pks.im>)
 id 1iRsno-0005tX-6R
 for grub-devel@gnu.org; Tue, 05 Nov 2019 01:58:57 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <ps@pks.im>) id 1iRsnn-0004wg-4Q
 for grub-devel@gnu.org; Tue, 05 Nov 2019 01:58:56 -0500
Received: from out1-smtp.messagingengine.com ([66.111.4.25]:56445)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <ps@pks.im>) id 1iRsnm-0004tF-WE
 for grub-devel@gnu.org; Tue, 05 Nov 2019 01:58:55 -0500
Received: from compute1.internal (compute1.nyi.internal [10.202.2.41])
 by mailout.nyi.internal (Postfix) with ESMTP id 4AE2021F92
 for <grub-devel@gnu.org>; Tue,  5 Nov 2019 01:58:50 -0500 (EST)
Received: from mailfrontend2 ([10.202.2.163])
 by compute1.internal (MEProxy); Tue, 05 Nov 2019 01:58:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=from
 :to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding; s=fm2; bh=1uoIr7NGOL4Td
 +qsGBSk6i3TiWsyqCQMIu9gC+7tWI0=; b=WZwLvaMhBrMnsT264XrChUv9TfzNA
 LD36kfJTYbBm0RvBxS0EmT752foj3s01nWWJ0ETpYHLCco+xUxxMHuCq0aUMxfB9
 zulguURgy7zr+qTOFEyWkBgOziaTJ/52mTthQQUIb9biRascXFQJcGaSzwDvEniD
 MrVZYXCgPG9qI6FISLqR1AgzP5kWq6sAZrYkoDs45lPOaSftyfcbfrWyQ/QYeaaU
 SA7zlAx3lUaMYMrq5c7bXl7xJKuR7t5Sw5N+yTjhrDpK5jGA+Yfck3xjt/X64BQT
 LGasFJ5Ed7AcZ5QpsYdQuucLobq/uCdm+Sa9ZBxsp+HkrsSMH6pRnuMyA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-transfer-encoding:date:from
 :in-reply-to:message-id:mime-version:references:subject:to
 :x-me-proxy:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
 fm1; bh=1uoIr7NGOL4Td+qsGBSk6i3TiWsyqCQMIu9gC+7tWI0=; b=Hnq3ix4z
 eJ/nawdyFgZCnJCpVoeZFf1k40Xl4VNba+sbPoqWM9aBNqLCIFWIcmnSgrwocoN1
 JA8O/JoYXbXOdIIOxrcZmN+kD1vlIlMhzdjpoQyv3MhOkrzrWRdmcgvzh+4VBocf
 JCHW+/AUkjM3HbEJ6cINHtKa0NLtRz3H2DzcDHrGIPKsS4PkfavNs7sUUELzhRLJ
 XpBbC5TETsvGq1RIuHfgQ+5EFfPOEyVpujG6v0wUgXXOTNRDgtUVobd9oGkaTUlT
 t7RzSohL5RgxLsyyXAfIdem7L+FXlbidUXEsaeXN4uSSlvhpKm3vRA5X4AAz8i3K
 897vaRc10g3lNw==
X-ME-Sender: <xms:qh3BXZHZ_Nkp3zp89k5otY5hMFkim6PgjjBH2MR0SH1zRiX-_2QzVQ>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedufedruddugedguddtvdcutefuodetggdotefrod
 ftvfcurfhrohhfihhlvgemucfhrghsthforghilhdpqfgfvfdpuffrtefokffrpgfnqfgh
 necuuegrihhlohhuthemuceftddtnecunecujfgurhephffvufffkffojghfggfgsedtke
 ertdertddtnecuhfhrohhmpefrrghtrhhitghkucfuthgvihhnhhgrrhguthcuoehpshes
 phhkshdrihhmqeenucfkphepkeelrdduvddrudektddrjeefnecurfgrrhgrmhepmhgrih
 hlfhhrohhmpehpshesphhkshdrihhmnecuvehluhhsthgvrhfuihiivgeptd
X-ME-Proxy: <xmx:qh3BXV7IRQetZuquGFQG_kP_i4qS-NJKOjhO2hFbAh5L0iAiFaVzqA>
 <xmx:qh3BXSvhmqlY3_q7Bp41r80NrDqkppGe8MAIT4QiTdUe9ojqg7QcCQ>
 <xmx:qh3BXfAIFcjMFhlGKms4sYA3mqPGaZKVTWn1-sSjagPFTfDYyS_J8Q>
 <xmx:qh3BXaC8tfQNO2N8eh_68Cyp3Kcof2EhBkUavb5RdkOQ-nI5KhWIog>
Received: from NSJAIL (x590cb449.dyn.telefonica.de [89.12.180.73])
 by mail.messagingengine.com (Postfix) with ESMTPA id AEE0F3060062
 for <grub-devel@gnu.org>; Tue,  5 Nov 2019 01:58:49 -0500 (EST)
Received: from localhost (10.192.0.11 [10.192.0.11])
 by NSJAIL (OpenSMTPD) with ESMTPSA id d376b279
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Tue, 5 Nov 2019 06:58:47 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Patrick Steinhardt <ps@pks.im>
Subject: [PATCH v2 4/6] afsplitter: Move into its own module
Date: Tue,  5 Nov 2019 07:58:38 +0100
Message-Id: <b147f9e088c1839da296819b88e3639c93a62e13.1572936505.git.ps@pks.im>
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

While the AFSplitter code is currently used only by the luks module,
upcoming support for luks2 will add a second module that depends on it.
To avoid any linker errors when adding the code to both modules because
of duplicated symbols, this commit moves it into its own standalone
module "afsplitter" as a preparatory step.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 grub-core/Makefile.core.def | 6 +++++-
 grub-core/disk/AFSplitter.c | 3 +++
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index 037de4023..db346a9f4 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -1181,10 +1181,14 @@ module = {
   common = lib/json/json.c;
 };
 
+module = {
+  name = afsplitter;
+  common = disk/AFSplitter.c;
+};
+
 module = {
   name = luks;
   common = disk/luks.c;
-  common = disk/AFSplitter.c;
 };
 
 module = {
diff --git a/grub-core/disk/AFSplitter.c b/grub-core/disk/AFSplitter.c
index f5a8ddc61..249163ff0 100644
--- a/grub-core/disk/AFSplitter.c
+++ b/grub-core/disk/AFSplitter.c
@@ -21,9 +21,12 @@
  */
 
 #include <grub/crypto.h>
+#include <grub/dl.h>
 #include <grub/mm.h>
 #include <grub/misc.h>
 
+GRUB_MOD_LICENSE ("GPLv2+");
+
 gcry_err_code_t AF_merge (const gcry_md_spec_t * hash, grub_uint8_t * src,
 			  grub_uint8_t * dst, grub_size_t blocksize,
 			  grub_size_t blocknumbers);
-- 
2.23.0


