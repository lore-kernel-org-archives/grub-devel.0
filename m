Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kODO9-0003H0-CZ
	for mharc-grub-devel@gnu.org; Fri, 02 Oct 2020 01:13:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:32850)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1kODO5-0003FV-Ou
 for grub-devel@gnu.org; Fri, 02 Oct 2020 01:13:47 -0400
Received: from mail-pf1-x442.google.com ([2607:f8b0:4864:20::442]:40244)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1kODNx-000557-NP
 for grub-devel@gnu.org; Fri, 02 Oct 2020 01:13:41 -0400
Received: by mail-pf1-x442.google.com with SMTP id w21so448925pfc.7
 for <grub-devel@gnu.org>; Thu, 01 Oct 2020 22:13:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axtens.net; s=google;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=ts9Q2fXSYoJJMxp7VJMf/yWZGKym9zDlo2BezDGGtUQ=;
 b=A2JnkY+pMzGUAA/6BkN6tQhD1G9w1JC760Gl4DFuOKJg+9GkvoI+P4n6PTkx8tWomK
 6dzYo1WXAuuf2lnjkaEESNFzleitld/nw46s0lEXe4t8wlg/OdYHLiXWA74CkWYtc+SR
 8Zi0Iq6N4GtpeIDGi2cRRVuTaBNfsVhIOJPAo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=ts9Q2fXSYoJJMxp7VJMf/yWZGKym9zDlo2BezDGGtUQ=;
 b=aR3xJTeJ7YRqwgubr6CFePlHQTAJoCXSrnKGfPd+hrxST2i3x9x1RvcWgexBvhYHR2
 QmkCZSIWv+5q2ADWgc2uLFvzrWNxPBBx1ogvmqWuPcnZWqRCWLWfunh+rpceYKgbsAEG
 7N9PkKgwXrQWEJAeBArdeo1xabkl+kuGfioD+zVhdUBEZRDS2+y/DUTbIT1xq8c4Tsvy
 nxaJoXfdKczojR/k0OUJXmWi+Ospodx+aAMLabYiC2AB+UJ04b5k2bGmr0OcEoiTtjtQ
 aH9GjdDcV3RX2WZWAvGwIrqeCQ5lVXNn2jeI8QMwuO2tx6kA9NxValJWakWXkre11A9t
 eGVA==
X-Gm-Message-State: AOAM5319UioZBIAdTUTwiJBRyfKx7rD4Z8R9DC+HIX5J3z3phYsJ52Lu
 XjBY2rF0KLgophdMR/2jZNx0dy6iS8e41Q==
X-Google-Smtp-Source: ABdhPJzQ4FSpROnL6LwbakQqe039pJC+m3JKymiD3c6zKECgW6nJoxujcjKArqryb2vA/nDoAEbtEA==
X-Received: by 2002:a63:c04d:: with SMTP id z13mr427011pgi.215.1601615613820; 
 Thu, 01 Oct 2020 22:13:33 -0700 (PDT)
Received: from localhost
 (2001-44b8-111e-5c00-804e-30c2-4157-6268.static.ipv6.internode.on.net.
 [2001:44b8:111e:5c00:804e:30c2:4157:6268])
 by smtp.gmail.com with ESMTPSA id v65sm340429pgv.21.2020.10.01.22.13.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 01 Oct 2020 22:13:33 -0700 (PDT)
From: Daniel Axtens <dja@axtens.net>
To: grub-devel@gnu.org
Cc: rashmica.g@gmail.com, alastair@d-silva.org, Daniel Axtens <dja@axtens.net>
Subject: [PATCH 01/18] docs/grub: grub-install is no longer a shell script
Date: Fri,  2 Oct 2020 15:13:04 +1000
Message-Id: <20201002051321.1538488-2-dja@axtens.net>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20201002051321.1538488-1-dja@axtens.net>
References: <20201002051321.1538488-1-dja@axtens.net>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::442;
 envelope-from=dja@axtens.net; helo=mail-pf1-x442.google.com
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
X-List-Received-Date: Fri, 02 Oct 2020 05:13:47 -0000

Since commit cd46aa6cefab in 2013, grub-install hasn't been a shell
script. The para doesn't really add that much, especially since it's
the user manual, so just drop it.

Signed-off-by: Daniel Axtens <dja@axtens.net>
---
 docs/grub.texi | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/docs/grub.texi b/docs/grub.texi
index bbbe6c7e07bf..bd72b589522e 100644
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


