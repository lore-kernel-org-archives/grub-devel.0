Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j4q7w-00020P-5w
	for mharc-grub-devel@gnu.org; Thu, 20 Feb 2020 13:00:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:45747)
 by lists.gnu.org with esmtp (Exim 4.90_1) (envelope-from <ps@pks.im>)
 id 1j4q7r-0001td-Ru
 for grub-devel@gnu.org; Thu, 20 Feb 2020 13:00:40 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <ps@pks.im>) id 1j4q7q-0007ED-UR
 for grub-devel@gnu.org; Thu, 20 Feb 2020 13:00:39 -0500
Received: from wout3-smtp.messagingengine.com ([64.147.123.19]:44331)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <ps@pks.im>) id 1j4q7q-0007DN-M6
 for grub-devel@gnu.org; Thu, 20 Feb 2020 13:00:38 -0500
Received: from compute1.internal (compute1.nyi.internal [10.202.2.41])
 by mailout.west.internal (Postfix) with ESMTP id 645A85D6;
 Thu, 20 Feb 2020 13:00:37 -0500 (EST)
Received: from mailfrontend1 ([10.202.2.162])
 by compute1.internal (MEProxy); Thu, 20 Feb 2020 13:00:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=from
 :to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding; s=fm3; bh=mQBzTz0setAuJ
 9zzaya11a7zVpNd6m+FHEm6aydpLBo=; b=DWlq/v8Yp77nQ+MpnCytq+TfQtKmZ
 irgBfVmnCqflL1h5+wd6I3vc9j5d2wSPAAL+2Wa0qIy/pdpkd/gdkqi5FXX3qt0N
 gPvbehaJGoKrppOh/91T7pKgCGREF/6QuBm02x/ofJRXZOxfXYeMhFoHlnPhVndJ
 yBPQz6vYSPmjl/M7whWXPcdX1vpbmQNwr+O1ZW2Xyq7jakYHwbbN0MjLjepK3hLf
 DDXtPmYPlNErozM4l7V4rbOnH7Od6SBlIAnUVPAUCQ+XHKOQ77cf1Khhldvv5kbl
 QvjPwNyj7f1IhqDhvK9feUIJaab/pniyL4C8MjoUhIE7Fbql7QHcIfRZQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-transfer-encoding:date:from
 :in-reply-to:message-id:mime-version:references:subject:to
 :x-me-proxy:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
 fm2; bh=mQBzTz0setAuJ9zzaya11a7zVpNd6m+FHEm6aydpLBo=; b=XRJt6nRO
 WR1JkEs2KK1xdsLnnelJo2Y1TUon0qoEbFsMxR1EKB6iSsB5TpLXUoZqSWu0/4nk
 P45MHHspVRqsBaa+X/BgYfxs3VJQGMTLG8abOUJawsd8D0IYYMkP/nz/cIRZr0pa
 y3Pqdjah8RLPBv9hxa7CD/OHkZFsiETvYth3/LtKKb8DY7DCfu09AVHuIcicaI02
 CsBKeMUeVpWwbKclH9/FlwaCLMxo7dLiXnKbIUfcahzJRsdo16+qcSLe/It47qK/
 5gxBWjO8yUicjaxhVH0tlPBC14hlvTBsHyy/pGq7ITOx194rlRUVuEbBmb/PnSFK
 TVWW5bFEgjwi8Q==
X-ME-Sender: <xms:RclOXgoJB1_tAhzRCnJReJ6tR2xVbE-3Ytc6Llm-lImwtCs7PoKMrQ>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedugedrkedvgddutdelucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhephffvufffkffojghfggfgsedtkeertdertddtnecuhfhrohhmpefrrghtrhhi
 tghkucfuthgvihhnhhgrrhguthcuoehpshesphhkshdrihhmqeenucfkphepjeekrdehhe
 drvddvrddujeenucevlhhushhtvghrufhiiigvpeefnecurfgrrhgrmhepmhgrihhlfhhr
 ohhmpehpshesphhkshdrihhm
X-ME-Proxy: <xmx:RclOXlfhHBvc_Hm34LqkOmaGu0-5gNC2zdv8daAHXrBDURowwnBgAA>
 <xmx:RclOXv6W5xgGeaZXlGO15MVsijIkfBg-N3vCGz6WCXti1GHTDpvzng>
 <xmx:RclOXu_wxSG3pL8WmvZAtTTrS3627PaVVUYk85iGF2y1yXxZiBv4Lw>
 <xmx:RclOXiGVcUlUg5YhpTkb84dyrtzPeZSHQqGjJG2y6N0-W7Ke-mn2Cw>
Received: from vm-mail (x4e371611.dyn.telefonica.de [78.55.22.17])
 by mail.messagingengine.com (Postfix) with ESMTPA id E28503280063;
 Thu, 20 Feb 2020 13:00:35 -0500 (EST)
Received: from localhost (ncase [10.192.0.11])
 by vm-mail (OpenSMTPD) with ESMTPSA id 1a9e3251
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Thu, 20 Feb 2020 18:00:31 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Patrick Steinhardt <ps@pks.im>, Daniel Kiper <daniel.kiper@oracle.com>,
 gmazyland@gmail.com, leif@nuviainc.com, agraf@csgraf.de, pjones@redhat.com,
 mjg59@google.com, phcoder@gmail.com
Subject: [PATCH v2 4/6] luks2: Add missing newline to debug message
Date: Thu, 20 Feb 2020 19:00:52 +0100
Message-Id: <af3f85665fd83cd366c0fb1797f88b24aef6fcec.1582221462.git.ps@pks.im>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1582221462.git.ps@pks.im>
References: <cover.1580998938.git.ps@pks.im> <cover.1582221462.git.ps@pks.im>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 64.147.123.19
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
X-List-Received-Date: Thu, 20 Feb 2020 18:00:40 -0000

The debug message printed when decryption with a keyslot fails is
missing its trailing newline. Add it to avoid mangling it with
subsequent output.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/disk/luks2.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
index 49ee9c862..65c4f0aac 100644
--- a/grub-core/disk/luks2.c
+++ b/grub-core/disk/luks2.c
@@ -610,7 +610,7 @@ luks2_recover_key (grub_disk_t disk,
 			       (const grub_uint8_t *) passphrase, grub_strlen (passphrase));
       if (ret)
 	{
-	  grub_dprintf ("luks2", "Decryption with keyslot %"PRIuGRUB_SIZE" failed", i);
+	  grub_dprintf ("luks2", "Decryption with keyslot %"PRIuGRUB_SIZE" failed\n", i);
 	  continue;
 	}
 
-- 
2.25.1


