Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pzTmU-0002VW-AJ
	for mharc-grub-devel@gnu.org; Wed, 17 May 2023 22:54:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <git@xen0n.name>) id 1pzTmS-0002VM-OS
 for grub-devel@gnu.org; Wed, 17 May 2023 22:54:16 -0400
Received: from mail.xen0n.name ([115.28.160.31] helo=mailbox.box.xen0n.name)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <git@xen0n.name>) id 1pzTmQ-0001Sa-CF
 for grub-devel@gnu.org; Wed, 17 May 2023 22:54:16 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=xen0n.name; s=mail;
 t=1684378443; bh=4P03Fs6KQaxjcHme8HgYArDMct0Jyrbbu5ew1I9sfHc=;
 h=From:To:Cc:Subject:Date:From;
 b=pQkqpdb/Z6uYnGJS2sqeg5gFbZX5OckzCKTGoYJG0rPq714+QZDZ2btJnGaCptNCK
 zfussDqX/bgSAvYIeJqHou4wKJFjEbjI7BAHOBkj3nb3oDvoq0kFqamB8loKJ/bpVM
 wGGRvLKiOwLmwlJZrWdgReE9F8T6+bSOtWxWSV1Y=
Received: from ld50.lan (unknown [101.228.138.124])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mailbox.box.xen0n.name (Postfix) with ESMTPSA id 371EC600D4;
 Thu, 18 May 2023 10:54:03 +0800 (CST)
From: WANG Xuerui <git@xen0n.name>
To: Xiaotian Wu <wuxiaotian@loongson.cn>,
 Daniel Kiper <daniel.kiper@oracle.com>
Cc: WANG Xuerui <git@xen0n.name>,
	grub-devel@gnu.org
Subject: [PATCH] loongarch: Avoid undefined behavior when popping from an
 empty reloc stack
Date: Thu, 18 May 2023 10:52:57 +0800
Message-Id: <20230518025257.3011532-1-git@xen0n.name>
X-Mailer: git-send-email 2.40.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=115.28.160.31; envelope-from=git@xen0n.name;
 helo=mailbox.box.xen0n.name
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Thu, 18 May 2023 02:54:17 -0000

The return value of grub_loongarch64_stack_pop is unsigned, so -1 should
not be used in the first place. Replacing with 0 is enough to avoid the
UB in this edge case.

Technically though, proper error handling is needed throughout the
management of the reloc stack, so no unexpected behavior will happen
even in case of malformed object code input (right now, pushes become
no-ops when the stack is full, and garbage results if the stack does not
contain enough operands for an op). The refactor would touch some more
places so would be best done in a separate series.

Fixes: CID 407777
Fixes: CID 407778

Signed-off-by: WANG Xuerui <git@xen0n.name>
---
 grub-core/kern/loongarch64/dl_helper.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/kern/loongarch64/dl_helper.c b/grub-core/kern/loongarch64/dl_helper.c
index e8ec1219f..cda1a53c8 100644
--- a/grub-core/kern/loongarch64/dl_helper.c
+++ b/grub-core/kern/loongarch64/dl_helper.c
@@ -46,7 +46,7 @@ static grub_uint64_t
 grub_loongarch64_stack_pop (grub_loongarch64_stack_t stack)
 {
   if (stack->top == -1)
-    return -1;
+    return 0;
   return stack->data[stack->top--];
 }
 
-- 
2.40.0


