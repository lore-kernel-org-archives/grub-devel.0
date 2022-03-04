Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nQ1eI-0001kM-Uj
	for mharc-grub-devel@gnu.org; Fri, 04 Mar 2022 01:42:46 -0500
Received: from eggs.gnu.org ([209.51.188.92]:52028)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ehaouas@noos.fr>) id 1nQ1eF-0001hn-HD
 for grub-devel@gnu.org; Fri, 04 Mar 2022 01:42:43 -0500
Received: from smtp26.services.sfr.fr ([93.17.128.192]:61734)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ehaouas@noos.fr>) id 1nQ1eC-0005Py-Gz
 for grub-devel@gnu.org; Fri, 04 Mar 2022 01:42:43 -0500
X-mail-filterd: {"version":"1.3.4", "queueID":"4K8yvy0x6tz1LQKdK",
 "contextId":"fc0e5e0e-7656-4ccb-aa21-2e4b1969a7df"}
Received: from debian.numericable.fr (89-156-196-228.rev.numericable.fr
 [89.156.196.228])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by msfrf2606.sfr.fr (SMTP Server) with ESMTPS id 4K8yvy0x6tz1LQKdK;
 Fri,  4 Mar 2022 07:42:38 +0100 (CET)
X-mail-filterd: {"version":"1.3.4", "queueID":"4K8yvy0CqGz1LQKcv",
 "contextId":"5a322b9a-6ae7-4001-9432-74e35b897a4c"}
X-sfr-mailing: LEGIT
X-sfr-spamrating: 40
X-sfr-spam: not-spam
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=noos.fr; s=202006;
 t=1646376158; h=From:To:Cc:Subject:Date:In-Reply-To:References; bh=Rc+W53Ebyb
 R9v6bQrfsDd5D1YvKZZDM/57Zhe39WFgI=; b=eCeJ4lJ92TvsMvBzx1xIOegSj2SdKHwkeu0G/Y
 usHkMUT7egynLjADe0K9yax9gd1Y4kWf5LGbknkgqK8A/D8P7J6QxY1JSfNMUIVXp4Y88wNz3FL4
 X2FErgo7CBTMXaGtffiAuzzRNcfEdrNHJRURH2Ja6LB2PKdRfKApImcXbQ3JdAwCAMhaEFn8d+kn
 TKE9YLM5hLYwTWi9IRZdPdO3/Jpn0mskizqhUuusp/qEiQ12HjW3EetkR6kXlXzUXVXcTotkJvT6
 QOpJIXt6IzDuDGVps6Tr/Au+I4GNnap4iIxFoW0f98vchjoCY1p4AL2UQX11ROX+dZXNmEDEdxDQ
 ==
Received: from debian.numericable.fr (89-156-196-228.rev.numericable.fr
 [89.156.196.228])
 by msfrf2606.sfr.fr (SMTP Server) with ESMTP id 4K8yvy0CqGz1LQKcv;
 Fri,  4 Mar 2022 07:42:38 +0100 (CET)
Received: from debian.numericable.fr (89-156-196-228.rev.numericable.fr
 [89.156.196.228])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 (Authenticated sender: ehaouas@noos.fr)
 by msfrf2606.sfr.fr (SMTP Server) with ESMTPSA;
 Fri,  4 Mar 2022 07:42:37 +0100 (CET)
Authentication-Results: sfr.fr; auth=pass (LOGIN) smtp.auth=ehaouas@noos.fr
From: Elyes Haouas <ehaouas@noos.fr>
To: grub-devel@gnu.org
Cc: Elyes Haouas <ehaouas@noos.fr>
Subject: [PATCH 07/21] gfxmenu: Remove trailing whitespaces
Date: Fri,  4 Mar 2022 07:42:01 +0100
Message-Id: <20220304064215.2474-7-ehaouas@noos.fr>
X-Mailer: git-send-email 2.35.1
In-Reply-To: <20220304064215.2474-1-ehaouas@noos.fr>
References: <20220304064215.2474-1-ehaouas@noos.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=93.17.128.192; envelope-from=ehaouas@noos.fr;
 helo=smtp26.services.sfr.fr
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 04 Mar 2022 06:42:43 -0000

Signed-off-by: Elyes Haouas <ehaouas@noos.fr>
---
 grub-core/gfxmenu/gfxmenu.c               | 2 +-
 grub-core/gfxmenu/gui_circular_progress.c | 2 +-
 grub-core/gfxmenu/gui_label.c             | 2 +-
 grub-core/gfxmenu/gui_list.c              | 4 ++--
 grub-core/gfxmenu/gui_progress_bar.c      | 4 ++--
 grub-core/gfxmenu/theme_loader.c          | 2 +-
 grub-core/gfxmenu/view.c                  | 8 ++++----
 7 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/grub-core/gfxmenu/gfxmenu.c b/grub-core/gfxmenu/gfxmenu.c
index 8a17dda2c..72b39f90f 100644
--- a/grub-core/gfxmenu/gfxmenu.c
+++ b/grub-core/gfxmenu/gfxmenu.c
@@ -42,7 +42,7 @@ GRUB_MOD_LICENSE ("GPLv3+");
 
 static grub_gfxmenu_view_t cached_view;
 
-static void 
+static void
 grub_gfxmenu_viewer_fini (void *data __attribute__ ((unused)))
 {
 }
diff --git a/grub-core/gfxmenu/gui_circular_progress.c b/grub-core/gfxmenu/gui_circular_progress.c
index 7578bfbec..db1edb8f4 100644
--- a/grub-core/gfxmenu/gui_circular_progress.c
+++ b/grub-core/gfxmenu/gui_circular_progress.c
@@ -220,7 +220,7 @@ static void
 circprog_set_state (void *vself, int visible, int start,
 		    int current, int end)
 {
-  circular_progress_t self = vself;  
+  circular_progress_t self = vself;
   self->visible = visible;
   self->start = start;
   self->value = current;
diff --git a/grub-core/gfxmenu/gui_label.c b/grub-core/gfxmenu/gui_label.c
index 1c190542a..ffd50223c 100644
--- a/grub-core/gfxmenu/gui_label.c
+++ b/grub-core/gfxmenu/gui_label.c
@@ -160,7 +160,7 @@ static void
 label_set_state (void *vself, int visible, int start __attribute__ ((unused)),
 		 int current, int end __attribute__ ((unused)))
 {
-  grub_gui_label_t self = vself;  
+  grub_gui_label_t self = vself;
   self->value = -current;
   self->visible = visible;
   grub_free (self->text);
diff --git a/grub-core/gfxmenu/gui_list.c b/grub-core/gfxmenu/gui_list.c
index df334a6c5..2ccd4345f 100644
--- a/grub-core/gfxmenu/gui_list.c
+++ b/grub-core/gfxmenu/gui_list.c
@@ -118,7 +118,7 @@ get_num_shown_items (list_impl_t self)
   int boxpad = self->item_padding;
   int item_vspace = self->item_spacing;
   int item_height = self->item_height;
-  
+
   grub_gfxmenu_box_t box = self->menu_box;
   int box_top_pad = box->get_top_pad (box);
   int box_bottom_pad = box->get_bottom_pad (box);
@@ -353,7 +353,7 @@ draw_menu (list_impl_t self, int num_shown_items)
 
   grub_video_get_viewport (&oviewport.x, &oviewport.y,
 			   &oviewport.width, &oviewport.height);
-  grub_video_set_viewport (oviewport.x + boxpad, 
+  grub_video_set_viewport (oviewport.x + boxpad,
 			   oviewport.y + boxpad,
 			   oviewport.width - 2 * boxpad,
 			   oviewport.height - 2 * boxpad);
diff --git a/grub-core/gfxmenu/gui_progress_bar.c b/grub-core/gfxmenu/gui_progress_bar.c
index ace85a125..c4cd1859b 100644
--- a/grub-core/gfxmenu/gui_progress_bar.c
+++ b/grub-core/gfxmenu/gui_progress_bar.c
@@ -320,7 +320,7 @@ static void
 progress_bar_set_state (void *vself, int visible, int start,
 			int current, int end)
 {
-  grub_gui_progress_bar_t self = vself;  
+  grub_gui_progress_bar_t self = vself;
   self->visible = visible;
   self->start = start;
   self->value = current;
@@ -335,7 +335,7 @@ progress_bar_set_property (void *vself, const char *name, const char *value)
     {
       grub_free (self->template);
       if (grub_strcmp (value, "@TIMEOUT_NOTIFICATION_LONG@") == 0)
-	value 
+	value
 	  = _("The highlighted entry will be executed automatically in %ds.");
       else if (grub_strcmp (value, "@TIMEOUT_NOTIFICATION_MIDDLE@") == 0)
 	/* TRANSLATORS:  's' stands for seconds.
diff --git a/grub-core/gfxmenu/theme_loader.c b/grub-core/gfxmenu/theme_loader.c
index eae83086b..9eabf501a 100644
--- a/grub-core/gfxmenu/theme_loader.c
+++ b/grub-core/gfxmenu/theme_loader.c
@@ -419,7 +419,7 @@ read_expression (struct parsebuf *p)
   skip_whitespace (p);
   if (peek_char (p) == '"')
     {
-      /* Read as a quoted string.  
+      /* Read as a quoted string.
          The quotation marks are not included in the expression value.  */
       /* Skip opening quotation mark.  */
       read_char (p);
diff --git a/grub-core/gfxmenu/view.c b/grub-core/gfxmenu/view.c
index ad5e82b81..6358004b2 100644
--- a/grub-core/gfxmenu/view.c
+++ b/grub-core/gfxmenu/view.c
@@ -218,7 +218,7 @@ redraw_timeouts (struct grub_gfxmenu_view *view)
     }
 }
 
-void 
+void
 grub_gfxmenu_print_timeout (int timeout, void *data)
 {
   struct grub_gfxmenu_view *view = data;
@@ -233,7 +233,7 @@ grub_gfxmenu_print_timeout (int timeout, void *data)
     redraw_timeouts (view);
 }
 
-void 
+void
 grub_gfxmenu_clear_timeout (void *data)
 {
   struct grub_gfxmenu_view *view = data;
@@ -401,7 +401,7 @@ grub_gfxmenu_redraw_menu (grub_gfxmenu_view_t view)
     }
 }
 
-void 
+void
 grub_gfxmenu_set_chosen_entry (int entry, void *data)
 {
   grub_gfxmenu_view_t view = data;
@@ -423,7 +423,7 @@ grub_gfxmenu_draw_terminal_box (void)
 
   term_box->set_content_size (term_box, term_view->terminal_rect.width,
 			      term_view->terminal_rect.height);
-  
+
   term_box->draw (term_box,
 		  term_view->terminal_rect.x - term_box->get_left_pad (term_box),
 		  term_view->terminal_rect.y - term_box->get_top_pad (term_box));
-- 
2.35.1


