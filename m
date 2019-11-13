Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iUsbw-0003Wq-MH
	for mharc-grub-devel@gnu.org; Wed, 13 Nov 2019 08:23:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:43217)
 by lists.gnu.org with esmtp (Exim 4.90_1) (envelope-from <ps@pks.im>)
 id 1iUsbr-0003RY-8H
 for grub-devel@gnu.org; Wed, 13 Nov 2019 08:23:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <ps@pks.im>) id 1iUsbq-0003lo-2f
 for grub-devel@gnu.org; Wed, 13 Nov 2019 08:22:59 -0500
Received: from wout5-smtp.messagingengine.com ([64.147.123.21]:35215)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <ps@pks.im>) id 1iUsbp-0003lY-ND
 for grub-devel@gnu.org; Wed, 13 Nov 2019 08:22:58 -0500
Received: from compute1.internal (compute1.nyi.internal [10.202.2.41])
 by mailout.west.internal (Postfix) with ESMTP id A7B52545;
 Wed, 13 Nov 2019 08:22:56 -0500 (EST)
Received: from mailfrontend2 ([10.202.2.163])
 by compute1.internal (MEProxy); Wed, 13 Nov 2019 08:22:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=from
 :to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding; s=fm2; bh=QNq9vci4mJ43/
 dGuNW+BQmtScaOsw9g7YubXPjnKBDQ=; b=hi3OzYVIob8dStzTsr0v/EicfUny4
 uS90i3omePFHEvo8PW9pTRfQIqtq1dSbs8ygu7/U0TOPuQPVVeVmyPRM/1nb4Zqg
 axTIFSYQKZ9KQ7RNSUuR7Nv8Yx4j3oFf4jAkQCwpsuEvNMgymhj5aLTnWu/3wDQr
 BQMIn6otrI7WOk+PllIL4ODGssSrhSJ1gATXP/Qg/Oztdz8Yy+LRa+PsFxqgUzBX
 HiX8aFRW4zHlrQ5a7qSCmpMDH+1a8GximJOJsNn/BqG4g2f9EmBzsUm+l/Szaxsx
 FHq2K2EevA2jA1974EhkoC7zJQJuD5CEcRbBs6XW2Qvul7tI811xsyIaw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-transfer-encoding:date:from
 :in-reply-to:message-id:mime-version:references:subject:to
 :x-me-proxy:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
 fm1; bh=QNq9vci4mJ43/dGuNW+BQmtScaOsw9g7YubXPjnKBDQ=; b=PlM1JXmX
 1qU9A4fJlSrPPTsgLr2S5Rm9/XzRy0QyR6Wux+b2VquW4/+u7Hrh6wP3UxjodAF2
 whVniqAf6AzEIgWNy8V7Wmq8hvcxek1ClswOSAoHuU7i/xIZ3wS3dFg1B9zYI8+f
 iQV2DdubzbDiJrYc5IDH/UulGmPQIVAnwxwp7G6QwW1COWTl1d10iAcmX35DOvaA
 b4/LQblB9G4hdPIyFlClOlBtE+I9nRaB/lN/7q7zSUD4eaYZkJ921ZMaRUmcj+pW
 hK3AmYZ7XfaNuQh8fLn6IRBWQScP95ubdXuhWZRDEkLiJRMOPvHJWAlcIXVxkQVo
 CFloWDz6xk+KaQ==
X-ME-Sender: <xms:sAPMXVz-LRt2Cj8sdC7QN1juE6hq7hZeF_5uFyk0Z3S5G8y2acLwHw>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedufedrudefuddgheefucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhephffvufffkffojghfggfgsedtkeertdertddtnecuhfhrohhmpefrrghtrhhi
 tghkucfuthgvihhnhhgrrhguthcuoehpshesphhkshdrihhmqeenucfkphepjeejrddufe
 drvdehtddrudegheenucfrrghrrghmpehmrghilhhfrhhomhepphhssehpkhhsrdhimhen
 ucevlhhushhtvghrufhiiigvpedt
X-ME-Proxy: <xmx:sAPMXfAA_HyZWUQpHenZQpNuFQh7U1S9z9ZW12Hy-g-EkQmNW2c4Uw>
 <xmx:sAPMXb2GRZURex_oeo6ZbmLx7sp7UMFCEGToc83VTxxzupnMqdcZuw>
 <xmx:sAPMXbVBhj3Nw17Zlyj-iXpoeTRYUToirHYIow4j3wU_eBQl40HK9Q>
 <xmx:sAPMXY_POQqHObf06RZUlQ5WzYm6sb8NRrCXwv58-IPTDo3kSXtfNw>
Received: from NSJAIL (x4d0dfa91.dyn.telefonica.de [77.13.250.145])
 by mail.messagingengine.com (Postfix) with ESMTPA id 602DF306005E;
 Wed, 13 Nov 2019 08:22:55 -0500 (EST)
Received: from localhost (<unknown> [10.192.0.11])
 by NSJAIL (OpenSMTPD) with ESMTPSA id cb245190
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Wed, 13 Nov 2019 13:22:51 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Patrick Steinhardt <ps@pks.im>, Max Tottenham <mtottenh@akamai.com>,
 Daniel Kiper <dkiper@net-space.pl>, Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v3 4/6] afsplitter: Move into its own module
Date: Wed, 13 Nov 2019 14:22:36 +0100
Message-Id: <18cfacbe52c684908b0f8d7b5110cbff8d945410.1573651222.git.ps@pks.im>
X-Mailer: git-send-email 2.24.0
In-Reply-To: <cover.1573651222.git.ps@pks.im>
References: <cover.1572717208.git.ps@pks.im> <cover.1573651222.git.ps@pks.im>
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
X-List-Received-Date: Wed, 13 Nov 2019 13:23:00 -0000

While the AFSplitter code is currently used only by the luks module,
upcoming support for luks2 will add a second module that depends on it.
To avoid any linker errors when adding the code to both modules because
of duplicated symbols, this commit moves it into its own standalone
module "afsplitter" as a preparatory step.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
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
2.24.0


