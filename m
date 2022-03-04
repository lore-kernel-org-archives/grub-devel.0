Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nQ1eE-0001hF-50
	for mharc-grub-devel@gnu.org; Fri, 04 Mar 2022 01:42:43 -0500
Received: from eggs.gnu.org ([209.51.188.92]:51922)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ehaouas@noos.fr>) id 1nQ1eC-0001gB-1G
 for grub-devel@gnu.org; Fri, 04 Mar 2022 01:42:40 -0500
Received: from smtp26.services.sfr.fr ([93.17.128.192]:25586)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ehaouas@noos.fr>) id 1nQ1eA-0005PM-IM
 for grub-devel@gnu.org; Fri, 04 Mar 2022 01:42:39 -0500
X-mail-filterd: {"version":"1.3.4", "queueID":"4K8yvx036Qz1LQKdD",
 "contextId":"18a39ca9-5b08-43da-90cf-719ec7000b5c"}
Received: from debian.numericable.fr (89-156-196-228.rev.numericable.fr
 [89.156.196.228])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by msfrf2606.sfr.fr (SMTP Server) with ESMTPS id 4K8yvx036Qz1LQKdD;
 Fri,  4 Mar 2022 07:42:37 +0100 (CET)
X-mail-filterd: {"version":"1.3.4", "queueID":"4K8yvw6LhWz1LQKcv",
 "contextId":"8b5eaeef-9c03-4acc-ba8a-2c6e79d819dc"}
X-sfr-mailing: LEGIT
X-sfr-spamrating: 40
X-sfr-spam: not-spam
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=noos.fr; s=202006;
 t=1646376156; h=From:To:Cc:Subject:Date:In-Reply-To:References; bh=AspkHiLWsQ
 Gjc2wS/4YcbBFy7Efvk8k1jpD2qsIIqS8=; b=e4+oGzTXZu1IkwX+NqENmeT0tOLcGTu447eY/2
 GuguRgJ8my4Ek1/HPkRMrGoXrX4R5/x6x3qaEY/sZi/z+ThvGjfhHeBntn3IW3+xnID68M2cSXbA
 pfrt2sSzVutetb/KvdHpBb926btBsEHik1rRMualWn0Y20oROLmkxpmpdGF3VRyEkZr4JmMm6Job
 nN+b5i9yLEwvwNcF6+WHVEdWz0EX3CKrqYBNgtPGbYnboXvn2AnLtKx2jY17iAqVslXDX+6ouXX/
 ORPJokgh1b4JxJ99qetQCFBguFaE+TYltqWbqk/SjTUrRjfQTIfmvoRME75j7M1p1RQ+FQon+RvA
 ==
Received: from debian.numericable.fr (89-156-196-228.rev.numericable.fr
 [89.156.196.228])
 by msfrf2606.sfr.fr (SMTP Server) with ESMTP id 4K8yvw6LhWz1LQKcv;
 Fri,  4 Mar 2022 07:42:36 +0100 (CET)
Received: from debian.numericable.fr (89-156-196-228.rev.numericable.fr
 [89.156.196.228])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 (Authenticated sender: ehaouas@noos.fr)
 by msfrf2606.sfr.fr (SMTP Server) with ESMTPSA;
 Fri,  4 Mar 2022 07:42:36 +0100 (CET)
Authentication-Results: sfr.fr; auth=pass (LOGIN) smtp.auth=ehaouas@noos.fr
From: Elyes Haouas <ehaouas@noos.fr>
To: grub-devel@gnu.org
Cc: Elyes Haouas <ehaouas@noos.fr>
Subject: [PATCH 04/21] font: Remove trailing whitespaces
Date: Fri,  4 Mar 2022 07:41:58 +0100
Message-Id: <20220304064215.2474-4-ehaouas@noos.fr>
X-Mailer: git-send-email 2.35.1
In-Reply-To: <20220304064215.2474-1-ehaouas@noos.fr>
References: <20220304064215.2474-1-ehaouas@noos.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=93.17.128.192; envelope-from=ehaouas@noos.fr;
 helo=smtp26.services.sfr.fr
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 04 Mar 2022 06:42:40 -0000

Signed-off-by: Elyes Haouas <ehaouas@noos.fr>
---
 grub-core/font/font.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/font/font.c b/grub-core/font/font.c
index d09bb38d8..42189c325 100644
--- a/grub-core/font/font.c
+++ b/grub-core/font/font.c
@@ -936,7 +936,7 @@ grub_font_get_height (grub_font_t font)
 }
 
 /* Get the glyph for FONT corresponding to the Unicode code point CODE.
-   Returns the ASCII glyph for the code if no other fonts are available. 
+   Returns the ASCII glyph for the code if no other fonts are available.
    The glyphs are cached once loaded.  */
 struct grub_font_glyph *
 grub_font_get_glyph (grub_font_t font, grub_uint32_t code)
-- 
2.35.1


