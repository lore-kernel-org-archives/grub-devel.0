Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1noz6G-0003rs-1H
	for mharc-grub-devel@gnu.org; Wed, 11 May 2022 23:02:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37080)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1noz6D-0003rL-MT
 for grub-devel@gnu.org; Wed, 11 May 2022 23:02:45 -0400
Received: from mail-vk1-xa29.google.com ([2607:f8b0:4864:20::a29]:42827)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1noz6C-0000gX-7R
 for grub-devel@gnu.org; Wed, 11 May 2022 23:02:45 -0400
Received: by mail-vk1-xa29.google.com with SMTP id e144so2039440vke.9
 for <grub-devel@gnu.org>; Wed, 11 May 2022 20:02:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=GPwZ2DW5O5E9Av2YUdoeYZJhLTqQgWq5TCVjRiWsaZA=;
 b=c/Fid0GL6Wc/X7d9FJRvHKjvWIH47p5mIl5rnISM82nNb/Jri62u60XvtIBlpy+vKL
 86Q5+/8eRAOrdKfzVaAhXJqqqUkYsC1gsrGODapF/4Qyxy8j9WeRG8FUGQftqP7+9fNc
 27hav7gzXQWC4jf22pffBquM0FO132tuysL7gxWGzHSgBQoXYEg6gTUY2BUf94ayJmG4
 C/oZXd8SbLMleUZHeGMtKznRzDHx9ItP9ubMMJckzFOcOhwTeKdXD8KDftC97mpot6Ml
 5Q0syQVM8xJWC9asUKFOrCJwZIkZ6w7VsFxnGTQ2k8iXupRf+03BwGtSwuz32lftPrbN
 yCTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=GPwZ2DW5O5E9Av2YUdoeYZJhLTqQgWq5TCVjRiWsaZA=;
 b=EpDNkH/w+Viz/Pb683My/FC7e1CjL+izt/aGBE3wfCrWkuBHhkvX893NNA95t1tPv7
 975oFVh+udshDCK9rA+bBBxWvcKEv7UkBEkvSE5AeHACjplvUDpgZ8rI1ydB8LYHiwet
 o1VcFVxdiFNKFMnlIQ+rsD5rZ8vIaDVCy9kELb+Z1j52GHc3i0Pgu0aBY6+bruEItN5r
 rGr+mYdR2Dk1/TbELFTA9jKUeQSScY9cT6L98WXX80jTza5fB9cqH7/qaJ5s38B/zlns
 HAqZLwdODA30aNu8/xouiLGEjpH3mV+DVu0K+WQU+2hPoKIgKV4LlgvkUX0YZpjFuzRx
 ZVtw==
X-Gm-Message-State: AOAM531Zk5yKCH6nQz0yBNk20DjbCI5+/UCdv9UL9nJAy+W5jLOpA5e/
 0xR9X+JFgsZpW277dhKTfm2/J3xXlaPPCHQk
X-Google-Smtp-Source: ABdhPJxPM9dA4DLGrS0dgPO/AXjCShgzRQL3bzhvCjvU1x17XhYu5oakEFoQBcoAqjEy7bKM/7jtqA==
X-Received: by 2002:a1f:ff1b:0:b0:34d:5165:9ed4 with SMTP id
 p27-20020a1fff1b000000b0034d51659ed4mr15720054vki.35.1652324563026; 
 Wed, 11 May 2022 20:02:43 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 131-20020a1f0189000000b0034e6f1fd061sm479341vkb.43.2022.05.11.20.02.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 11 May 2022 20:02:42 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH] efi: Add missing header from efi/console_control.h
Date: Wed, 11 May 2022 22:02:27 -0500
Message-Id: <71c6b29610bdfce96bd181d7f6bbd64656fa4449.1652324485.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::a29;
 envelope-from=development@efficientek.com; helo=mail-vk1-xa29.google.com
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
X-List-Received-Date: Thu, 12 May 2022 03:02:45 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 include/grub/efi/console_control.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/include/grub/efi/console_control.h b/include/grub/efi/console_control.h
index 7c358fcdb..bb5fd038e 100644
--- a/include/grub/efi/console_control.h
+++ b/include/grub/efi/console_control.h
@@ -23,6 +23,8 @@
 #ifndef GRUB_EFI_CONSOLE_CONTROL_HEADER
 #define GRUB_EFI_CONSOLE_CONTROL_HEADER	1
 
+#include <grub/efi/api.h>
+
 #define GRUB_EFI_CONSOLE_CONTROL_GUID	\
   { 0xf42f7782, 0x12e, 0x4c12, \
     { 0x99, 0x56, 0x49, 0xf9, 0x43, 0x4, 0xf7, 0x21 } \
-- 
2.34.1


