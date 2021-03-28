Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lQeDi-0000s9-Jx
	for mharc-grub-devel@gnu.org; Sun, 28 Mar 2021 18:49:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60182)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <raj.khem@gmail.com>)
 id 1lQeDg-0000rn-Up
 for grub-devel@gnu.org; Sun, 28 Mar 2021 18:49:20 -0400
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c]:35513)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <raj.khem@gmail.com>)
 id 1lQeDf-0001rq-At
 for grub-devel@gnu.org; Sun, 28 Mar 2021 18:49:20 -0400
Received: by mail-pj1-x102c.google.com with SMTP id
 il9-20020a17090b1649b0290114bcb0d6c2so6825846pjb.0
 for <grub-devel@gnu.org>; Sun, 28 Mar 2021 15:49:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=8ZKbzwJyorTEsOHijlmJFJYfRDFtSUtgVxSZz1AVHgQ=;
 b=LwmbJND58glbtQJ5XubtLJC0e+BjYjuSHy09Z+uxAM1kIzRpDwshYWcYsZDleWe44Z
 1/dHuGl4kDPCsZ9XwjalaJPC3g+ccqq0GaLrMbXpderjrrbsIkTLTwz11vKzVUgZxfkn
 CTqLelxr7tTy6/YCcduVvUL2a0tdBZQT+QEpepzRGC+lTEI0Fd6egjlKrEKct3+JH9Tk
 4tMSW3zI4whiReH6LQvg3vTk8sqstMAFf/oBve+seinfHC7MUoZeV+m2cYvY+DDtQZ5X
 aMSLpqhrmeIc8rFE7glgALqVcBfeqfOAUmypzHJDlk5TSOHl2oqGMXHxNFXwNjmSmKqi
 qxHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=8ZKbzwJyorTEsOHijlmJFJYfRDFtSUtgVxSZz1AVHgQ=;
 b=cEbQgqnkWM4/tkmpVtzmp6YpqjvBjmDtHF4aht0jOwnHTUWskg0xerrbKRXYfDtyq0
 Bp390oNODsQq4AeFYxKQn03jYpIEMrXZTJff6qcqm/di1CW0x60GiKPU1ZQPdBdVFEV0
 Y/gdD6Gvw/3Pus/VyrswFpULLj47ZxnIfP1W6gS470TRmajTzGgeQxp8RLOD2VtyIoId
 GlAZz3vDkOO8x1RTB4lWdxnHn3mvgGinnSG3nP0JkM0+K3DijpTiIH9ALDm89aQfDMKU
 OMcMd+6yoEbGe8SefWgE8UdIBQGSuTYBlZYmxhpACr2DaGeaMJxQNpevFOZkHqnL6Q4D
 VtRg==
X-Gm-Message-State: AOAM530RrURvZqs0QiEwj333jfF85mBitk7YFfyUHRVHoiHm/1AhuWjP
 Sp0ntGrkGL0gsqDVmvuY8NkscNxeUGiHhA==
X-Google-Smtp-Source: ABdhPJxy2EUlx+0/FfDqnc8qgKajp1oGa/k3dvmjrSX9/iCZPfE8MMwYnop04pDPg/BuRn2sHCqOBQ==
X-Received: by 2002:a17:90b:515:: with SMTP id
 r21mr23434115pjz.42.1616971757607; 
 Sun, 28 Mar 2021 15:49:17 -0700 (PDT)
Received: from apollo.hsd1.ca.comcast.net ([2601:646:9200:a0f0::ae20])
 by smtp.gmail.com with ESMTPSA id 76sm15729734pfw.156.2021.03.28.15.49.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 28 Mar 2021 15:49:17 -0700 (PDT)
From: Khem Raj <raj.khem@gmail.com>
To: grub-devel@gnu.org
Cc: Khem Raj <raj.khem@gmail.com>, Andreas Schwab <schwab@suse.de>,
 Daniel Kiper <daniel.kiper@oracle.com>, Chester Lin <clin@suse.com>,
 Nikita Ermakov <arei@altlinux.org>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PATCH] RISC-V: Restore the typcast to 64bit type
Date: Sun, 28 Mar 2021 15:49:13 -0700
Message-Id: <20210328224913.799167-1-raj.khem@gmail.com>
X-Mailer: git-send-email 2.31.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102c;
 envelope-from=raj.khem@gmail.com; helo=mail-pj1-x102c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-List-Received-Date: Sun, 28 Mar 2021 22:49:21 -0000

this makes the type promotions clear and explicit
It was already typecasted to long but was accidentally dropped in [1]
which stated to cause failures on riscv32 as reported in [2]

[1] https://git.savannah.gnu.org/cgit/grub.git/commit/?id=2bf40e9e5be9808b17852e688eead87acff14420
[2] https://savannah.gnu.org/bugs/index.php?60283

Signed-off-by: Khem Raj <raj.khem@gmail.com>
Cc: Andreas Schwab <schwab@suse.de>
Cc: Daniel Kiper <daniel.kiper@oracle.com>
Cc: Chester Lin <clin@suse.com>
Cc: Nikita Ermakov <arei@altlinux.org>
Cc: Alistair Francis <alistair.francis@wdc.com>
---
 util/grub-mkimagexx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/util/grub-mkimagexx.c b/util/grub-mkimagexx.c
index 00f49ccaa..ac677d03d 100644
--- a/util/grub-mkimagexx.c
+++ b/util/grub-mkimagexx.c
@@ -1242,7 +1242,7 @@ SUFFIX (relocate_addrs) (Elf_Ehdr *e, struct section_metadata *smd,
 		  */
 
 		 sym_addr += addend;
-		 off = sym_addr - target_section_addr - offset - image_target->vaddr_offset;
+		 off = (grub_int64_t)sym_addr - target_section_addr - offset - image_target->vaddr_offset;
 
 		 switch (ELF_R_TYPE (info))
 		   {
-- 
2.31.1


