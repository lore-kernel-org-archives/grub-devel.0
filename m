Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lRmbK-0006r9-0f
	for mharc-grub-devel@gnu.org; Wed, 31 Mar 2021 21:58:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51150)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lRmbD-0006hk-GJ
 for grub-devel@gnu.org; Wed, 31 Mar 2021 21:58:19 -0400
Received: from mail-ot1-x330.google.com ([2607:f8b0:4864:20::330]:42956)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lRmb2-0007IX-CL
 for grub-devel@gnu.org; Wed, 31 Mar 2021 21:58:18 -0400
Received: by mail-ot1-x330.google.com with SMTP id
 c24-20020a9d6c980000b02902662e210895so243828otr.9
 for <grub-devel@gnu.org>; Wed, 31 Mar 2021 18:58:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=HAMxeJBEobY8qkTjFNPGE6p6Orp0aTsagR0Ex3FGA+M=;
 b=00+Lp/k+K9L1BT+x+3P2zlKW8Sy3pW/bv6I8tdIrv1RqCfHXNSUv9/Ea3rFw/KLXgX
 VtMoYY/AOn6SxNqzOfvUnDulZgPrfMOPEpjIAGyo499HVlrBhBxITHXeqDZd/DrAPE+5
 h3AG7fCNnpiVHdMhOSsTUoESJiQ3rwsfUwgq3oZa7d4OoDGuIUaStxXRRGtVcQXF+3T9
 ykibCjuSxNpXfjjEkTDRsjNIkIqL15+4mX3fEs5/z01u/pCeBSq/4G7vlaqtEaCxFRWV
 tY+d6Bc8OFbwmp9mHQohgCIsmz/Oow+kbupkwe8p7EIYvwC5mHxrq4PM1ykpzRrB2mo1
 E4uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=HAMxeJBEobY8qkTjFNPGE6p6Orp0aTsagR0Ex3FGA+M=;
 b=fpoX/BNiG8dqUOtlOT64chEA2JGqRnlPVkvXJmOd/59xIhpvTMtRN1mVMHmrqeHgV9
 wNicoGq4erNeTBHUYE99fml3VkIuL7SOZJSxtUzQpOATcScRY4lD19EU7uFJnHbjzDxd
 bEq/F8UqftfxS20feDZdFs1EKcU+9x1xCTJyDN1/cdZ49V7NyM+Mw6oK0bqBD+ujwpZK
 hbQAMywoiLCAy65hI8fT9jcinDA+VL8BtY2u5g6pQRi2AOopAGnjDVTlqNbqbEiZpW52
 mUSrsjCI5GwxUFpAkdgVlBGpayhMS0jUEFC/JT5ODm6Efy4Mw7yQsWPYtCGiL9INzXr6
 W/sQ==
X-Gm-Message-State: AOAM531eMonEsdXTcB5YBcITxV5CY9uMPuXJBK+oJJgiH6yWv/yVwZdt
 Vj1sLj/6688Ka+aBO33E1mDkhQqUCIyRyQ==
X-Google-Smtp-Source: ABdhPJw9TZZlUSJrQqghBkMEt51vdRns7Y3/NYw7iipiqsL/6vY8Lh+oMFPrZoFE6KYNRxYegexqYw==
X-Received: by 2002:a9d:68ce:: with SMTP id i14mr4635967oto.151.1617242285808; 
 Wed, 31 Mar 2021 18:58:05 -0700 (PDT)
Received: from localhost.localdomain
 ([2605:a601:ab16:db00:1cb0:2038:b70a:65b5])
 by smtp.gmail.com with ESMTPSA id z25sm902960otj.68.2021.03.31.18.58.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 31 Mar 2021 18:58:05 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 04/12] grub-shell: Allow setting default timeout via
 GRUB_SHELL_DEFAULT_TIMEOUT envvar
Date: Wed, 31 Mar 2021 20:57:43 -0500
Message-Id: <68fa49770d0a69d72e7ce2ca3ee4391e63fc3b2f.1617240986.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1617240986.git.development@efficientek.com>
References: <cover.1617240986.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::330;
 envelope-from=development@efficientek.com; helo=mail-ot1-x330.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Thu, 01 Apr 2021 01:58:19 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 tests/util/grub-shell.in | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tests/util/grub-shell.in b/tests/util/grub-shell.in
index 9d8c417da..e80471126 100644
--- a/tests/util/grub-shell.in
+++ b/tests/util/grub-shell.in
@@ -211,7 +211,7 @@ case "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in
 	console=console;;
 esac
 
-timeout=60
+timeout=${GRUB_SHELL_DEFAULT_TIMEOUT:-60}
 mkimage_extra_arg=
 
 # Check the arguments.
-- 
2.27.0


