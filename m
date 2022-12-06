Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p2aCR-00011w-Ov
	for mharc-grub-devel@gnu.org; Tue, 06 Dec 2022 10:49:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scholz@novelsense.com>)
 id 1p2aCQ-0000zg-9o
 for grub-devel@gnu.org; Tue, 06 Dec 2022 10:49:38 -0500
Received: from mo4-p02-ob.smtp.rzone.de ([85.215.255.84])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scholz@novelsense.com>)
 id 1p2aCO-0004kW-76
 for grub-devel@gnu.org; Tue, 06 Dec 2022 10:49:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1670341760;
 s=strato-dkim-0002; d=novelsense.com;
 h=References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Cc:Date:
 From:Subject:Sender;
 bh=Uz683Ik1MjNubFZmJpxJ1vNH8clk61ingBMKIV1DR5U=;
 b=csdLfLW1VTBXgBuX1HojKVvMgt9/maJ0LgRlh15HgZoW4S9Agj58WwcgMGcI6D+z+o
 QfCMHrX27OAoSKP+fK7b576xH2Jw2bfaFWKNDxVycBGeiIPZmYPnoCbZK028iEP8RPlu
 b7yezWQCTRtm0jVkiaCupEIJqaUy5lAg71RQ6kILukBsk/kn1ThdEkcbw0PHdktjYOil
 0pSGcw8xC3bFzV+qXzNjTRWzcNPAo0buPNfybLn50AldKYaGiCDjYYJjuT+issfh+vzt
 KBJp3DQbLFOOguLY33GnQ0QR+d7Ey1WviiVaWudbTUzuoZHGdUfdZZd8VAeF9iI/UnXe
 fORQ==
Authentication-Results: strato.com;
    dkim=none
X-RZG-AUTH: ":P28MekyyW/FuRqQOhYGtJMr0YcvcIev3suY5UMBvEvA20G1vQGGVl+SI6/tR6fd+q5jVep+pUOEFHw=="
X-RZG-CLASS-ID: mo02
Received: from localhost.localdomain by smtp.strato.de (RZmta 48.2.1 DYNA|AUTH)
 with ESMTPSA id m281d2yB6FnKuNN
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate);
 Tue, 6 Dec 2022 16:49:20 +0100 (CET)
From: Markus Scholz <scholz@novelsense.com>
To: grub-devel@gnu.org
Cc: zhangboyang.id@gmail.com, phcoder@gmail.com, pmenzel@molgen.mpg.de,
 dkiper@net-space.pl, Markus Scholz <scholz@novelsense.com>
Subject: [PATCH 1/1] feat: add --set argument to videoinfo to write current
 resolution to grub env var
Date: Tue,  6 Dec 2022 15:48:48 +0000
Message-Id: <20221206154848.13604-2-scholz@novelsense.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20221206154848.13604-1-scholz@novelsense.com>
References: <00a001d9097d$7dd0d3e0$79727ba0$@novelsense.com>
 <20221206154848.13604-1-scholz@novelsense.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: none client-ip=85.215.255.84; envelope-from=scholz@novelsense.com;
 helo=mo4-p02-ob.smtp.rzone.de
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 06 Dec 2022 15:49:38 -0000

---
 grub-core/commands/videoinfo.c | 92 +++++++++++++++++++++++-----------
 1 file changed, 63 insertions(+), 29 deletions(-)

diff --git a/grub-core/commands/videoinfo.c b/grub-core/commands/videoinfo.c
index 5eb969748..75e3b4e9f 100644
--- a/grub-core/commands/videoinfo.c
+++ b/grub-core/commands/videoinfo.c
@@ -30,6 +30,7 @@ GRUB_MOD_LICENSE ("GPLv3+");
 struct hook_ctx
 {
   unsigned height, width, depth;
+  unsigned char set_variable; 
   struct grub_video_mode_info *current_mode;
 };
 
@@ -38,6 +39,9 @@ hook (const struct grub_video_mode_info *info, void *hook_arg)
 {
   struct hook_ctx *ctx = hook_arg;
 
+  if (ctx->set_variable) /* if variable should be set don't print all modes */
+    return 0;
+
   if (ctx->height && ctx->width && (info->width != ctx->width || info->height != ctx->height))
     return 0;
 
@@ -132,31 +136,40 @@ grub_cmd_videoinfo (grub_command_t cmd __attribute__ ((unused)),
   grub_video_adapter_t adapter;
   grub_video_driver_id_t id;
   struct hook_ctx ctx;
-
-  ctx.height = ctx.width = ctx.depth = 0;
+  
+  ctx.height = ctx.width = ctx.depth = ctx.set_variable = 0;
+  
   if (argc)
     {
+      if (argc == 2 && grub_memcmp(args[0], "--set", sizeof ("--set") - 1) == 0 )
+  ctx.set_variable = 1;
+      else
+        {
       const char *ptr;
       ptr = args[0];
       ctx.width = grub_strtoul (ptr, &ptr, 0);
       if (grub_errno)
-	return grub_errno;
+  return grub_errno;
       if (*ptr != 'x')
-	return grub_error (GRUB_ERR_BAD_ARGUMENT,
-			   N_("invalid video mode specification `%s'"),
-			   args[0]);
+  return grub_error (GRUB_ERR_BAD_ARGUMENT,
+        N_("invalid video mode specification `%s'"),
+        args[0]);
       ptr++;
       ctx.height = grub_strtoul (ptr, &ptr, 0);
       if (grub_errno)
-	return grub_errno;
+  return grub_errno;
       if (*ptr == 'x')
-	{
-	  ptr++;
-	  ctx.depth = grub_strtoul (ptr, &ptr, 0);
-	  if (grub_errno)
-	    return grub_errno;
-	}
+  {
+    ptr++;
+    ctx.depth = grub_strtoul (ptr, &ptr, 0);
+    if (grub_errno)
+      return grub_errno;
+  }
+        }
+
     }
+  
+
 
 #ifdef GRUB_MACHINE_PCBIOS
   if (grub_strcmp (cmd->name, "vbeinfo") == 0)
@@ -164,20 +177,23 @@ grub_cmd_videoinfo (grub_command_t cmd __attribute__ ((unused)),
 #endif
 
   id = grub_video_get_driver_id ();
-
-  grub_puts_ (N_("List of supported video modes:"));
-  grub_puts_ (N_("Legend: mask/position=red/green/blue/reserved"));
-
+  if (!ctx.set_variable)
+    {
+grub_puts_ (N_("List of supported video modes:"));
+grub_puts_ (N_("Legend: mask/position=red/green/blue/reserved"));
+    }
+  
   FOR_VIDEO_ADAPTERS (adapter)
   {
     struct grub_video_mode_info info;
     struct grub_video_edid_info edid_info;
-
-    grub_printf_ (N_("Adapter `%s':\n"), adapter->name);
+    if (!ctx.set_variable)
+  grub_printf_ (N_("Adapter `%s':\n"), adapter->name);
 
     if (!adapter->iterate)
       {
-	grub_puts_ (N_("  No info available"));
+        if (!ctx.set_variable)
+    grub_puts_ (N_("  No info available"));
 	continue;
       }
 
@@ -186,7 +202,18 @@ grub_cmd_videoinfo (grub_command_t cmd __attribute__ ((unused)),
     if (adapter->id == id)
       {
 	if (grub_video_get_info (&info) == GRUB_ERR_NONE)
-	  ctx.current_mode = &info;
+    {
+      ctx.current_mode = &info;
+      if (ctx.set_variable)
+        {
+    /* set grub env var to current mode */
+    char screen_wxh[20];
+    unsigned int width = info.width;
+    unsigned int height = info.height;
+    grub_snprintf (screen_wxh, 20, "%ux%u", width, height);
+    grub_env_set (args[1], screen_wxh);
+        }
+    }
 	else
 	  /* Don't worry about errors.  */
 	  grub_errno = GRUB_ERR_NONE;
@@ -236,19 +263,26 @@ GRUB_MOD_INIT(videoinfo)
 			       /* TRANSLATORS: "x" has to be entered in,
 				  like an identifier, so please don't
 				  use better Unicode codepoints.  */
-			       N_("[WxH[xD]]"),
-			       N_("List available video modes. If "
-				     "resolution is given show only modes"
-				     " matching it."));
+			       N_("[--set var | [WxH]xD]"),
+			       N_("Retrieve available video modes. "
+             "--set is given, assign the currently"
+             "active resolution to var. If --set "
+             "is not provided the available video "
+             "modes are listed. If resolution is "
+             "given, show only matching modes."));
+
 #ifdef GRUB_MACHINE_PCBIOS
   cmd_vbe = grub_register_command ("vbeinfo", grub_cmd_videoinfo,
 				   /* TRANSLATORS: "x" has to be entered in,
 				      like an identifier, so please don't
 				      use better Unicode codepoints.  */
-				   N_("[WxH[xD]]"),
-				   N_("List available video modes. If "
-				      "resolution is given show only modes"
-				      " matching it."));
+				   N_("[--set var | [WxH]xD]"),
+           N_("Retrieve available video modes. "
+           "--set is given, assign the currently"
+           "active resolution to var. If --set "
+           "is not provided the available video "
+           "modes are listed. If resolution is "
+           "given, show only matching modes."));
 #endif
 }
 
-- 
2.34.1


