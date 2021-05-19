Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ljEih-0005h4-JD
	for mharc-grub-devel@gnu.org; Wed, 19 May 2021 01:26:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:47922)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jacob@smtp-1.87k.net>)
 id 1ljEig-0005gf-4O
 for grub-devel@gnu.org; Wed, 19 May 2021 01:26:10 -0400
Received: from 162-245.23-133.public.monkeybrains.net ([162.245.23.133]:51774
 helo=smtp-1.87k.net)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jacob@smtp-1.87k.net>)
 id 1ljEie-0008PJ-Pt
 for grub-devel@gnu.org; Wed, 19 May 2021 01:26:09 -0400
Received: by smtp-1.87k.net (Postfix, from userid 501)
 id 39E5D1C7EAE1; Tue, 18 May 2021 22:16:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=87k.net; s=mail;
 t=1621401377; bh=LsZkz4hQNGHSrnWl4rg0yRIhxAkbj4lEVU+pGEdgpEQ=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=MLb6dJ1s3UBTOcjlACLWhdek8+KAaZL3iI1ZulqGSJIKwBPDHTS5GAcNuym5KO8Dw
 o6LnWEpe1S/b+2EQNz86mB9WD8UrHrJIhw6WfSW56qEdzq8kO0ddPgtRk9grzdvnQO
 UyateScwr2+SP1A9LNabGOHNmAa9Z7lmx8SSpFNE=
From: jacob berkman <jacob@87k.net>
To: grub-devel@gnu.org
Cc: jacob berkman <jacob@87k.net>
Subject: [PATCH 2/3] Fix warning about misleading indentation on OpenBSD 6.9
 with -Werror enabled (which is the default).
Date: Tue, 18 May 2021 22:14:14 -0700
Message-Id: <20210519051415.847-3-jacob@87k.net>
X-Mailer: git-send-email 2.30.1 (Apple Git-130)
In-Reply-To: <20210519051415.847-1-jacob@87k.net>
References: <20210519051415.847-1-jacob@87k.net>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: none client-ip=162.245.23.133; envelope-from=jacob@smtp-1.87k.net;
 helo=smtp-1.87k.net
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, RDNS_DYNAMIC=0.982,
 SPF_HELO_NONE=0.001, SPF_NONE=0.001,
 TVD_RCVD_IP=0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Wed, 19 May 2021 05:26:10 -0000

---
 grub-core/lib/LzmaEnc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/lib/LzmaEnc.c b/grub-core/lib/LzmaEnc.c
index 52b331558..4636a9ffe 100644
--- a/grub-core/lib/LzmaEnc.c
+++ b/grub-core/lib/LzmaEnc.c
@@ -1358,7 +1358,7 @@ static UInt32 GetOptimum(CLzmaEnc *p, UInt32 position, UInt32 *backRes)
       if (repIndex == 0)
         startLen = lenTest + 1;
 
-      /* if (_maxMode) */
+      if (True /* _maxMode */)
       {
           UInt32 lenTest2 = lenTest + 1;
           UInt32 limit = lenTest2 + p->numFastBytes;
-- 
2.30.1 (Apple Git-130)


