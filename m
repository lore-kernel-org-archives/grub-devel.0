Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qBxgd-00032q-Bc
	for mharc-grub-devel@gnu.org; Wed, 21 Jun 2023 09:15:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1qBxgY-0002t0-JR
 for grub-devel@gnu.org; Wed, 21 Jun 2023 09:15:47 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1qBxgW-0001kv-5X
 for grub-devel@gnu.org; Wed, 21 Jun 2023 09:15:45 -0400
Received: from mail-lj1-f199.google.com (mail-lj1-f199.google.com
 [209.85.208.199])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id C136E3F1EE
 for <grub-devel@gnu.org>; Wed, 21 Jun 2023 13:15:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1687353342;
 bh=FgX3GKQwXdLOw/4txiBdyQ0czmg0tsR1zVOEy4Pd3pU=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=lZ6SPPpOTtHVwL1kAYd9eSE1kLEUXy/qtMVj8nENBctAMSxytTooGwUvbc0KPXEi3
 L3q0Wa/Mmrxh53uupxzMgC5sf/hMfyTNiADpeylYmVgYPVR6zlXSduMHyJmG/UgpWy
 w86jo2xDX1XU4/3nD8rzL9rJZuhhxgtjo96GV4HpUhbkpjKG6N9OrZOLi073tjawLg
 /CA/WN2gxXwPAhbj4UsAEdCERL+ntMcHdXignUsf7+xkVa2W+XI3utlEQALYBoMVAc
 4wkTLeoVzFvS3gKMGpWdkEwK8Xc2Ia8ISMH5FDVhCFtNEdQRVKjMuJ7ID5JEQTN4uP
 V/11Is56E0H1A==
Received: by mail-lj1-f199.google.com with SMTP id
 38308e7fff4ca-2b465ab1cc0so35255011fa.2
 for <grub-devel@gnu.org>; Wed, 21 Jun 2023 06:15:42 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1687353340; x=1689945340;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=FgX3GKQwXdLOw/4txiBdyQ0czmg0tsR1zVOEy4Pd3pU=;
 b=AYhR1MD2ZoNgxDt/Jf3fQAnHcDiV3bKRXBUitjugkQYjNmRQwaTIZA4aByX4D6te2n
 mg1x/U6N9UexwgbFXWYWRMneAPIzhwzfFYVjYeRrbRo5wWVkvfs5lJHQnKJVm5raOI5m
 9Pve31EPQQjKhkmrq4/mZGx25X5JWx4yhTWt0XVncDCGOapkUNjn+qeXV68GtMLCDJQD
 N6Z69ssTC46WtRszN2E0ZZZpuWvYTBKk7GIy5/MxXosbAvu95v8QZGBcuq9/DBWnWugB
 rovgZD1E/Y9/QSp/7lpF2PTDhqW2tTdCGZSCQmVht4OsETi/mgDeEsYRNjm7hxbNMC8X
 O4lA==
X-Gm-Message-State: AC+VfDyc1DjUbuRNDCzihUaFcaehuVq6bKthzixLSkTV2sfttLUaE3om
 8rWNH9ykX6i6tDSnIitDoqW164BPoSoB/no7jeFLFthX+q8qiZ82mu3PkBl3bC76hzxreY0k5PK
 IwDuZ2tEugQ9MN0gJzVQ6a68XJZvDZBtLI8KF
X-Received: by 2002:a19:560a:0:b0:4f4:b864:1da0 with SMTP id
 k10-20020a19560a000000b004f4b8641da0mr9465338lfb.15.1687353340753; 
 Wed, 21 Jun 2023 06:15:40 -0700 (PDT)
X-Google-Smtp-Source: ACHHUZ4ELU9C5OB3XqagWPUKGUSA+WUHIK1FnfkVOKaiA7W29tpo2ExXoEZr8qKF41S20HL68tFUCg==
X-Received: by 2002:a19:560a:0:b0:4f4:b864:1da0 with SMTP id
 k10-20020a19560a000000b004f4b8641da0mr9465324lfb.15.1687353340361; 
 Wed, 21 Jun 2023 06:15:40 -0700 (PDT)
Received: from jak-t14-g3.. ([2a02:908:2812:7d20::e336])
 by smtp.gmail.com with ESMTPSA id
 c16-20020a7bc010000000b003f7f60203ffsm16128291wmb.25.2023.06.21.06.15.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 21 Jun 2023 06:15:39 -0700 (PDT)
From: Julian Andres Klode <julian.klode@canonical.com>
To: grub-devel@gnu.org
Cc: Julian Andres Klode <julian.klode@canonical.com>
Subject: [PATCH v2 1/2] grub-emu: SDL style fixes
Date: Wed, 21 Jun 2023 15:14:15 +0200
Message-Id: <20230621131414.2952851-2-julian.klode@canonical.com>
X-Mailer: git-send-email 2.40.1
In-Reply-To: <20230621131414.2952851-1-julian.klode@canonical.com>
References: <20230621131414.2952851-1-julian.klode@canonical.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=julian.klode@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Wed, 21 Jun 2023 13:15:48 -0000

These should be quite obvious and will make the SDL2 patch easier
to read then doing it inline there.
---
 configure.ac              |  2 +-
 grub-core/video/emu/sdl.c | 16 ++++++++--------
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/configure.ac b/configure.ac
index d9f088d12..abd8375fd 100644
--- a/configure.ac
+++ b/configure.ac
@@ -1590,7 +1590,7 @@ AC_CHECK_LIB([SDL], [SDL_Init], [LIBSDL="-lSDL"],
   [fi]
 
   if test x"enable_grub_emu_sdl" = xyes && test x"$grub_emu_sdl_excuse" != x ; then
-  AC_MSG_ERROR([SDL support for grub-emu was explicitly requested but can't be compiled ($grub_emu_sdl_excuse)])
+    AC_MSG_ERROR([SDL support for grub-emu was explicitly requested but can't be compiled ($grub_emu_sdl_excuse)])
   fi
   if test x"$grub_emu_sdl_excuse" = x ; then
     enable_grub_emu_sdl=yes
diff --git a/grub-core/video/emu/sdl.c b/grub-core/video/emu/sdl.c
index 0ebab6f57..c1b66f01e 100644
--- a/grub-core/video/emu/sdl.c
+++ b/grub-core/video/emu/sdl.c
@@ -29,7 +29,7 @@
 
 GRUB_MOD_LICENSE ("GPLv3+");
 
-static SDL_Surface *window = 0;
+static SDL_Surface *window = NULL;
 static struct grub_video_render_target *sdl_render_target;
 static struct grub_video_mode_info mode_info;
 
@@ -40,10 +40,10 @@ grub_video_sdl_set_palette (unsigned int start, unsigned int count,
 static grub_err_t
 grub_video_sdl_init (void)
 {
-  window = 0;
+  window = NULL;
 
   if (SDL_Init (SDL_INIT_VIDEO) < 0)
-    return grub_error (GRUB_ERR_BAD_DEVICE, "Couldn't init SDL: %s",
+    return grub_error (GRUB_ERR_BAD_DEVICE, "could not init SDL: %s",
 		       SDL_GetError ());
 
   grub_memset (&mode_info, 0, sizeof (mode_info));
@@ -55,7 +55,7 @@ static grub_err_t
 grub_video_sdl_fini (void)
 {
   SDL_Quit ();
-  window = 0;
+  window = NULL;
 
   grub_memset (&mode_info, 0, sizeof (mode_info));
 
@@ -96,10 +96,10 @@ grub_video_sdl_setup (unsigned int width, unsigned int height,
     flags |= SDL_DOUBLEBUF;
 
   window = SDL_SetVideoMode (width, height, depth, flags | SDL_HWSURFACE);
-  if (! window)
+  if (window == NULL)
     window = SDL_SetVideoMode (width, height, depth, flags | SDL_SWSURFACE);
-  if (! window)
-    return grub_error (GRUB_ERR_BAD_DEVICE, "Couldn't open window: %s",
+  if (window == NULL)
+    return grub_error (GRUB_ERR_BAD_DEVICE, "could not open window: %s",
 		       SDL_GetError ());
 
   grub_memset (&sdl_render_target, 0, sizeof (sdl_render_target));
@@ -191,7 +191,7 @@ static grub_err_t
 grub_video_sdl_swap_buffers (void)
 {
   if (SDL_Flip (window) < 0)
-    return grub_error (GRUB_ERR_BAD_DEVICE, "couldn't swap buffers: %s",
+    return grub_error (GRUB_ERR_BAD_DEVICE, "could not swap buffers: %s",
 		       SDL_GetError ());
   return GRUB_ERR_NONE;
 }
-- 
2.40.1


