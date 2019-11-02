Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iQxo1-0006vM-48
	for mharc-grub-devel@gnu.org; Sat, 02 Nov 2019 14:07:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51705)
 by lists.gnu.org with esmtp (Exim 4.90_1) (envelope-from <ps@pks.im>)
 id 1iQxny-0006ss-HT
 for grub-devel@gnu.org; Sat, 02 Nov 2019 14:07:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <ps@pks.im>) id 1iQxnx-0002wQ-Dv
 for grub-devel@gnu.org; Sat, 02 Nov 2019 14:07:18 -0400
Received: from wout5-smtp.messagingengine.com ([64.147.123.21]:49541)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <ps@pks.im>) id 1iQxnq-0002Vo-4V
 for grub-devel@gnu.org; Sat, 02 Nov 2019 14:07:17 -0400
Received: from compute1.internal (compute1.nyi.internal [10.202.2.41])
 by mailout.west.internal (Postfix) with ESMTP id 242443FB
 for <grub-devel@gnu.org>; Sat,  2 Nov 2019 14:07:08 -0400 (EDT)
Received: from mailfrontend1 ([10.202.2.162])
 by compute1.internal (MEProxy); Sat, 02 Nov 2019 14:07:08 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=from
 :to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding; s=fm2; bh=nWsW0D9wVOBNc
 zyZMKHgZUPfHyV9+38IJTb2NAvFNeg=; b=Zed6BlZxA7dYmpYB9TB59Fqugn0M1
 2wgPtMhPXpcCTXXtMovCL5iPz91+OdV+ZdNFLqLUV2tvESAx5vDFnQAsTRx1k/bJ
 627qpc8Mlv6YOtuKvyErcd/283JEL2p62jW0hBnV8XAnzpfstQ4gIFWJ8cvCzl4i
 HRwNyG4viAJksjRkI6v4cFzpDma0nGtwodpJ9BBx0468Iwd6lA0P+wYEq2gIZvGc
 HUcxGjCw51egUC9RgxbhuyALXbA/RiFa21ZorERG/Gc2CQ2Gr/2gUOltzn3Z1ant
 V/El2v5vruZrulL+hNhW/IlvXwm5vMcu7/kGpfuR/wQoxPHc3c41s/vIA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-transfer-encoding:date:from
 :in-reply-to:message-id:mime-version:references:subject:to
 :x-me-proxy:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
 fm1; bh=nWsW0D9wVOBNczyZMKHgZUPfHyV9+38IJTb2NAvFNeg=; b=SJY0DlJQ
 utk1d+B9XEweMz3r/giZBhfY7bHP8RgxoKEDCCSMYOPJWLYtitVCVSIF9IACLjp0
 Hmj/JYUUCTwrDvt+No2Q/O//fNRWUHPL1TUPGC09bkGWg4Wn7zxqDNHGlnUBfOjh
 AQ/OidFVvSCAKkQ/u4xLvde/KamUfEs8mn8YTmnTj1tYPvJUXRkoZSFpzaSH4ikA
 VHquaQWUa8P72e8SmRghhSUSFathAaoLRn2Ha9uNGKTFMpUcCdAxG9RzdLPoTIMT
 IeSCsRH8yaFwv62HWS9fv52BwYT4jHiow3+5sBFWnfuJeVHu+URvdSCXPmo5G9z4
 dnys2QN0oEkZpw==
X-ME-Sender: <xms:y8W9XdRPwhSdrihcH8SwMY4yqQjLB3JYfjRPl9zhxPVIcUpIpSeMAw>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedufedruddtledguddtjecutefuodetggdotefrod
 ftvfcurfhrohhfihhlvgemucfhrghsthforghilhdpqfgfvfdpuffrtefokffrpgfnqfgh
 necuuegrihhlohhuthemuceftddtnecunecujfgurhephffvufffkffojghfggfgsedtke
 ertdertddtnecuhfhrohhmpefrrghtrhhitghkucfuthgvihhnhhgrrhguthcuoehpshes
 phhkshdrihhmqeenucfkphepjeejrddukeefrddvtddvrdejfeenucfrrghrrghmpehmrg
 hilhhfrhhomhepphhssehpkhhsrdhimhenucevlhhushhtvghrufhiiigvpedt
X-ME-Proxy: <xmx:y8W9XTFij5tDcD2mVgNNLv6t5VZnF7jqlEFWdPT5zRuOYlgeN_yotA>
 <xmx:y8W9XVnebyDTo0ZRqpAFRtxRWR0utWRZgWkHvNgyZ1z2gsqatOjzlg>
 <xmx:y8W9XW1BBVKrm4p0H61nsuyxEhJrDCBf7qH7XHT-nwZjTAWKku21AA>
 <xmx:y8W9XdvZ3cD2dykWJlgyk56-gIP4FHLQVqj8V1fK02dL9PaY9kslhQ>
Received: from NSJAIL (x4db7ca49.dyn.telefonica.de [77.183.202.73])
 by mail.messagingengine.com (Postfix) with ESMTPA id 0B59780066
 for <grub-devel@gnu.org>; Sat,  2 Nov 2019 14:07:06 -0400 (EDT)
Received: from localhost (10.192.0.11 [10.192.0.11])
 by NSJAIL (OpenSMTPD) with ESMTPSA id 1f18c03d
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Sat, 2 Nov 2019 18:07:04 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Patrick Steinhardt <ps@pks.im>
Subject: [PATCH 4/6] afsplitter: Move into its own module
Date: Sat,  2 Nov 2019 19:06:53 +0100
Message-Id: <1450f5d6537ce437881ed3200c7f254416a89e1e.1572717208.git.ps@pks.im>
X-Mailer: git-send-email 2.23.0
In-Reply-To: <cover.1572717208.git.ps@pks.im>
References: <cover.1572717208.git.ps@pks.im>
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
X-List-Received-Date: Sat, 02 Nov 2019 18:07:19 -0000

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
index 269370417..5f5cc78b4 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -1176,10 +1176,14 @@ module = {
   common = disk/cryptodisk.c;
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


