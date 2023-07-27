Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qOy6y-0002dV-Oz
	for mharc-grub-devel@gnu.org; Thu, 27 Jul 2023 06:20:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1qOy6x-0002dJ-10
 for grub-devel@gnu.org; Thu, 27 Jul 2023 06:20:47 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1qOy6v-0001vw-DI
 for grub-devel@gnu.org; Thu, 27 Jul 2023 06:20:46 -0400
Received: from mail-lj1-f197.google.com (mail-lj1-f197.google.com
 [209.85.208.197])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id CBC17413C3
 for <grub-devel@gnu.org>; Thu, 27 Jul 2023 10:20:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1690453241;
 bh=p+R408hLGgY4q4hXQug9dCvWikUHhj6nomiqzY7qfys=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
 b=NKqipP6TqzV7ojG/Xp6ZXh6KA5hZYhBCbLrghBmTuW1cTDszMiOsfljrUaI7C+psA
 Wz+Oc0qa+3hPqNpi7H4z0aUBNV2LKOGnV4tOw+7QzDUqptOQUt5z9k1hoMngAO17hE
 h/a1OdQRcCFGCWxy2/DBvUTMZ4/1qqmVzob1LjAdz+F13bluHVnjAsuRKgzVjGrHRI
 kknrkVBppyst3hsgisxa3ZtjLn2yaprMIbVWWLms07Btb2wgZh6C/+SloujvIZ2Aet
 aRN80Gs+t4yP+1xlXHgkXF4qdGU35L3Vfe7mlEJu8z3xD82Po6Lkq47XhYSBsBf7d/
 LQ/PGhZcE8/QQ==
Received: by mail-lj1-f197.google.com with SMTP id
 38308e7fff4ca-2b934194964so7819631fa.1
 for <grub-devel@gnu.org>; Thu, 27 Jul 2023 03:20:40 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1690453239; x=1691058039;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=p+R408hLGgY4q4hXQug9dCvWikUHhj6nomiqzY7qfys=;
 b=NUbZ2Y7QnN0EtZLE6ebVSbT2+naGjmGX4pps7G4pyOq8Z98WJ7PSMfmVtdSdZ2iBkI
 /9Af51YUFEFPCdFrOsMuvix3bNiJzX6sNoV1+IfsC4qTph0KVE7EAynypWSF7p/OakKI
 EPGgWdMIfx61CXKH7v6CZ366whmd4l2/QMVOU2GdN2SK1JJGxmWJ48ys6QnZpr2WYuc6
 dWm/TKj2Bwop1vwBmXjIiKzRElRd6aJ0U2si9T4lAoiBAt0eHRYHWsfx9sxOv0OXgEVH
 TsFeTSAxdGU+q+UiZ4ew6B0WekulVI54mlmJlGxLfKrJRtMiNFWsozvqcnMBmKvhuOlM
 znYA==
X-Gm-Message-State: ABy/qLYC8Al0KGMQW40aZyTrcVPwbozGUAv0u6uwdQkFrmwX8og5aQeY
 g3XZr3xTLGK02pem2C/Awc2rc8gv2skUWZf9MQyEIiSpnSSYmWYu+3m5UVOhCyBGn5pqv4Cam+w
 UcI0mHT5SuxHQvTYTTx/TiAJW7AK25MtKuHcuBXY=
X-Received: by 2002:ac2:4c39:0:b0:4f9:6528:fb15 with SMTP id
 u25-20020ac24c39000000b004f96528fb15mr1375480lfq.12.1690453239376; 
 Thu, 27 Jul 2023 03:20:39 -0700 (PDT)
X-Google-Smtp-Source: APBJJlG9GP/BMfCbdU1m9aJrxbNY+hZjNKQOOZPGJn2qbEGSm/fPKXmAbjlM726MzTTjcMd5D1n0gQ==
X-Received: by 2002:ac2:4c39:0:b0:4f9:6528:fb15 with SMTP id
 u25-20020ac24c39000000b004f96528fb15mr1375469lfq.12.1690453239090; 
 Thu, 27 Jul 2023 03:20:39 -0700 (PDT)
Received: from jak-t14-g3.. ([2a02:908:2812:7d20:3f5a:79f3:6167:934b])
 by smtp.gmail.com with ESMTPSA id
 d15-20020aa7c1cf000000b005226f9d6055sm467045edp.61.2023.07.27.03.20.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 27 Jul 2023 03:20:38 -0700 (PDT)
From: Julian Andres Klode <julian.klode@canonical.com>
To: grub-devel@gnu.org
Cc: Julian Andres Klode <julian.klode@canonical.com>,
 Oliver Steffen <osteffen@redhat.com>
Subject: [PATCH] util/grub.d/25_bli.in: Change shebang from /usr/bin/sh to
 /bin/sh
Date: Thu, 27 Jul 2023 12:20:23 +0200
Message-Id: <20230727102023.1652796-1-julian.klode@canonical.com>
X-Mailer: git-send-email 2.40.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=julian.klode@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Thu, 27 Jul 2023 10:20:47 -0000

This fixes an error reported by Debian's lintian program.

Cc: Oliver Steffen <osteffen@redhat.com>
Signed-off-by: Julian Andres Klode <julian.klode@canonical.com>
---
 util/grub.d/25_bli.in | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/util/grub.d/25_bli.in b/util/grub.d/25_bli.in
index 6e4538716..c54f0dea0 100644
--- a/util/grub.d/25_bli.in
+++ b/util/grub.d/25_bli.in
@@ -1,4 +1,4 @@
-#!/usr/bin/sh
+#!/bin/sh
 set -e
 
 # grub-mkconfig helper script.
-- 
2.40.1


