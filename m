Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iebmq-0007gB-K0
	for mharc-grub-devel@gnu.org; Tue, 10 Dec 2019 04:26:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:60947)
 by lists.gnu.org with esmtp (Exim 4.90_1) (envelope-from <ps@pks.im>)
 id 1iebml-0007Zq-Ff
 for grub-devel@gnu.org; Tue, 10 Dec 2019 04:26:28 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <ps@pks.im>) id 1iebmk-0005lb-BT
 for grub-devel@gnu.org; Tue, 10 Dec 2019 04:26:27 -0500
Received: from wout1-smtp.messagingengine.com ([64.147.123.24]:49299)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <ps@pks.im>) id 1iebmk-0005l8-4P
 for grub-devel@gnu.org; Tue, 10 Dec 2019 04:26:26 -0500
Received: from compute1.internal (compute1.nyi.internal [10.202.2.41])
 by mailout.west.internal (Postfix) with ESMTP id 15BE4C44;
 Tue, 10 Dec 2019 04:26:25 -0500 (EST)
Received: from mailfrontend2 ([10.202.2.163])
 by compute1.internal (MEProxy); Tue, 10 Dec 2019 04:26:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=from
 :to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding; s=fm2; bh=QNq9vci4mJ43/
 dGuNW+BQmtScaOsw9g7YubXPjnKBDQ=; b=qX8Qwd6EakHyxuTY/Wzrjlp0zH4JZ
 BD2t1yywQU4L5wpVHcYMDGL2Ix5MokVRmrkP9xGdwzWnIVZ6ZZmN8kn8+ERdXXB5
 t5/1gchb9q66uU5bLgn3/K1bAz4wHOdyScaQZbI7SqdFPGvU+NzbZmspeaLLkH6l
 hMakVSHwyHV1G1fbCzKOaLEQaliUzS2BagI8LpGrWaijI68VSN9l6BXGWODQfNgX
 v+L6/bqM9z2G5/zw44hxoH/uPCZrPUTZNb7vT7duXXP9QCIVt6kvSfB81yLC1mEe
 anfG2c/e8yJvWGp3oQaJy+MRL71+HKuT7xDXj7iXxPLpglhRY6VuAACLw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-transfer-encoding:date:from
 :in-reply-to:message-id:mime-version:references:subject:to
 :x-me-proxy:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
 fm1; bh=QNq9vci4mJ43/dGuNW+BQmtScaOsw9g7YubXPjnKBDQ=; b=dyPyZhk2
 Er1XzBBWiyYamcW+ibhxQgyJHg6gotn5ECsvZfl4rAN4JlEjU0HFq64OZEZcB4K6
 0iApZctzoftqHPXkosWHpPfvMmJKY4WrmZ34T0m8ZWnLuy/WBbgwR8kNgr6JwfBT
 XciRg6CTygLNb0u9HIYwAUAhnMWoWvaL0KdjgzSyrjShx1soUIxEEUNQortrSlrI
 nB+ulWUdj8TiGn9kGfaeDnGn1HDVh2N6HejQhIcyp3WIbrxDJ0QZw1+7/WSFwLg1
 UcaqfdGjtKZ9aLhV3M6YrKDCFJcKznTWJhE3c8eoS8TVaUO4rGFHYRcT75t2lxi7
 3noNbx58CEcnyQ==
X-ME-Sender: <xms:wGTvXbobQbdX7iWmWFjTrTeDA4ddJ2t74a-qzwS-UGf8FsYB_-y2XQ>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedufedrudelfedgtdegucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhephffvufffkffojghfggfgsedtkeertdertddtnecuhfhrohhmpefrrghtrhhi
 tghkucfuthgvihhnhhgrrhguthcuoehpshesphhkshdrihhmqeenucfkphepkeelrdduvd
 drudeftddrvddtfeenucfrrghrrghmpehmrghilhhfrhhomhepphhssehpkhhsrdhimhen
 ucevlhhushhtvghrufhiiigvpedv
X-ME-Proxy: <xmx:wGTvXZ7fPgJzxX9BIjEgServ-bwvIPIYOA9G1cZyt9skLTZKAIN9fA>
 <xmx:wGTvXTMXAF2To5R4v4A6Sqb7dOJAYhTysbYOhr6N6mmBl5_k2-nX_Q>
 <xmx:wGTvXTO85FnEQcyn9zuGw4Vy2h47Q2uY3G8UBoz7wgh9GsJT-U2kpw>
 <xmx:wGTvXU7ccpr-2Fv4rUMnJWJvpq68lH3e5KOSx-y7tFwO31Phbep2wg>
Received: from vm-mail (x590c82cb.dyn.telefonica.de [89.12.130.203])
 by mail.messagingengine.com (Postfix) with ESMTPA id E1A8030600BD;
 Tue, 10 Dec 2019 04:26:23 -0500 (EST)
Received: from localhost (<unknown> [10.192.0.12])
 by vm-mail (OpenSMTPD) with ESMTPSA id 16afd4d6
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Tue, 10 Dec 2019 09:26:21 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Patrick Steinhardt <ps@pks.im>, Max Tottenham <mtottenh@akamai.com>,
 Daniel Kiper <dkiper@net-space.pl>, Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v6 4/6] afsplitter: Move into its own module
Date: Tue, 10 Dec 2019 10:26:19 +0100
Message-Id: <be08593131e3c3f168d7319053b089df8e4546b1.1575969933.git.ps@pks.im>
X-Mailer: git-send-email 2.24.0
In-Reply-To: <cover.1575969933.git.ps@pks.im>
References: <cover.1572717208.git.ps@pks.im> <cover.1575969933.git.ps@pks.im>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 64.147.123.24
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
X-List-Received-Date: Tue, 10 Dec 2019 09:26:28 -0000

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


