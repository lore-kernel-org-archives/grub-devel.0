Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lCw1Y-0006CH-RH
	for mharc-grub-devel@gnu.org; Thu, 18 Feb 2021 22:00:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:38154)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lCw1W-00067G-9i
 for grub-devel@gnu.org; Thu, 18 Feb 2021 22:00:06 -0500
Received: from mail-qt1-x836.google.com ([2607:f8b0:4864:20::836]:37139)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lCw1U-0005We-1y
 for grub-devel@gnu.org; Thu, 18 Feb 2021 22:00:05 -0500
Received: by mail-qt1-x836.google.com with SMTP id v3so3044117qtw.4
 for <grub-devel@gnu.org>; Thu, 18 Feb 2021 19:00:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=HAMxeJBEobY8qkTjFNPGE6p6Orp0aTsagR0Ex3FGA+M=;
 b=vIl7u86fTeNdeIrupKF1HBP4S2MDcXgaafQ7rNmkbvLs0Wu64NxLKVwmfNgNqGA/73
 0+WIatfYnIwQMpY8YkiJBIUHN49F+nGl563QIxLuQv0oJuNVGW/3AJwiDd0v/5XYsMLC
 u6Bn4d0bHHQ/ewI57uVVe+2f5c1Tzn9SjZP+uFQ6Ud8D1BU33zFRhg8u9JpMvxjA60oc
 nBRhlwWgg4Uo/zWInUuvPOvN6UuyEqXc/TdOSrPUXkvOEV10+0xoePaWa2+BqiyL+ZmC
 iR6jfmWAXecACZySJpV8ctObwe2g2uP8P7ceRotrpx4EQtyJiFOB1G1hfwnBjIG+5pGG
 lGGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=HAMxeJBEobY8qkTjFNPGE6p6Orp0aTsagR0Ex3FGA+M=;
 b=m7XM5ylFN9wjG1yidExQzKRHkhmsJRK18BHPEZY10zsKAIxDIPfKwnjM/i8bURyt/S
 dmZtVM/F2eBhGklOEedDYZulJh/799VURKGzN/HwOGs/MErF8Vx1NuOPlGS2xNuUdi+c
 uMXyspzB7lJGSmWZ5cCo3OtMf45br1JgUP+8SQT9UFuB675kbgmrtjr6xC/78yAkOS6B
 KciRGn/YdC2cvQ+MiZG81M0euogg3hEmvKw0L3rL0GyPfXh2VxcpeaX056s9Zy5SNf6E
 w39lF1eO8aO3gevy515oyjIC4DxzMEOJC5zBmmZNsBA9cznscCcgzoM4W2x+M9TYXhHK
 6kew==
X-Gm-Message-State: AOAM531Wp9teAub6ZcpSEevBR8fbWUItMxMAQGtAbobtGVjC/BcDAw6R
 AqMNUnG66aSao4XiChcsd85rqlHFzjmhNA==
X-Google-Smtp-Source: ABdhPJzCtwHB2OKL/p482wyIdsMoVcs0p9oC2J+9cWs8kSSs6lGuvvCg+EYJz8zfLRkJznBJEm3eKw==
X-Received: by 2002:aed:2766:: with SMTP id n93mr7335410qtd.381.1613703602931; 
 Thu, 18 Feb 2021 19:00:02 -0800 (PST)
Received: from localhost.localdomain
 ([2605:a601:aac5:3700:c323:c101:d96b:34f1])
 by smtp.gmail.com with ESMTPSA id b17sm2468294qtq.56.2021.02.18.19.00.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 18 Feb 2021 19:00:02 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>
Subject: [CI 08/17] grub-shell: Allow setting default timeout via
 GRUB_SHELL_DEFAULT_TIMEOUT envvar
Date: Thu, 18 Feb 2021 20:59:27 -0600
Message-Id: <6775d9014932169020b9966fd65f4cdedcaef446.1613698435.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1613698435.git.development@efficientek.com>
References: <cover.1613698435.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::836;
 envelope-from=development@efficientek.com; helo=mail-qt1-x836.google.com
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
X-List-Received-Date: Fri, 19 Feb 2021 03:00:07 -0000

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


