Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iaaFl-0000W6-TD
	for mharc-grub-devel@gnu.org; Fri, 29 Nov 2019 01:59:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:53710)
 by lists.gnu.org with esmtp (Exim 4.90_1) (envelope-from <ps@pks.im>)
 id 1iaaFi-0000Vk-8v
 for grub-devel@gnu.org; Fri, 29 Nov 2019 01:59:44 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <ps@pks.im>) id 1iaa8G-0007sW-NY
 for grub-devel@gnu.org; Fri, 29 Nov 2019 01:52:03 -0500
Received: from out4-smtp.messagingengine.com ([66.111.4.28]:46505)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <ps@pks.im>) id 1iaa8F-0007ew-4j
 for grub-devel@gnu.org; Fri, 29 Nov 2019 01:52:00 -0500
Received: from compute1.internal (compute1.nyi.internal [10.202.2.41])
 by mailout.nyi.internal (Postfix) with ESMTP id 8A7D022800;
 Fri, 29 Nov 2019 01:51:56 -0500 (EST)
Received: from mailfrontend1 ([10.202.2.162])
 by compute1.internal (MEProxy); Fri, 29 Nov 2019 01:51:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=from
 :to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding; s=fm2; bh=QNq9vci4mJ43/
 dGuNW+BQmtScaOsw9g7YubXPjnKBDQ=; b=R1+UPHY2wtY3NI7crBLeSmLqCPCsA
 pmLhVvdRtujnZXL6dRk8P292CiQ/uEbUzcCdKqOCQsBZ2twQwG+pFYfwUT28DgfZ
 X/bqvq8fYLbC/zkpQhMJg+aQUxOHuGMef7q9Goisjg+qCxd1DwERGDGAGqBLSfz1
 eEQQ5ay+snq/6o7v63a18VkS2QBzccj8eV1cgvqmWf3Eqld55e2a5JoVYsu7ZN1R
 XKHEZ02HFMQli7iGKuhV43KvevvoRsJ60fA0StT4+wktzgMP7BOsSuRXN8KW+qeO
 +8f8w2VhUHyrAeuFwmF3/z9Ldvhl6XP9qKg6/PuRjWqn/CIy0hDz9IiRg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-transfer-encoding:date:from
 :in-reply-to:message-id:mime-version:references:subject:to
 :x-me-proxy:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
 fm1; bh=QNq9vci4mJ43/dGuNW+BQmtScaOsw9g7YubXPjnKBDQ=; b=G6yXdyG6
 KJ5vOYRCcX0OyWT3J1MzLmEQSWNcJR+kXwu3jQ7X8UZKZKibssRskTMGvJ4B8bq9
 WAciWoeCURCiKcg8o78QL9QcLzdMNuUeTe4xW3v4UGZVxYKam1xPu/0UApEfbOv/
 3yKiRZuYdkhTa8uSLD3oD6kjI9r2nuu4QVBTXZug5xXE6lLitrgolzBvQcBDrk9C
 /6woptJNUbgr7w+/XCNd7Qetw4A/SMPxYDY/L0Lnxd33gQ8uepkaL4BwyTncnlGn
 prpDctWkdj3VOtWV/JVPZfJ1eBjP3hRcSk93LCuzAVwb1Qy3rTOU9tEo9Hk40SRl
 Kik0Ok30Tb/Dow==
X-ME-Sender: <xms:DMDgXYqE5vSLw2mvpwLxAaok2A1usNmUwAqFMEj39kyE1zcwDfH-tQ>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedufedrudeikedguddttdcutefuodetggdotefrod
 ftvfcurfhrohhfihhlvgemucfhrghsthforghilhdpqfgfvfdpuffrtefokffrpgfnqfgh
 necuuegrihhlohhuthemuceftddtnecusecvtfgvtghiphhivghnthhsucdlqddutddtmd
 enucfjughrpefhvffufffkofgjfhgggfestdekredtredttdenucfhrhhomheprfgrthhr
 ihgtkhcuufhtvghinhhhrghrughtuceophhssehpkhhsrdhimheqnecukfhppeejkedrhe
 ehrddvvdehrddvfeehnecurfgrrhgrmhepmhgrihhlfhhrohhmpehpshesphhkshdrihhm
 necuvehluhhsthgvrhfuihiivgeptd
X-ME-Proxy: <xmx:DMDgXfEAEYI2F0-dXjuhzwgBa4W0S3wnFJpzum5UoHoGeAVTJ9qLpg>
 <xmx:DMDgXUEvFF_AWzEpT1CTNMeZWOk1fPx4oWxex6YG-j0qXqqsbKZijA>
 <xmx:DMDgXWL0C-PV5g6VKGH0l_-9GVIwspbor_c8FmlZkyVxGGt_YaRxVQ>
 <xmx:DMDgXf0zMwkL7L55BaDal5TuacSGSp3tMgv9ajTuyCa7XK_KP0zxuw>
Received: from NSJAIL (x4e37e1eb.dyn.telefonica.de [78.55.225.235])
 by mail.messagingengine.com (Postfix) with ESMTPA id 8384380059;
 Fri, 29 Nov 2019 01:51:55 -0500 (EST)
Received: from localhost (<unknown> [10.192.0.11])
 by NSJAIL (OpenSMTPD) with ESMTPSA id 9e3230c3
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Fri, 29 Nov 2019 06:51:52 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Patrick Steinhardt <ps@pks.im>, Max Tottenham <mtottenh@akamai.com>,
 Daniel Kiper <dkiper@net-space.pl>, Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v5 4/6] afsplitter: Move into its own module
Date: Fri, 29 Nov 2019 07:51:48 +0100
Message-Id: <11cf3594a36e3ec3355e9b3bdf3b78d55453bc78.1575010112.git.ps@pks.im>
X-Mailer: git-send-email 2.24.0
In-Reply-To: <cover.1575010112.git.ps@pks.im>
References: <cover.1572717208.git.ps@pks.im> <cover.1575010112.git.ps@pks.im>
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
X-List-Received-Date: Fri, 29 Nov 2019 06:59:44 -0000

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


