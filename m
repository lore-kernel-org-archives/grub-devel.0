Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qEOa2-0000qy-Aw
	for mharc-grub-devel@gnu.org; Wed, 28 Jun 2023 02:23:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qEOa1-0000qZ-DL
 for grub-devel@gnu.org; Wed, 28 Jun 2023 02:23:05 -0400
Received: from mail-oa1-x2b.google.com ([2001:4860:4864:20::2b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qEOZz-0006NK-PK
 for grub-devel@gnu.org; Wed, 28 Jun 2023 02:23:05 -0400
Received: by mail-oa1-x2b.google.com with SMTP id
 586e51a60fabf-1b055511b85so1663260fac.2
 for <grub-devel@gnu.org>; Tue, 27 Jun 2023 23:23:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1687933382;
 x=1690525382; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=ezPLH3fxbe1EGpUXCtVfWNtS8ueb9kEVBCIg9C2KjEA=;
 b=odEY6LEytVTIo7brwe88rc5pnx777gm5RzzEL72aF2EV7eoR5MzS3flo0RorMhXD0D
 4NbbVMVRNagk1DtluSHoAJm7F8Ng4iGDi/UjDYfziVepExtXRbE85uEsA8Fs8qFj/Eh+
 WagQZGr6h8OFByxjtExUdjEm2fl8DdpVaCnlkKBgb7H+k/ypWGeS/bc/8c0Vf64mB4dK
 VZe7E1xAFp9K+GEziVkt4aAdh8VvwkxjL01rLpoMDGIXFWa7dTQHKb2/SQCENdjGUMwQ
 VjbYuuTqvYwnbmXUeVY90cuYpaMzQNXgS1DQrYPEp3f4hxpmxkiutSe+Wqre0AtNnDb8
 6bTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1687933382; x=1690525382;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=ezPLH3fxbe1EGpUXCtVfWNtS8ueb9kEVBCIg9C2KjEA=;
 b=E610WknM0oh46N7KzDG8xZYjwa9WFqh7Y6JpSXjfT68SIBtA89HZuB/xIur+lVJHzl
 l7SY+6j54b2ijlsM2UgSFS7PG6zEJHXdA/pHmq8DkeU0QVmkaDY4aHq7udJhvqZy28E0
 UFdzwpRFv+OvUc54MI8ihwwpDADlLokgfJra/VUV2W7EPrq1Fm+LlHP+sCvU8Dp9NWei
 or67Fy/kCXtwfdVgKRU4yygubFThccFnEEwIPEm+0SppVcmVxZfHEzWJJKoa8+5GHRjC
 iifVZ1SsX3lTKrmzDpcM0ZP8K/fDMS6ftMIO1UprrX50KEAKHRS1hqaBZwz9nxTzwsRm
 fPGg==
X-Gm-Message-State: AC+VfDzxxSo3M0jFr1glNiQXdZGkTcW9XUEEY6BN6NE2yfbqc8J0sHem
 RyzO4sqc7n4sMEplua8SRNJi5BEoiHJz/r+l9FxHlA==
X-Google-Smtp-Source: ACHHUZ6ltGU6BK7QXNS5/EPeKRFKIF7vlro0oIpLONR3Tv/90BzaSnBqs4mY/EHCptXdazUTCLmmyA==
X-Received: by 2002:a05:6870:7381:b0:1b0:3a8c:a7fe with SMTP id
 z1-20020a056870738100b001b03a8ca7femr5893603oam.30.1687933381993; 
 Tue, 27 Jun 2023 23:23:01 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 ld17-20020a0568702b1100b001a66847f5e4sm6038773oab.19.2023.06.27.23.22.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 27 Jun 2023 23:23:01 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH] efi: Fix formatting and remove unneeded parenthesis
Date: Wed, 28 Jun 2023 01:22:40 -0500
Message-Id: <20230628062240.417710-1-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2001:4860:4864:20::2b;
 envelope-from=development@efficientek.com; helo=mail-oa1-x2b.google.com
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
X-List-Received-Date: Wed, 28 Jun 2023 06:23:05 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/loader/efi/linux.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/grub-core/loader/efi/linux.c b/grub-core/loader/efi/linux.c
index 3a910b565007..43c4e2d3dcac 100644
--- a/grub-core/loader/efi/linux.c
+++ b/grub-core/loader/efi/linux.c
@@ -251,8 +251,8 @@ grub_linux_boot (void)
     return grub_errno;
 #endif
 
-  return (grub_arch_efi_linux_boot_image((grub_addr_t)kernel_addr,
-                                          kernel_size, linux_args));
+  return grub_arch_efi_linux_boot_image ((grub_addr_t) kernel_addr,
+					 kernel_size, linux_args);
 }
 
 static grub_err_t
-- 
2.34.1


