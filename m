Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qES8E-0003Gr-8c
	for mharc-grub-devel@gnu.org; Wed, 28 Jun 2023 06:10:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qES8C-0003G8-0d
 for grub-devel@gnu.org; Wed, 28 Jun 2023 06:10:36 -0400
Received: from mail-ua1-x930.google.com ([2607:f8b0:4864:20::930])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qES8A-000890-K7
 for grub-devel@gnu.org; Wed, 28 Jun 2023 06:10:35 -0400
Received: by mail-ua1-x930.google.com with SMTP id
 a1e0cc1a2514c-78f554d4949so1775330241.3
 for <grub-devel@gnu.org>; Wed, 28 Jun 2023 03:10:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1687947033;
 x=1690539033; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=AfOY+uLScnYQQ/PCSxrC8loc/OupCseBqmitsJAheS0=;
 b=UFoWzeQON4xc9gRxiWokYRNcSGUICsdpegEWbc+2UjKl+Tm8Q7vB3jEYJZRX4jcYd8
 TSKhbZ758z9nEWUbxNpratnDkmjeqhMMzUC7CC9csWOT0G2qQQundBZJDtdEMdaYRxm6
 +IH3GJNIHSnzkgMQBkyPXY9BYO3V6paSYhERhMNrahJRaM58eoN5caaOp49t14QdJSjI
 lisqISvHnSdOc/TJw9CK495yW5PlMLfnAiDWaWOjgLOp9um8RrQWSO2OGZ+8/v1aOM4r
 8YHJIq6J8QFeFojZRDjaPjwjIlmlQ+VBEZ8BVGyTbEPOLZ+YT3hutNKjXdfqepEw65VA
 3rFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1687947033; x=1690539033;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=AfOY+uLScnYQQ/PCSxrC8loc/OupCseBqmitsJAheS0=;
 b=iXsLu1UvmIQ/+AT2MVba7QG6feR7df019HcY2wXt/w7Zf4q86YF9uweYc4b1IbJEi2
 Nc3yFNUyAxxLb5tAGC1MUnCP/9CZrJhToZWVynX8av+p2qUXbwFsAD6EFpITGXFp0pws
 kwQpTXCrmC0yxvx7q3E6Cym8zCVRTjPz+mubG/k6I3/1LL35XJMe3rrp6WVEWdm3eTUn
 Gv8Lkihn1RXkFpuwPQw8u63JtdpV2Sc0m4DwvfWORmrNlaND+k4o33j1yoswQO7vWCBH
 lXKwlzzKAQe1oyBpON8QyftWF9WuEyMwRb4NglCNsJVmj4VjX4vR3vRe5HEibUFonief
 H3dg==
X-Gm-Message-State: AC+VfDwZ1cS+TjbgGamOlmrS2M+BdLpgKXxJb+/kXF+wW5rrip5xafvk
 0hJgrB30nUhiKY1N8GCULigPasNQmXRql3fM7qlPng==
X-Google-Smtp-Source: ACHHUZ6x7qG2VxcGPM8/rIG4cQJTJEiMWFlLM9w3IbaUSLqdT6aEbQa4VebIb5VqVr8L3WsY0M2isA==
X-Received: by 2002:a67:f7d4:0:b0:443:6c11:fc5b with SMTP id
 a20-20020a67f7d4000000b004436c11fc5bmr4395127vsp.14.1687947033209; 
 Wed, 28 Jun 2023 03:10:33 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 g4-20020ab016c4000000b0078cc4e0d7e3sm1833211uaf.27.2023.06.28.03.10.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 28 Jun 2023 03:10:30 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Oskari Pirhonen <xxc3ncoredxx@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH 1/4] misc: Fix typo
Date: Wed, 28 Jun 2023 05:10:07 -0500
Message-Id: <a06d6cbc176f6ab05aa9e87e2d08d654babcee9b.1687946750.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1687946750.git.development@efficientek.com>
References: <cover.1687946750.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::930;
 envelope-from=development@efficientek.com; helo=mail-ua1-x930.google.com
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
X-List-Received-Date: Wed, 28 Jun 2023 10:10:36 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/commands/regexp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/commands/regexp.c b/grub-core/commands/regexp.c
index 612003f94c82..246af39f058b 100644
--- a/grub-core/commands/regexp.c
+++ b/grub-core/commands/regexp.c
@@ -36,7 +36,7 @@ static const struct grub_arg_option options[] =
 	 groups with parentheses. These groups are
 	 then numbered and you can save some of
 	 them in variables. In other programs
-	 those components aree often referenced with
+	 those components are often referenced with
 	 back slash, e.g. \1. Compare
 	 sed -e 's,\([a-z][a-z]*\),lowercase=\1,g'
 	 The whole matching component is saved in VARNAME, not its number.
-- 
2.34.1


