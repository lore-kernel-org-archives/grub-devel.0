Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iWcfF-0003Tr-BI
	for mharc-grub-devel@gnu.org; Mon, 18 Nov 2019 03:45:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:52441)
 by lists.gnu.org with esmtp (Exim 4.90_1) (envelope-from <ps@pks.im>)
 id 1iWcfC-0003TY-QX
 for grub-devel@gnu.org; Mon, 18 Nov 2019 03:45:40 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <ps@pks.im>) id 1iWcfB-0001GC-Le
 for grub-devel@gnu.org; Mon, 18 Nov 2019 03:45:38 -0500
Received: from out4-smtp.messagingengine.com ([66.111.4.28]:49953)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <ps@pks.im>) id 1iWcfB-0001Fo-Hg
 for grub-devel@gnu.org; Mon, 18 Nov 2019 03:45:37 -0500
Received: from compute1.internal (compute1.nyi.internal [10.202.2.41])
 by mailout.nyi.internal (Postfix) with ESMTP id 4B94222475;
 Mon, 18 Nov 2019 03:45:37 -0500 (EST)
Received: from mailfrontend1 ([10.202.2.162])
 by compute1.internal (MEProxy); Mon, 18 Nov 2019 03:45:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=from
 :to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding; s=fm2; bh=QNq9vci4mJ43/
 dGuNW+BQmtScaOsw9g7YubXPjnKBDQ=; b=ReNjJTVTDcXqWt8KOeDO/lNwWBtyD
 518BvgXVoI5iz+RqadMTT2L42HFRNGQAhPV7K3eY9UnOXx7/acAk7soNRz1LT+UO
 TJXuZchML/Wt3nRJAUCLPcS1JddiUlzv6cZqOQXodlCidPoKcO5az+THJKFThKPE
 rI8wkNn8f2Bjz5JY/ESjuGkrBxHhZ36Q7vR5Q4nQRTD5NbzlYpZdgnlj9/w/w3VX
 R6f/7NZ+/xT2hIyXk0wROUA2bU5dVc/+qIUj756JvIBKPOwbIPNocbt7R3+mdvch
 X6qJ+FkuGE0b97iQeeMswdN5YjAcHHgHMZ8Bin3u8RDu1ECEpFmuXEvRw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-transfer-encoding:date:from
 :in-reply-to:message-id:mime-version:references:subject:to
 :x-me-proxy:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
 fm1; bh=QNq9vci4mJ43/dGuNW+BQmtScaOsw9g7YubXPjnKBDQ=; b=MNEtq4PR
 bCVOdbH1cndrV/5IkvPaypG6xSbBPwWN//3n+J/o+uRtAvB7RnnUytpvImc+gYNH
 4u7lZdTzYGHI9fqzb0DmfguoUSXKn2ULJBuq9gji3448c7UtQkkEcFX4KxYwRW78
 1h5lkzCQYUvSu9g902xBhvxsK0HuDW+mInkujZjTdg/MKqa4nCsdocAnBdbdtr7M
 yHmsgyU9zVDtiJtRZmiJLIZLenknkEXgu6re7jGAatFBl7RRTwdXWZkrH6nEdhln
 AynxroO4bdZghIeiP8rAY9DIVvv+xU00dGCiKYtAwTVwRRwMOaeCdf7L709VRV05
 gfp5yRcAgW/j4w==
X-ME-Sender: <xms:MVrSXcReSX98K8EjSAaDyE4b28HihTiKcRVeB4RZzCaR7NdUOndCmw>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedufedrudeggedguddvgecutefuodetggdotefrod
 ftvfcurfhrohhfihhlvgemucfhrghsthforghilhdpqfgfvfdpuffrtefokffrpgfnqfgh
 necuuegrihhlohhuthemuceftddtnecusecvtfgvtghiphhivghnthhsucdlqddutddtmd
 enucfjughrpefhvffufffkofgjfhgggfestdekredtredttdenucfhrhhomheprfgrthhr
 ihgtkhcuufhtvghinhhhrghrughtuceophhssehpkhhsrdhimheqnecukfhppeekledrud
 egrddvvdelrddukedunecurfgrrhgrmhepmhgrihhlfhhrohhmpehpshesphhkshdrihhm
 necuvehluhhsthgvrhfuihiivgeptd
X-ME-Proxy: <xmx:MVrSXXRU_-s7BxMDywHunNNCnmiD17mwsMq5FLfmI2gBmOSwyvjdIw>
 <xmx:MVrSXccgTfK0nE99IRpKoMapP4fEVhBABjRpiKEj6J9GJ1KxRTtU0g>
 <xmx:MVrSXVcMNQe-sXQqxFjrlHeT-e6hzJqvB5Yb3P62Mqt9jwEfc9-M2g>
 <xmx:MVrSXYoRCLK2zmErSDxiY92DebngRimRY0A0EPmbeObdzZyg8HwQKQ>
Received: from NSJAIL (x590ee5b5.dyn.telefonica.de [89.14.229.181])
 by mail.messagingengine.com (Postfix) with ESMTPA id 3BA618005C;
 Mon, 18 Nov 2019 03:45:36 -0500 (EST)
Received: from localhost (<unknown> [10.192.0.11])
 by NSJAIL (OpenSMTPD) with ESMTPSA id 39146235
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Mon, 18 Nov 2019 08:45:32 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Patrick Steinhardt <ps@pks.im>, Max Tottenham <mtottenh@akamai.com>,
 Daniel Kiper <dkiper@net-space.pl>, Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v4 4/6] afsplitter: Move into its own module
Date: Mon, 18 Nov 2019 09:45:15 +0100
Message-Id: <f95f7b1c20baf4d9be0e755bdf84b9dfc159d941.1574066413.git.ps@pks.im>
X-Mailer: git-send-email 2.24.0
In-Reply-To: <cover.1574066413.git.ps@pks.im>
References: <cover.1572717208.git.ps@pks.im> <cover.1574066413.git.ps@pks.im>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 66.111.4.28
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
X-List-Received-Date: Mon, 18 Nov 2019 08:45:40 -0000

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


