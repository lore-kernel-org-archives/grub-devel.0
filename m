Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nozNE-0004YU-5F
	for mharc-grub-devel@gnu.org; Wed, 11 May 2022 23:20:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39512)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nozN8-0004Tp-Vm
 for grub-devel@gnu.org; Wed, 11 May 2022 23:20:18 -0400
Received: from mail-vk1-xa2a.google.com ([2607:f8b0:4864:20::a2a]:36692)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nozN5-00038y-Ji
 for grub-devel@gnu.org; Wed, 11 May 2022 23:20:14 -0400
Received: by mail-vk1-xa2a.google.com with SMTP id h144so2065353vkh.3
 for <grub-devel@gnu.org>; Wed, 11 May 2022 20:20:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=AybMpvfeoLnsp3ByVUFMwVQJUU9851OBv2m55HVOZ2U=;
 b=Ym0YNSCF25AdavHRuW3aB/3aUZWJfG9tqCiStg493HGHgBeP+LZ5TATn4Y5b9uQM42
 UxkmipGbs3mIobBI5nrZrh8B7ZMC1rPK47zk3ZCzdL/hJ0QRqXNom1N3xLzSGGsuLciw
 i97QURvEyVAWfzuRSCV1T7vjBUXHQYdNcZnIOqonQX0guC3TiOtzvYEnzTEtC2RyBxme
 D+aek44EjF19H3JZqfmmY4fb3SVaOxn8+7OZB1o3GbTNEfdrnN5hafHnj4bRwT95CUhQ
 4Lu3KUytCxz1cu0HH5qxaQhiubAMvtElLDfQvnKowdQ0msTKuYju0JQz2YonidJcus67
 xcWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=AybMpvfeoLnsp3ByVUFMwVQJUU9851OBv2m55HVOZ2U=;
 b=TQ2Sp7yC1wJkNFOJBwvxJKjTPre/W7dqJm9yVCKOgOy4YhluCWJ9LFhwOQ4DhJJfGk
 N7uoGy3JDnjNTmtT1mDcEg3kWxt3NK6vjz6mKanSwvtuvEEYf8UNFK0glUlz04ZHiJf5
 YI5O3CC/YNaL9xVPsx4h7/SD5HRn+iJ2V2dIlalBX1ZW0SqqlBQPwa7pdU0BkYYXIvHP
 kkDF05A4eY8e3VwuQ1O734+NsddGXNUm0cDV8S3xav20iLIISRZ5x+EH1Vtc0s40AwDW
 gCTGkqt1bp4jhTtk/e8GOUlR8QMRrRD8BH2e1GuiaVDH0bZE2K59iAk/dHIQUch3782w
 0hPw==
X-Gm-Message-State: AOAM5335pfcriX7OEG1apKdV1Y/L/Rp1q73a285Iu0elY6ynU/5eLVv6
 UiJeCR5uDFjPc8yXETXtYMxaMp8DmhLVYhfo
X-Google-Smtp-Source: ABdhPJyo9Fiz3wgwdaE2f9VqhPERdv6E27aE1QIZ7C4iQySbWwVEGsKl2C3ONNl5gQYs7Ob3gZzaQQ==
X-Received: by 2002:a05:6122:737:b0:34d:549f:6a4a with SMTP id
 55-20020a056122073700b0034d549f6a4amr15119889vki.8.1652325610297; 
 Wed, 11 May 2022 20:20:10 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 j3-20020ab06ca3000000b00362c5d5a021sm609804uaa.32.2022.05.11.20.20.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 11 May 2022 20:20:09 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 4/4] util/probe.c: Remove unused header includes
Date: Wed, 11 May 2022 22:19:47 -0500
Message-Id: <b60360de1955d99002aaeeb4220284497581f378.1652325160.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1652325160.git.development@efficientek.com>
References: <cover.1652325160.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::a2a;
 envelope-from=development@efficientek.com; helo=mail-vk1-xa2a.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 12 May 2022 03:20:19 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 util/probe.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/util/probe.c b/util/probe.c
index 05a6d1462..81d91cf59 100644
--- a/util/probe.c
+++ b/util/probe.c
@@ -36,8 +36,6 @@
 #include <grub/i18n.h>
 #include <grub/emu/misc.h>
 #include <grub/util/ofpath.h>
-#include <grub/crypto.h>
-#include <grub/cryptodisk.h>
 
 #include <string.h>
 
-- 
2.34.1


