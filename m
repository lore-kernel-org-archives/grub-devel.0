Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1izi7a-0005T3-Mt
	for mharc-grub-devel@gnu.org; Thu, 06 Feb 2020 09:27:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:54301)
 by lists.gnu.org with esmtp (Exim 4.90_1) (envelope-from <ps@pks.im>)
 id 1izi7Y-0005RO-2e
 for grub-devel@gnu.org; Thu, 06 Feb 2020 09:27:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <ps@pks.im>) id 1izi7W-0000kQ-Uw
 for grub-devel@gnu.org; Thu, 06 Feb 2020 09:27:07 -0500
Received: from out1-smtp.messagingengine.com ([66.111.4.25]:55815)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <ps@pks.im>) id 1izi7W-0000al-PD
 for grub-devel@gnu.org; Thu, 06 Feb 2020 09:27:06 -0500
Received: from compute1.internal (compute1.nyi.internal [10.202.2.41])
 by mailout.nyi.internal (Postfix) with ESMTP id 7FDED221B9;
 Thu,  6 Feb 2020 09:27:05 -0500 (EST)
Received: from mailfrontend1 ([10.202.2.162])
 by compute1.internal (MEProxy); Thu, 06 Feb 2020 09:27:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=from
 :to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding; s=fm3; bh=0Gh4QnzcRbcJx
 CwFT63A56GB522LJe9pSLwKXa2LnZA=; b=odPVxVez4iqu0V3Col933//eeC/S0
 hjkA6soABXMELX7gsjoRWJydgxeMMYvv7qFpSBxK4l8Vbi74n9Eet436XHXV7uM3
 t8C789FvE1KppOFF8Hn2F9PVxgFstHGH41yXrEl+xKfPF/mm6esDxzKJ/TR8fwL+
 xwklJKlTupvGShg+TSbz61iWmwn90TdLDwjqy26eIGRyqWMIxl9wHyty7yBSFMPb
 QLFtWZOenEnzDNmWvToNuUmpS6nnpCNz+c08QBtqfaj2vObYn88oD++gR3/eU1yH
 lPPLejDW1znq/FFgGw2O0qoxBjLktbhG1YpQUj2xoz+ZVGa/GUqT9/OrA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-transfer-encoding:date:from
 :in-reply-to:message-id:mime-version:references:subject:to
 :x-me-proxy:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
 fm2; bh=0Gh4QnzcRbcJxCwFT63A56GB522LJe9pSLwKXa2LnZA=; b=es6VVQSj
 u7OidsyX5jsZVlBDs155QfTBPUbH+VqcYOYHatvNV0Ld+ug1NLgDM4HoQx7ZXn7C
 OzijJ+Tpg8h1htHJTihWrjJ7PPxtpwv4rg26nIVE8uI+Ug5NGjCrdMGrSIhH2k0E
 soXd/p2wuqc9Et9F0BwsqyBqSoGHr/Ze2UgrX+V08zdGNUBld1PDAxrgNQPt44B0
 S5KaqaY4jHVqB/6EJSktlt0M/qpi7LdgbVFR9p1WMrCfbJXXGj+/ZSPPNJk1oD79
 kY6J59G+VesxS3wEG+xMzSmbcjPXPQJXiA73RxoN4bKNUFY3SAPyzgHSTMo5Qvg6
 W7sTnGOaiefT9w==
X-ME-Sender: <xms:OSI8XtYmDKbVaf7L2JryyDeBrssXQHrO3tHptUepDFWypa9_MG6QzQ>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedugedrheefgdeigecutefuodetggdotefrodftvf
 curfhrohhfihhlvgemucfhrghsthforghilhdpqfgfvfdpuffrtefokffrpgfnqfghnecu
 uegrihhlohhuthemuceftddtnecusecvtfgvtghiphhivghnthhsucdlqddutddtmdenuc
 fjughrpefhvffufffkofgjfhgggfestdekredtredttdenucfhrhhomheprfgrthhrihgt
 khcuufhtvghinhhhrghrughtuceophhssehpkhhsrdhimheqnecukfhppeejjedrudekfe
 drudekfedruddvnecuvehluhhsthgvrhfuihiivgeptdenucfrrghrrghmpehmrghilhhf
 rhhomhepphhssehpkhhsrdhimh
X-ME-Proxy: <xmx:OSI8XtfiyiT9eanv9ZQ1xA-q27Str7oBLJj1drKuL7Q4T30XB8RMAw>
 <xmx:OSI8Xi7WBHVcH-CYgKrc0KsA0p4ldoYn9nKdh_G2_EwlEsfIYxuwPQ>
 <xmx:OSI8XouVkuQp_Vx1FYi52kcaHmQazhwOzEwQdCfwVhY_T245tzvv5w>
 <xmx:OSI8XjQVZvKQ-be4PfefeZAaiebMGjWg4pYduLn8r482LA-hZzspLg>
Received: from vm-mail (x4db7b70c.dyn.telefonica.de [77.183.183.12])
 by mail.messagingengine.com (Postfix) with ESMTPA id E53D53280065;
 Thu,  6 Feb 2020 09:27:04 -0500 (EST)
Received: from localhost (<unknown> [10.192.0.11])
 by vm-mail (OpenSMTPD) with ESMTPSA id fd4681a2
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Thu, 6 Feb 2020 14:27:01 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Patrick Steinhardt <ps@pks.im>,
	Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH 3/5] disk: luks2: Add missing newline to debug message
Date: Thu,  6 Feb 2020 15:27:31 +0100
Message-Id: <c17cd219785e947bdc9010a546d2aaf58b553f10.1580998938.git.ps@pks.im>
X-Mailer: git-send-email 2.25.0
In-Reply-To: <cover.1580998938.git.ps@pks.im>
References: <cover.1580998938.git.ps@pks.im>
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
X-List-Received-Date: Thu, 06 Feb 2020 14:27:09 -0000

The debug message printed when decryption with a keyslot fails is
missing its trailing newline. Add it to avoid mangling it with
subsequent output.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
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
2.25.0


