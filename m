Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mEWcm-0005Ic-Rt
	for mharc-grub-devel@gnu.org; Fri, 13 Aug 2021 08:49:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41304)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1mEWci-0005I2-Du
 for grub-devel@gnu.org; Fri, 13 Aug 2021 08:49:21 -0400
Received: from smtp-relay-canonical-0.canonical.com ([185.125.188.120]:56226)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1mEWcc-0007lq-9i
 for grub-devel@gnu.org; Fri, 13 Aug 2021 08:49:17 -0400
Received: from workstation5.fritz.box
 (ip-88-152-144-157.hsi03.unitymediagroup.de [88.152.144.157])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-canonical-0.canonical.com (Postfix) with ESMTPSA id AF4EC3F092; 
 Fri, 13 Aug 2021 12:49:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1628858951;
 bh=4ndzg1RyryjB8PlYsBOKKLO7nOnqZoe83VIxiSsNItg=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version:Content-Type;
 b=ZJi/Co9439LAa3ZtCNGbI4s8eP0DH4OHuO783wTkqAEzNinMTm/emjuqoiAFXsu7f
 OT5dtFtzBdFEgryfPiIZuzXuwCjaFiArxwL0qBl9qlujWlkGK4e7XlOnCo8T6DuFj9
 SOOtDpvMNPPa7J/KTfg8hRAMpI9P0bkdRSXrOQXCn2ipVoy4BNUUQr5DPe5J453mFi
 AbcMwwEAGICx4igKVjViMW0n1SlzojPGpitUg4ODxrFWBcBO55CRsT5W+jvBqy4q/m
 NuhSTxWuYpWNBlMxyWbqrz4I/QtPI9qDcKZ9viiZW+7ofB4p92Qz9rNPKggW2tgTJg
 tt3Z1qB6czwbA==
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel <grub-devel@gnu.org>, Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Subject: [PATCH 1/1] libgcrypt: avoid -Wempty-body in rijndael do_setkey
Date: Fri, 13 Aug 2021 14:49:10 +0200
Message-Id: <20210813124910.267163-1-heinrich.schuchardt@canonical.com>
X-Mailer: git-send-email 2.30.2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=185.125.188.120;
 envelope-from=heinrich.schuchardt@canonical.com;
 helo=smtp-relay-canonical-0.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 13 Aug 2021 12:49:21 -0000

Avoid a warning

lib/libgcrypt-grub/cipher/rijndael.c:229:9:
warning: suggest braces around empty body in an ‘if’ statement [-Wempty-body]
  229 |         ;
      |         ^

Signed-off-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
---
 grub-core/lib/libgcrypt/cipher/rijndael.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/grub-core/lib/libgcrypt/cipher/rijndael.c b/grub-core/lib/libgcrypt/cipher/rijndael.c
index 559550b50..9d884c9d3 100644
--- a/grub-core/lib/libgcrypt/cipher/rijndael.c
+++ b/grub-core/lib/libgcrypt/cipher/rijndael.c
@@ -227,7 +227,9 @@ do_setkey (RIJNDAEL_context *ctx, const byte *key, const unsigned keylen)
       KC = 4;
 
       if (0)
-        ;
+        {
+          ;
+        }
 #ifdef USE_PADLOCK
       else if ((_gcry_get_hw_features () & HWF_PADLOCK_AES))
         {
-- 
2.30.2


