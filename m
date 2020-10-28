Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kXaik-0000TQ-Hr
	for mharc-grub-devel@gnu.org; Tue, 27 Oct 2020 21:57:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46362)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1kXaih-0000SJ-IH
 for grub-devel@gnu.org; Tue, 27 Oct 2020 21:57:47 -0400
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f]:52468)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1kXaif-0007m5-KB
 for grub-devel@gnu.org; Tue, 27 Oct 2020 21:57:47 -0400
Received: by mail-pj1-x102f.google.com with SMTP id h10so170885pju.2
 for <grub-devel@gnu.org>; Tue, 27 Oct 2020 18:57:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axtens.net; s=google;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=OHM72IWt2/fELGspJYvOjf2A0PJl99uMOYUqQvuNYcU=;
 b=aeSqsUsU/5rUNeaHtvsK1FJ009GgfecGIc1Ak1g6f6uPIQVjVPEYCkhsckt9GJttiB
 RvVRp+XUzABIJRLfS73jtRnt5n2EAtEtDR0qHc7FAKG98FX1eqoNssMnhh9Ea9RMsMB1
 B99bZ+X7fhZsuWmjZowcQ6PFCDrBH1LgoufH8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=OHM72IWt2/fELGspJYvOjf2A0PJl99uMOYUqQvuNYcU=;
 b=GM+CFrSutFbMSw6pOWu0xwJ+nMo8SJcZbqx4pz9/6NIDTX+/9l6hx+RACclusHqR1h
 7sSKbVV9/F4oqcbFMU73nIKZ1j44vo/F59O+jSomGpPFYRFyJnkP1S8wUZ4++DvPbygo
 SoLGRZQzCCpSaymAPw5AHt5AaImpQIGtJKOgP9x7RBTr+TNlLF+KQoL7SDxPEEgHQWAi
 0TP++r97qpS1HK02bjcQWYqxV5UmGb8QQWKeR8ZAFLQtyqq8hbDBfBuWZcBddMMdKBtt
 PP54G8T/tcalyMjFtEFyf6mCTl5Zhv+0kzNLihDO90dxxBhjr1kdggG+i/4PU2sgUwcL
 HvkA==
X-Gm-Message-State: AOAM533r7cvJhzrBJYhW+wftfQ2mlEGRuFvz8Q/YRb0cwnLdQqs3XllZ
 HhCYqCy6FzWntxT0nukXM78uQSlwmtXhSQ==
X-Google-Smtp-Source: ABdhPJyY2CEC2eAyJwnu/bQubg5iy5CEd3zrmt8l33ZUbQ3U69mAVeXwUe3aPKgk3Yd+he+K88a5IA==
X-Received: by 2002:a17:90a:a4c9:: with SMTP id
 l9mr4352958pjw.203.1603850264125; 
 Tue, 27 Oct 2020 18:57:44 -0700 (PDT)
Received: from localhost
 (2001-44b8-1113-6700-b4f7-e8d4-abaa-2197.static.ipv6.internode.on.net.
 [2001:44b8:1113:6700:b4f7:e8d4:abaa:2197])
 by smtp.gmail.com with ESMTPSA id b185sm3284335pgc.68.2020.10.27.18.57.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 27 Oct 2020 18:57:43 -0700 (PDT)
From: Daniel Axtens <dja@axtens.net>
To: grub-devel@gnu.org
Cc: rashmica.g@gmail.com, alastair@d-silva.org, Daniel Axtens <dja@axtens.net>
Subject: [PATCH v2 01/18] docs/grub: grub-install is no longer a shell script
Date: Wed, 28 Oct 2020 12:57:18 +1100
Message-Id: <20201028015735.1131291-2-dja@axtens.net>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20201028015735.1131291-1-dja@axtens.net>
References: <20201028015735.1131291-1-dja@axtens.net>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102f;
 envelope-from=dja@axtens.net; helo=mail-pj1-x102f.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 28 Oct 2020 01:57:47 -0000

Since commit cd46aa6cefab in 2013, grub-install hasn't been a shell
script. The para doesn't really add that much, especially since it's
the user manual, so just drop it.

Signed-off-by: Daniel Axtens <dja@axtens.net>
---
 docs/grub.texi | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/docs/grub.texi b/docs/grub.texi
index 325738803ca9..6cbd753d12fd 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -695,13 +695,6 @@ floppy instead of exposing the USB drive as a hard disk (they call it
 This install doesn't conflict with standard install as long as they are in
 separate directories.
 
-Note that @command{grub-install} is actually just a shell script and the
-real task is done by other tools such as @command{grub-mkimage}. Therefore,
-you may run those commands directly to install GRUB, without using
-@command{grub-install}. Don't do that, however, unless you are very familiar
-with the internals of GRUB. Installing a boot loader on a running OS may be
-extremely dangerous.
-
 On EFI systems for fixed disk install you have to mount EFI System Partition.
 If you mount it at @file{/boot/efi} then you don't need any special arguments:
 
-- 
2.25.1


