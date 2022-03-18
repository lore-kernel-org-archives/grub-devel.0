Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nV6JR-0006PK-Vh
	for mharc-grub-devel@gnu.org; Fri, 18 Mar 2022 02:42:14 -0400
Received: from eggs.gnu.org ([209.51.188.92]:60272)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nV6JM-0006Lq-JC
 for grub-devel@gnu.org; Fri, 18 Mar 2022 02:42:08 -0400
Received: from [2607:f8b0:4864:20::f2b] (port=46756
 helo=mail-qv1-xf2b.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nV6JL-0004nF-4d
 for grub-devel@gnu.org; Fri, 18 Mar 2022 02:42:08 -0400
Received: by mail-qv1-xf2b.google.com with SMTP id j5so5853199qvs.13
 for <grub-devel@gnu.org>; Thu, 17 Mar 2022 23:42:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=6EKDUPecQLNG237GsIguQ6lMck47nD3l4Dxdbijzn5U=;
 b=KRTI84nP9l+adfoTGS5s8R49jytSllelz1rxHybm3FZ0Mis5no2UjsPyjgEKsPyUY2
 3NPEks7U5rqdyGMFTjqjDpINMB4xs3FsAdBKACP0wmQfudVfFD8eK4k+gDnUozmIo1CW
 FRHJV4XWWN8RyNhddO5IqgHLQ/rJMNwxJjSTt7mqBrCNDl5+JBRt+VJSVq+9yqtxIVXO
 y8NC0FuNlaxS8N1bSALuxdxmDTaG107aR2KzwOa/cDBhNu8fs628Id93GdOh0H2Ra5ys
 smrgaZr9BcJogP39MBNO+iJ2g+MFcIEUbuiBX4Mos0kE21xw+w31AEn56gbP4a4mf6wM
 d7UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=6EKDUPecQLNG237GsIguQ6lMck47nD3l4Dxdbijzn5U=;
 b=V5E4DCpcbMBudOe+QU9RkOjFtVkNnBOPPsuKnS1ZsB8xmecBGDwkb4/mo4L9xOSXiN
 Fm/iLqxsngQqO5x1vraSZ122J/IhOxumZ+XU4ztOvu1shfIS82mc3owipGWEPe0pLG/P
 szZszlt0gdl4ONwe8UyrJEDBiKN5UpfogtoZXa5CwyoAJ9VX6dWy+CyHm+oObiMIRR6V
 nOYvGK5MBxNXP0vHdS0XK9rY5uNQOoxN+rcESKXHu/zqK8FBni0F/1NFNxzerzlro/sf
 b//RK+rCB263HWskPkz+OZ8haMdgus4YiNKrNp+9d6qPmOSBjYXkg8NKY2Tj+USDpGvX
 GgyQ==
X-Gm-Message-State: AOAM5308pd+Bo66r7m0rjEWO8AM7G50XFxQxuSePv9ekVe0pU8nRn3Y3
 xlr9tj/uJYde+H2S6gObExj/qyKs1ZMc0w==
X-Google-Smtp-Source: ABdhPJyTSOc90ugYE19V7XuLE8/COdR9OOtr1tTg2pyOCV6il3D5o9SjSQ1Z6icMxaDpYHjsDggMEQ==
X-Received: by 2002:a05:6214:f22:b0:435:ba56:7ee1 with SMTP id
 iw2-20020a0562140f2200b00435ba567ee1mr6061416qvb.89.1647585726157; 
 Thu, 17 Mar 2022 23:42:06 -0700 (PDT)
Received: from localhost.localdomain (51-15-0-88.rev.poneytelecom.eu.
 [51.15.0.88]) by smtp.gmail.com with ESMTPSA id
 y12-20020a05622a164c00b002e1e277885esm5054063qtj.8.2022.03.17.23.42.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Mar 2022 23:42:05 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>,
	grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 1/5] configure: Allow HOST_CC to override CC
Date: Fri, 18 Mar 2022 01:41:35 -0500
Message-Id: <27c16715cb3f18c7f400b23d3290e6fec88bbd2d.1647585376.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1647585376.git.development@efficientek.com>
References: <cover.1647585376.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::f2b
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2b;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf2b.google.com
X-Spam_score_int: -4
X-Spam_score: -0.5
X-Spam_bar: /
X-Spam_report: (-0.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.659, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Fri, 18 Mar 2022 06:42:08 -0000

According to the INSTALL, "The HOST_* variables override not prefixed
variables". This change makes it so, instead of previous behavior, which
was to ignore the HOST_CC environment variable.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 configure.ac | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/configure.ac b/configure.ac
index 3b8be28d9d..387ac22b86 100644
--- a/configure.ac
+++ b/configure.ac
@@ -78,6 +78,11 @@ grub_TRANSFORM([grub-sparc64-setup])
 grub_TRANSFORM([grub-render-label])
 grub_TRANSFORM([grub-file])
 
+# Allow HOST_CC to override CC
+if test "x$HOST_CC" != x; then
+  CC=$HOST_CC
+fi
+
 # Optimization flag.  Allow user to override.
 if test "x$TARGET_CFLAGS" = x; then
   TARGET_CFLAGS=-Os
-- 
2.27.0


