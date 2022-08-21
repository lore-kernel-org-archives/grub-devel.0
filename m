Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oPjyn-0004b5-8d
	for mharc-grub-devel@gnu.org; Sun, 21 Aug 2022 08:23:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34166)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1oPjyl-0004ao-K4
 for grub-devel@gnu.org; Sun, 21 Aug 2022 08:22:59 -0400
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631]:34801)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1oPjyj-0007GT-RC
 for grub-devel@gnu.org; Sun, 21 Aug 2022 08:22:59 -0400
Received: by mail-pl1-x631.google.com with SMTP id jl18so7713996plb.1
 for <grub-devel@gnu.org>; Sun, 21 Aug 2022 05:22:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axtens.net; s=google;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc;
 bh=ZKrZF5Ao+gvAe8xdhIY23N+zqLrfF3hlqwMei9cXSoc=;
 b=LOx2LQOg7MU3goB9fIVm0pagWA5Gxt5YCX+ONPoHhefighQ5++/QWjkYNRQ95J3WcB
 X1WfgLa/oxaq/Zx4fKaHWl3dgKc4q1avKi9eT7vgsXqBWm2fRT8Dxwr2gYjsMKaKXYFH
 xEcwpLTT3C6sq/5zpqIKKWS1kFBuEYWKJ8ttE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc;
 bh=ZKrZF5Ao+gvAe8xdhIY23N+zqLrfF3hlqwMei9cXSoc=;
 b=uI7AMh2lt/U9kwyVsG58VDjynKAzQOlAaqFgckxeKvs+PSwwfnR3e6QZ7ik/SZ5aUQ
 Mpl6xPbsxZpn7wI4yR9XJug6pOI7+0/fdbHUDgms346KFVm6kgwIhKe5RVOJ79Yn5pMT
 EyCoONLOAqhIiR115xa4SsEBOu9UkQaTpvglsJF7foNvZZEda0rcvdk/0BfemBwc6mDy
 00oBAJQv2zuNOypl+jnW0WYxBN7l/AIiXUh5tRvIdRJGBFC1AI5noyTNsg0BYgEsRrYX
 SXSBWtmQJg2+bNKTg3qTrqtBCh+Rv+BZqMQMtS0vXK+8L5XUSn4XacANZPSJUBeBuwCx
 oKfg==
X-Gm-Message-State: ACgBeo1FjJlHkOMZu40WTDG9aOKFTrjZNycNsjr6zK1OZAoAreDwEydA
 TuEwnLCC4Isa+JO/sIdTFkHKnUgj/1DONg==
X-Google-Smtp-Source: AA6agR5kElxp4Wdq1bFTQi7AG6cdcYXLu7Gg7fwi544LS2HwiP04PSpsB/ojYIZs+jYu5dzEQokxIQ==
X-Received: by 2002:a17:90b:378a:b0:1fa:f716:a427 with SMTP id
 mz10-20020a17090b378a00b001faf716a427mr9653723pjb.153.1661084575733; 
 Sun, 21 Aug 2022 05:22:55 -0700 (PDT)
Received: from linkitivity.lan ([2001:4479:e300:5b00:dab:c9a7:28f3:a267])
 by smtp.gmail.com with ESMTPSA id
 p6-20020a622906000000b0052dc12cded3sm6658974pfp.196.2022.08.21.05.22.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 21 Aug 2022 05:22:55 -0700 (PDT)
From: Daniel Axtens <dja@axtens.net>
To: grub-devel@gnu.org
Cc: Daniel Axtens <dja@axtens.net>
Subject: [PATCH 1/2] diskfilter: check calloc() result for NULL
Date: Sun, 21 Aug 2022 22:22:35 +1000
Message-Id: <20220821122236.32491-1-dja@axtens.net>
X-Mailer: git-send-email 2.25.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::631;
 envelope-from=dja@axtens.net; helo=mail-pl1-x631.google.com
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
X-List-Received-Date: Sun, 21 Aug 2022 12:22:59 -0000

With wildly corrupt inputs, we can end up trying to calloc a very
large amount of memory, which will fail and give us a NULL pointer.
We need to check that to avoid a crash. (And, even if we blocked
such inputs, it is good practice to check the results of allocations
anyway.)

Signed-off-by: Daniel Axtens <dja@axtens.net>
---
 grub-core/disk/diskfilter.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/grub-core/disk/diskfilter.c b/grub-core/disk/diskfilter.c
index 2edcff6e8987..4ac50320ef4e 100644
--- a/grub-core/disk/diskfilter.c
+++ b/grub-core/disk/diskfilter.c
@@ -1163,6 +1163,9 @@ grub_diskfilter_make_raid (grub_size_t uuidlen, char *uuid, int nmemb,
   array->lvs->segments->raid_member_size = disk_size;
   array->lvs->segments->nodes
     = grub_calloc (nmemb, sizeof (array->lvs->segments->nodes[0]));
+  if (array->lvs->segments->nodes == NULL)
+    goto fail;
+
   array->lvs->segments->stripe_size = stripe_size;
   for (i = 0; i < nmemb; i++)
     {
-- 
2.25.1


