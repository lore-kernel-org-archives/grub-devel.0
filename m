Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1T9uaO-00080Z-P0
	for mharc-grub-devel@gnu.org; Fri, 07 Sep 2012 05:10:48 -0400
Received: from eggs.gnu.org ([208.118.235.92]:52935)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1T9uaH-0007ho-3l
	for grub-devel@gnu.org; Fri, 07 Sep 2012 05:10:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1T9uaA-0003no-TX
	for grub-devel@gnu.org; Fri, 07 Sep 2012 05:10:41 -0400
Received: from mail-vb0-f41.google.com ([209.85.212.41]:35287)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1T9uaA-0003nd-NV
	for grub-devel@gnu.org; Fri, 07 Sep 2012 05:10:34 -0400
Received: by vbkv13 with SMTP id v13so3361236vbk.0
	for <grub-devel@gnu.org>; Fri, 07 Sep 2012 02:10:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=sender:from:to:cc:subject:date:message-id:x-mailer;
	bh=2uj+/z/6dYczW/msSZgTCetw7bbEr5p+5eLq0J+Zyws=;
	b=VhSqWAjhUe48JWEB7a51PzcSYoktyRwuQ0KOQRZ80WtcIP3vZB2E/aASdDM333RZ2H
	Ec06Oq8EGug4MUFiidhlFuvQ/m2lmHWptnFSmQ6RYUjVRL+jt0PJYCFr1XsnLjjIuakY
	8mPEagN0XPd96As3BMgvQvPp+vb9ksIOfkDLwi/j2vTE3QUwZwueV4ovccvcsozWEsy2
	Ey9hIND0ylUY18e8VnlcoQ6JVHLGqpfeMfdumGpGHfB/cxdmJ6x4LLYsZdUEA8nXXAi2
	MZEre2Tg8YTe6GY6tdUNIvLnTm85UA3iYYz4hjiVGAQNmNLQMMJ7jiBnBxu9w5TwKiJ1
	oQwQ==
Received: by 10.221.2.2 with SMTP id ns2mr6200992vcb.74.1347009034022;
	Fri, 07 Sep 2012 02:10:34 -0700 (PDT)
Received: from localhost.localdomain ([130.57.30.250])
	by mx.google.com with ESMTPS id da9sm3143746vdc.11.2012.09.07.02.10.31
	(version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 07 Sep 2012 02:10:33 -0700 (PDT)
Sender: =?UTF-8?B?5by15paH6I+v?= <mchang.novell@gmail.com>
From: Michael Chang <mchang@suse.com>
To: grub-devel@gnu.org
Subject: [PATCH 1/2] Fix terminal-box not displaying background
Date: Fri,  7 Sep 2012 17:08:14 +0800
Message-Id: <1347008895-30048-1-git-send-email-mchang@suse.com>
X-Mailer: git-send-email 1.7.3.4
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.212.41
Cc: Michael Chang <mchang@suse.com>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 07 Sep 2012 09:10:46 -0000

This patch fixes the terminal-box's background (center image) not
update with terminal window's dirty area updates. If black is set
as font's background color, as it is designated as transparent
color, the terminal-box background will be displayed instead of
black color.

This makes terminal windows's background theme-able.

Signed-off-by: Michael Chang <mchang@suse.com>
---
 grub-core/gfxmenu/view.c       |    2 ++
 grub-core/gfxmenu/widget-box.c |    7 +++++++
 grub-core/term/gfxterm.c       |   15 ++++++++++++++-
 include/grub/gfxterm.h         |    1 +
 include/grub/gfxwidgets.h      |    1 +
 5 files changed, 25 insertions(+), 1 deletions(-)

diff --git a/grub-core/gfxmenu/view.c b/grub-core/gfxmenu/view.c
index 9023fd3..81c696d 100644
--- a/grub-core/gfxmenu/view.c
+++ b/grub-core/gfxmenu/view.c
@@ -356,6 +356,8 @@ grub_gfxmenu_draw_terminal_box (void)
   term_box->draw (term_box,
 		  term_rect.x - term_box->get_left_pad (term_box),
 		  term_rect.y - term_box->get_top_pad (term_box));
+
+  bitmap_hook = term_box->get_center_scaled_pixmap(term_box);
 }
 
 static void
diff --git a/grub-core/gfxmenu/widget-box.c b/grub-core/gfxmenu/widget-box.c
index 18e2ef4..fe1a1ee 100644
--- a/grub-core/gfxmenu/widget-box.c
+++ b/grub-core/gfxmenu/widget-box.c
@@ -172,6 +172,12 @@ set_content_size (grub_gfxmenu_box_t self,
     return;
 }
 
+static struct grub_video_bitmap*
+get_center_scaled_pixmap (grub_gfxmenu_box_t self)
+{
+  return (self->scaled_pixmaps[BOX_PIXMAP_CENTER]);
+}
+
 static int
 get_border_width (grub_gfxmenu_box_t self)
 {
@@ -329,6 +335,7 @@ grub_gfxmenu_create_box (const char *pixmaps_prefix,
 
   box->draw = draw;
   box->set_content_size = set_content_size;
+  box->get_center_scaled_pixmap = get_center_scaled_pixmap;
   box->get_border_width = get_border_width;
 
   box->get_left_pad = get_left_pad;
diff --git a/grub-core/term/gfxterm.c b/grub-core/term/gfxterm.c
index c995b84..ecb8e22 100644
--- a/grub-core/term/gfxterm.c
+++ b/grub-core/term/gfxterm.c
@@ -111,6 +111,7 @@ struct grub_gfxterm_window
 
 static struct grub_video_render_target *render_target;
 void (*grub_gfxterm_decorator_hook) (void) = NULL;
+struct grub_video_bitmap *bitmap_hook = NULL;
 static struct grub_gfxterm_window window;
 static struct grub_virtual_screen virtual_screen;
 static grub_gfxterm_repaint_callback_t repaint_callback;
@@ -347,6 +348,7 @@ grub_gfxterm_fullscreen (void)
     font_name = "";   /* Allow fallback to any font.  */
 
   grub_gfxterm_decorator_hook = NULL;
+  bitmap_hook = NULL;
 
   return grub_gfxterm_set_window (GRUB_VIDEO_RENDER_TARGET_DISPLAY,
 				  0, 0, mode_info.width, mode_info.height,
@@ -425,6 +427,17 @@ redraw_screen_rect (unsigned int x, unsigned int y,
                            (unsigned *) &saved_view.height);
   grub_video_set_viewport (window.x, window.y, window.width, window.height);
 
+  if (bitmap_hook)
+    {
+      /* Render bitmap as background.  */
+      grub_video_blit_bitmap (bitmap_hook, GRUB_VIDEO_BLIT_REPLACE, x, y,
+                              x - virtual_screen.offset_x,
+                              y - virtual_screen.offset_y,
+                              width, height);
+      blend_text_bg = 1;
+
+    }
+
   if (bitmap)
     {
       /* Render bitmap as background.  */
@@ -472,7 +485,7 @@ redraw_screen_rect (unsigned int x, unsigned int y,
 	  grub_video_fill_rect (color, x, ty, width, h);
         }
     }
-  else
+  else if (!bitmap_hook)
     {
       /* Render background layer.  */
       color = virtual_screen.bg_color_display;
diff --git a/include/grub/gfxterm.h b/include/grub/gfxterm.h
index 3fc8d92..61e001a 100644
--- a/include/grub/gfxterm.h
+++ b/include/grub/gfxterm.h
@@ -38,5 +38,6 @@ void grub_gfxterm_set_repaint_callback (grub_gfxterm_repaint_callback_t func);
 void EXPORT_FUNC (grub_gfxterm_schedule_repaint) (void);
 
 extern void (*EXPORT_VAR (grub_gfxterm_decorator_hook)) (void);
+extern struct grub_video_bitmap *EXPORT_VAR(bitmap_hook);
 
 #endif /* ! GRUB_GFXTERM_HEADER */
diff --git a/include/grub/gfxwidgets.h b/include/grub/gfxwidgets.h
index 8ce666c..9cecf0e 100644
--- a/include/grub/gfxwidgets.h
+++ b/include/grub/gfxwidgets.h
@@ -36,6 +36,7 @@ struct grub_gfxmenu_box
   void (*draw) (grub_gfxmenu_box_t self, int x, int y);
   void (*set_content_size) (grub_gfxmenu_box_t self,
                             int width, int height);
+  struct grub_video_bitmap* (*get_center_scaled_pixmap) (grub_gfxmenu_box_t self);
   int (*get_border_width) (grub_gfxmenu_box_t self);
   int (*get_left_pad) (grub_gfxmenu_box_t self);
   int (*get_top_pad) (grub_gfxmenu_box_t self);
-- 
1.7.3.4


