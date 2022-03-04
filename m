Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nQ1eu-00023P-Iv
	for mharc-grub-devel@gnu.org; Fri, 04 Mar 2022 01:43:24 -0500
Received: from eggs.gnu.org ([209.51.188.92]:52204)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ehaouas@noos.fr>) id 1nQ1eU-0001sU-8N
 for grub-devel@gnu.org; Fri, 04 Mar 2022 01:43:07 -0500
Received: from smtp26.services.sfr.fr ([93.17.128.192]:54470)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ehaouas@noos.fr>) id 1nQ1eQ-0005RT-SQ
 for grub-devel@gnu.org; Fri, 04 Mar 2022 01:42:57 -0500
X-mail-filterd: {"version":"1.3.4", "queueID":"4K8yw15XFcz1LQKdC",
 "contextId":"d9a4a974-cd19-4b5d-b6ac-a70065dc83fa"}
Received: from debian.numericable.fr (89-156-196-228.rev.numericable.fr
 [89.156.196.228])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by msfrf2606.sfr.fr (SMTP Server) with ESMTPS id 4K8yw15XFcz1LQKdC;
 Fri,  4 Mar 2022 07:42:41 +0100 (CET)
X-mail-filterd: {"version":"1.3.4", "queueID":"4K8yw14c84z1LQKdR",
 "contextId":"c10fdb0f-0f29-454e-ad59-58a17798293f"}
X-sfr-mailing: LEGIT
X-sfr-spamrating: 40
X-sfr-spam: not-spam
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=noos.fr; s=202006;
 t=1646376161; h=From:To:Cc:Subject:Date:In-Reply-To:References; bh=o0yDtUxjp0
 3pLjsw5Pz7uc10xG6C538wTpQXlLx3TrE=; b=DQTyiKHvgfwXMJSiZd/Yzwhe4PNRK3FUPBt1eM
 TNOAUBANy+OfPHhFFVHEOjSfLUPK4ly/bQjSvNGzTjYIbqTAKfuzQ3wwPH9Gr1DFWUzU46me8GI9
 GVgcAAGTtvaEj2kExPDvCHgFH/QnB6+OvXm+szZGLuuXvCQosbwmdwthjPxvRmgBbIZXTQpQf7SQ
 OOVJQDl+TIJCeIlhcizUKBK3/mLJKgU5x48MshCWjAGhcVaAvqRPWKCx7/WWGv58endn0KJcLDK1
 dJ0RUiMq7XMSVWAaJ1xXbMsZH9nsCxCuvP72nbB20crVFg+yyJY5fs6Re4BA9DuJOLO7QTL47oeQ
 ==
Received: from debian.numericable.fr (89-156-196-228.rev.numericable.fr
 [89.156.196.228])
 by msfrf2606.sfr.fr (SMTP Server) with ESMTP id 4K8yw14c84z1LQKdR;
 Fri,  4 Mar 2022 07:42:41 +0100 (CET)
Received: from debian.numericable.fr (89-156-196-228.rev.numericable.fr
 [89.156.196.228])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 (Authenticated sender: ehaouas@noos.fr)
 by msfrf2606.sfr.fr (SMTP Server) with ESMTPSA;
 Fri,  4 Mar 2022 07:42:41 +0100 (CET)
Authentication-Results: sfr.fr; auth=pass (LOGIN) smtp.auth=ehaouas@noos.fr
From: Elyes Haouas <ehaouas@noos.fr>
To: grub-devel@gnu.org
Cc: Elyes Haouas <ehaouas@noos.fr>
Subject: [PATCH 18/21] tests: Remove trailing whitespaces
Date: Fri,  4 Mar 2022 07:42:12 +0100
Message-Id: <20220304064215.2474-18-ehaouas@noos.fr>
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
X-List-Received-Date: Fri, 04 Mar 2022 06:43:10 -0000

Signed-off-by: Elyes Haouas <ehaouas@noos.fr>
---
 grub-core/tests/cmdline_cat_test.c |  8 ++++----
 grub-core/tests/gfxterm_menu.c     |  6 +++---
 grub-core/tests/shift_test.c       |  2 +-
 grub-core/tests/signature_test.c   | 12 ++++++------
 grub-core/tests/video_checksum.c   | 12 ++++++------
 5 files changed, 20 insertions(+), 20 deletions(-)

diff --git a/grub-core/tests/cmdline_cat_test.c b/grub-core/tests/cmdline_cat_test.c
index baea7688a..4748d1bb0 100644
--- a/grub-core/tests/cmdline_cat_test.c
+++ b/grub-core/tests/cmdline_cat_test.c
@@ -60,7 +60,7 @@ get_test_txt (grub_size_t *sz)
   return grub_strdup (testfile);
 }
 
-struct grub_procfs_entry test_txt = 
+struct grub_procfs_entry test_txt =
 {
   .name = "test.txt",
   .get_contents = get_test_txt
@@ -91,14 +91,14 @@ cmdline_cat_test (void)
     }
 
   grub_procfs_register ("test.txt", &test_txt);
-  
+
   for (i = 0; i < GRUB_TEST_VIDEO_SMALL_N_MODES; i++)
     {
       grub_video_capture_start (&grub_test_video_modes[i],
 				grub_video_fbstd_colors,
 				grub_test_video_modes[i].number_of_colors);
-      grub_terminal_input_fake_sequence ((int []) 
-					 {  'c', 'a', 't', ' ', 
+      grub_terminal_input_fake_sequence ((int [])
+					 {  'c', 'a', 't', ' ',
 					     '(', 'p', 'r', 'o', 'c', ')',
 					     '/', 't', 'e', 's', 't', '.',
 					     't', 'x', 't', '\n',
diff --git a/grub-core/tests/gfxterm_menu.c b/grub-core/tests/gfxterm_menu.c
index 12836fb96..ea4352703 100644
--- a/grub-core/tests/gfxterm_menu.c
+++ b/grub-core/tests/gfxterm_menu.c
@@ -63,7 +63,7 @@ get_test_cfg (grub_size_t *sz)
   return grub_strdup (testfile);
 }
 
-struct grub_procfs_entry test_cfg = 
+struct grub_procfs_entry test_cfg =
 {
   .name = "test.cfg",
   .get_contents = get_test_cfg
@@ -73,7 +73,7 @@ struct
 {
   const char *name;
   const char *var;
-  const char *val;  
+  const char *val;
 } tests[] =
   {
     { "gfxterm_menu", NULL, NULL },
@@ -121,7 +121,7 @@ gfxterm_menu (void)
     }
 
   grub_procfs_register ("test.cfg", &test_cfg);
-  
+
   for (j = 0; j < ARRAY_SIZE (tests); j++)
     for (i = 0; i < GRUB_TEST_VIDEO_SMALL_N_MODES; i++)
       {
diff --git a/grub-core/tests/shift_test.c b/grub-core/tests/shift_test.c
index 4120f520a..3d0110a06 100644
--- a/grub-core/tests/shift_test.c
+++ b/grub-core/tests/shift_test.c
@@ -99,7 +99,7 @@ arithmetic_right_shift64 (grub_uint64_t v, int s)
   if (get_bit64 (v, 63))
     for (i -= s; i < 64; i++)
 	r = set_bit64 (r, i);
-    
+
   return r;
 }
 
diff --git a/grub-core/tests/signature_test.c b/grub-core/tests/signature_test.c
index aa49393a4..07a913a62 100644
--- a/grub-core/tests/signature_test.c
+++ b/grub-core/tests/signature_test.c
@@ -40,7 +40,7 @@ get_hi_dsa_sig (grub_size_t *sz)
   return ret;
 }
 
-static struct grub_procfs_entry hi_dsa_sig_entry = 
+static struct grub_procfs_entry hi_dsa_sig_entry =
 {
   .name = "hi_dsa.sig",
   .get_contents = get_hi_dsa_sig
@@ -57,7 +57,7 @@ get_hi_dsa_pub (grub_size_t *sz)
   return ret;
 }
 
-static struct grub_procfs_entry hi_dsa_pub_entry = 
+static struct grub_procfs_entry hi_dsa_pub_entry =
 {
   .name = "hi_dsa.pub",
   .get_contents = get_hi_dsa_pub
@@ -74,7 +74,7 @@ get_hi_rsa_sig (grub_size_t *sz)
   return ret;
 }
 
-static struct grub_procfs_entry hi_rsa_sig_entry = 
+static struct grub_procfs_entry hi_rsa_sig_entry =
 {
   .name = "hi_rsa.sig",
   .get_contents = get_hi_rsa_sig
@@ -91,7 +91,7 @@ get_hi_rsa_pub (grub_size_t *sz)
   return ret;
 }
 
-static struct grub_procfs_entry hi_rsa_pub_entry = 
+static struct grub_procfs_entry hi_rsa_pub_entry =
 {
   .name = "hi_rsa.pub",
   .get_contents = get_hi_rsa_pub
@@ -104,7 +104,7 @@ get_hi (grub_size_t *sz)
   return grub_strdup ("hi\n");
 }
 
-struct grub_procfs_entry hi = 
+struct grub_procfs_entry hi =
 {
   .name = "hi",
   .get_contents = get_hi
@@ -117,7 +117,7 @@ get_hj (grub_size_t *sz)
   return grub_strdup ("hj\n");
 }
 
-struct grub_procfs_entry hj = 
+struct grub_procfs_entry hj =
 {
   .name = "hj",
   .get_contents = get_hj
diff --git a/grub-core/tests/video_checksum.c b/grub-core/tests/video_checksum.c
index 44d081069..39053e0eb 100644
--- a/grub-core/tests/video_checksum.c
+++ b/grub-core/tests/video_checksum.c
@@ -499,9 +499,9 @@ write_time (void)
 
   cur = grub_util_get_cpu_time_ms ();
   grub_snprintf (buf, sizeof (buf), "%s_%dx%dx%s:%d: %" PRIuGRUB_UINT64_T " ms\n",
-		 basename, 			
+		 basename,
 		 capt_mode_info.width,
-		 capt_mode_info.height, 
+		 capt_mode_info.height,
 		 grub_video_checksum_get_modename (), ctr,
 		 cur - prev);
   prev = cur;
@@ -605,9 +605,9 @@ checksum (void)
   if (!checksums || ctr >= nchk)
     {
       grub_test_assert (0, "Unexpected checksum %s_%dx%dx%s:%d: 0x%x",
-			basename, 			
+			basename,
 			capt_mode_info.width,
-			capt_mode_info.height, 
+			capt_mode_info.height,
 			grub_video_checksum_get_modename (), ctr, crc);
     }
   else if (crc != checksums[ctr])
@@ -628,7 +628,7 @@ checksum (void)
     }
 #endif
 #ifdef GRUB_MACHINE_EMU
-  char *name = grub_xasprintf ("%s_%dx%dx%s_%d.bmp", basename, 
+  char *name = grub_xasprintf ("%s_%dx%dx%s_%d.bmp", basename,
 			       capt_mode_info.width,
 			       capt_mode_info.height,
 			       grub_video_checksum_get_modename (),
@@ -785,7 +785,7 @@ grub_test_use_gfxterm (void)
     }
 
   if (gfxterm->init (gfxterm))
-    { 
+    {
       grub_test_assert (0, "terminal `%s' failed: %s", "gfxterm", grub_errmsg);
       return 1;
     }
-- 
2.35.1


