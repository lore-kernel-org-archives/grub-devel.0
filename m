Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lHq6j-0004Re-DU
	for mharc-grub-devel@gnu.org; Thu, 04 Mar 2021 10:41:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:46490)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <egori@basealt.ru>) id 1lHq6i-0004QT-8S
 for grub-devel@gnu.org; Thu, 04 Mar 2021 10:41:44 -0500
Received: from air.basealt.ru ([194.107.17.39]:54906)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <egori@basealt.ru>) id 1lHq6g-0006kN-5L
 for grub-devel@gnu.org; Thu, 04 Mar 2021 10:41:44 -0500
Received: by air.basealt.ru (Postfix, from userid 490)
 id 062DA589432; Thu,  4 Mar 2021 15:41:37 +0000 (UTC)
Received: from ideapad5.malta.altlinux.ru (obninsk.basealt.ru [217.15.195.17])
 by air.basealt.ru (Postfix) with ESMTPSA id 5CC91589421;
 Thu,  4 Mar 2021 15:41:36 +0000 (UTC)
From: Egor Ignatov <egori@basealt.ru>
To: grub-devel@gnu.org
Cc: Egor Ignatov <egori@altlinux.org>
Subject: [PATCH] password: Fix backspace in username prompt
Date: Thu,  4 Mar 2021 18:41:34 +0300
Message-Id: <20210304154134.565456-1-egori@basealt.ru>
X-Mailer: git-send-email 2.25.4
In-Reply-To: <c8ac95ae-26c8-cb52-2300-34e4bb4ad4c8@basealt.ru>
References: <c8ac95ae-26c8-cb52-2300-34e4bb4ad4c8@basealt.ru>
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
X-List-Received-Date: Thu, 04 Mar 2021 15:41:44 -0000

From: Egor Ignatov <egori@altlinux.org>

Make backspace work in superuser login prompt.

The problem was that bidi logical to visual ignored BN type,
so you couldn't print control characters.

Use grub_printf() 3 times, because if you print "\b \b" at
once the cursor will get stuck on the second last character.

Resolves: #60114
Signed-off-by: Egor Ignatov <egori@altlinux.org>
---
 grub-core/normal/auth.c    | 10 +++++++++-
 grub-core/normal/charset.c |  1 +
 grub-core/term/gfxterm.c   |  9 ++++++++-
 3 files changed, 18 insertions(+), 2 deletions(-)

diff --git a/grub-core/normal/auth.c b/grub-core/normal/auth.c
index 6be678c0d..cf57a1b7e 100644
--- a/grub-core/normal/auth.c
+++ b/grub-core/normal/auth.c
@@ -177,7 +177,15 @@ grub_username_get (char buf[], unsigned buf_size)
 	  if (cur_len)
 	    {
 	      cur_len--;
-	      grub_printf ("\b \b");
+	      /* NOTE(egori@altlinux.org):
+		 grub_printf used 3 times, because for some reason
+		 (line wrapping I guess) if you print "\b \b" at once
+		 the backspace key doesn't work on the second last
+		 character.
+	      */
+	      grub_printf ("\b");
+	      grub_printf (" ");
+	      grub_printf ("\b");
 	    }
 	  continue;
 	}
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


