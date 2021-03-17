Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lMPte-0000VS-A0
	for mharc-grub-devel@gnu.org; Wed, 17 Mar 2021 02:43:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37306)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <egori@basealt.ru>) id 1lMPta-0000Sx-U8
 for grub-devel@gnu.org; Wed, 17 Mar 2021 02:43:08 -0400
Received: from air.basealt.ru ([194.107.17.39]:44282)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <egori@basealt.ru>) id 1lMPtW-0000Od-Ng
 for grub-devel@gnu.org; Wed, 17 Mar 2021 02:43:06 -0400
Received: by air.basealt.ru (Postfix, from userid 490)
 id 6CE5D589432; Wed, 17 Mar 2021 06:42:57 +0000 (UTC)
Received: from ideapad5.malta.altlinux.ru (obninsk.basealt.ru [217.15.195.17])
 by air.basealt.ru (Postfix) with ESMTPSA id 53226589428;
 Wed, 17 Mar 2021 06:42:55 +0000 (UTC)
From: egori@basealt.ru
To: grub-devel@gnu.org
Cc: Egor Ignatov <egori@altlinux.org>
Subject: [PATCH v2] password: Fix backspace in username prompt
Date: Wed, 17 Mar 2021 09:42:55 +0300
Message-Id: <20210317064255.6548-1-egori@basealt.ru>
X-Mailer: git-send-email 2.25.4
In-Reply-To: <20210304154134.565456-1-egori@basealt.ru>
References: <20210304154134.565456-1-egori@basealt.ru>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=194.107.17.39; envelope-from=egori@basealt.ru;
 helo=air.basealt.ru
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 17 Mar 2021 06:43:08 -0000

From: Egor Ignatov <egori@altlinux.org>

Make backspace work in superuser login prompt.

The problem was that bidi logical to visual ignored BN type,
so you couldn't print control characters.

Resolves: #60114
Signed-off-by: Egor Ignatov <egori@altlinux.org>
---
 grub-core/normal/charset.c | 1 +
 grub-core/term/gfxterm.c   | 9 ++++++++-
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/grub-core/normal/charset.c b/grub-core/normal/charset.c
index 4dfcc3107..77073c12f 100644
--- a/grub-core/normal/charset.c
+++ b/grub-core/normal/charset.c
@@ -931,6 +931,7 @@ grub_bidi_line_logical_to_visual (const grub_uint32_t *logical,
 	    pop_stack ();
 	    break;
 	  case GRUB_BIDI_TYPE_BN:
+	    visual_len++;
 	    break;
 	  case GRUB_BIDI_TYPE_R:
 	  case GRUB_BIDI_TYPE_AL:
diff --git a/grub-core/term/gfxterm.c b/grub-core/term/gfxterm.c
index af7c090a3..5b0660cd2 100644
--- a/grub-core/term/gfxterm.c
+++ b/grub-core/term/gfxterm.c
@@ -847,7 +847,14 @@ grub_gfxterm_putchar (struct grub_term_output *term,
         {
         case '\b':
           if (virtual_screen.cursor_x > 0)
-            virtual_screen.cursor_x--;
+            {
+              virtual_screen.cursor_x--;
+            }
+          else if (virtual_screen.cursor_y > 0)
+            {
+              virtual_screen.cursor_y--;
+              virtual_screen.cursor_x = virtual_screen.columns-2;
+            }
           break;
 
         case '\n':
-- 
2.25.4


