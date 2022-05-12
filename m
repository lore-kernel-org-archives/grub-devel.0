Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nozNG-0004fO-BJ
	for mharc-grub-devel@gnu.org; Wed, 11 May 2022 23:20:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39464)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nozN7-0004Td-Nu
 for grub-devel@gnu.org; Wed, 11 May 2022 23:20:14 -0400
Received: from mail-vs1-xe30.google.com ([2607:f8b0:4864:20::e30]:42862)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nozN3-00038c-UJ
 for grub-devel@gnu.org; Wed, 11 May 2022 23:20:13 -0400
Received: by mail-vs1-xe30.google.com with SMTP id i186so3883127vsc.9
 for <grub-devel@gnu.org>; Wed, 11 May 2022 20:20:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=4Efci7Cl8aN2HI7RQL8nk+WTgDkiq5N0b5ww+HA2wKY=;
 b=n7IgjMeOh9tBWP0aKIzA1/HYNmMI/Lp0G8870SiLzAlDm+W0+nvmBIlj8okA6C7CHz
 cWg6WJWNIITf2z4M3wajGPixlWtl09kAn9S8grgjFjGqDYtBHdFTGCzzNQAxSg1Mcf8K
 MtbKaTQ+9pK+7BqAJ7XEDngcIy0wmTSsAeak7CgbvjwuIevA4K58P4xI18tBvfUu1F+q
 rf03AlKEYnUkgaMfmfy3zls/cZuIhI3dIUAyCcMf/owBsmCc7wCVKJZxUibOGZ/uwGPa
 d+6COvxLoqdJqMBGfEZtR5fB7Kr1VBsIWy8X5I6d9gHM1n2mXJS+Lh7GlmQ8ebXPKxpd
 Wetw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=4Efci7Cl8aN2HI7RQL8nk+WTgDkiq5N0b5ww+HA2wKY=;
 b=mC1VZb5oL7mj1KCfoQVgR+sa43y+aAjG4XpHn00Nt+Ru/SKRHqjifDccR89tk5+Bmj
 XcQzKgtjSiESqPx1RUMrHsC1IFA7UUjNCS15vVX89IRFpyr1HhaCYkIbvM9F26hCrLLE
 BdabLaHbDfSt80n7dhhvaUiGYSasS9fIk6h1ZYUk3TFwiUqy90acmYVJJg0T5J/1BvC7
 vrUw5ir8Tjr/lfnZB0viWCHgwpg6B/66OdStYLjipbnf5yQIGSkAUEXdXQoR0WdAPe3/
 hyAFynke/eMGKLCAE75CAk0Rrjb70uGukKbKCCSQw1AbBbNCTCx9pvNZXhdua9A07lXQ
 pgLg==
X-Gm-Message-State: AOAM531t9lrIwkvFEt1hLQFIYgxUjoa1YnyhBIof7tBngnC/xVdAv48F
 9nlBMKzPwR7BpNOekASBnJ+LL1rFSNPtKxmL
X-Google-Smtp-Source: ABdhPJxTcbKsFGbRpLh0oW3J7SErdcfiB2CvRimr3+jfbTRr6AHdG9HSdswCvzwq/zT6CXpBYSA2NQ==
X-Received: by 2002:a67:fd4e:0:b0:32c:df56:ea04 with SMTP id
 g14-20020a67fd4e000000b0032cdf56ea04mr15708193vsr.18.1652325608612; 
 Wed, 11 May 2022 20:20:08 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 j3-20020ab06ca3000000b00362c5d5a021sm609804uaa.32.2022.05.11.20.20.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 11 May 2022 20:20:08 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 3/4] formatting: Remove whitespace between N_ macro and open
 parenthesis
Date: Wed, 11 May 2022 22:19:46 -0500
Message-Id: <540f7f94953960cffed8c3e5b9abd58c317050e3.1652325160.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1652325160.git.development@efficientek.com>
References: <cover.1652325160.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::e30;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe30.google.com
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
 grub-core/commands/macbless.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/grub-core/commands/macbless.c b/grub-core/commands/macbless.c
index 85cefd0f7..3d761452a 100644
--- a/grub-core/commands/macbless.c
+++ b/grub-core/commands/macbless.c
@@ -220,12 +220,10 @@ GRUB_MOD_INIT(macbless)
 {
   cmd = grub_register_command ("mactelbless", grub_cmd_macbless,
 			       N_("FILE"),
-			       N_
-			       ("Bless FILE of HFS or HFS+ partition for intel macs."));
+			       N_("Bless FILE of HFS or HFS+ partition for intel macs."));
   cmd_ppc =
     grub_register_command ("macppcbless", grub_cmd_macbless, N_("DIR"),
-			   N_
-			   ("Bless DIR of HFS or HFS+ partition for PPC macs."));
+			   N_("Bless DIR of HFS or HFS+ partition for PPC macs."));
 }
 
 GRUB_MOD_FINI(macbless)
-- 
2.34.1


