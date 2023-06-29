Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qEw7y-0006Yx-1R
	for mharc-grub-devel@gnu.org; Thu, 29 Jun 2023 14:12:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchl.grzlk@gmail.com>)
 id 1qEw7x-0006Yn-AT
 for grub-devel@gnu.org; Thu, 29 Jun 2023 14:12:21 -0400
Received: from mail-lf1-x12d.google.com ([2a00:1450:4864:20::12d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchl.grzlk@gmail.com>)
 id 1qEw7u-0000eH-Tu
 for grub-devel@gnu.org; Thu, 29 Jun 2023 14:12:21 -0400
Received: by mail-lf1-x12d.google.com with SMTP id
 2adb3069b0e04-4fb7373dd35so1214689e87.1
 for <grub-devel@gnu.org>; Thu, 29 Jun 2023 11:12:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1688062337; x=1690654337;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=kfT7Sxkl2dxUh38a6kVBVfAeuqDKlNKczjHt9LofFwA=;
 b=LfOrw/dmGw01anDsAZjq4t+IYCuIQhXE/05qky48yGB93ZWP4mI0j5yHujqd3UYfNq
 kSrxQEFJBltXyjUv4seCDUr6HKYtLvdrTdeZU1OdbmejEeVEiH0R+hBweOoWGtuxScWS
 em2w331L/PNFP8qrFCRQHdLyipt1/nWKUgjlAjw+EXL4A33Lnylio1ZkT7NU/q6Ou9dm
 cq60NNNCgsXz8GTl9DTwQlEmiUyZ/ubSdP6KWzWBkGXyXfxAcJKuIX2CUmKk1AyudOLE
 x6r3v3tXPDgUWHuV6ohkFc+3cgUOzIbm9ssh1IW278UorgHJdXJoMm1dZGiZTasJu2Os
 KGHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1688062337; x=1690654337;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=kfT7Sxkl2dxUh38a6kVBVfAeuqDKlNKczjHt9LofFwA=;
 b=Vym1Dybb5UaNz0zOXeFFFHDUz8+UPIUz70GBENjDgDKAMJzQebYUEjd5L2lfiliDdt
 BQ+whtUfpgSgsVCwrrSZ/BsD50FC+vgEAUYP7NQIlwdiz25+BYkh4WhCF0l/SKM+txxK
 6M4+HU16OBV4G/UJbbrmM15wQ7v0fIhWKSiZKFsaU6w78XAFq/PVlffjZp/m3x3nDGWS
 OTCnI+Yxsb6exwRqJXcJdSySqk/+sUHVb5/JpXeNy6XdsBmtvft+kBIDRhVY7ecqc1pr
 4II5NmJpHelSYnXK3Qp3V+BIL197DHfKfJQsJyhuEjBfe60H/+BePvtyRmRdRGezRuY1
 MzdA==
X-Gm-Message-State: AC+VfDww9E5/f3iQg+lYnlLUKlK8f6sJTuE2KOH7utsn3ilxUFzAc1bi
 s4JHOTlv6dIpM9GE9hfbKVU162IbMpQ=
X-Google-Smtp-Source: ACHHUZ41tV44WM1+08NSAHal42cXhvff00BzbrUqCesTC87AGzWfOzH8MrtuaAahuHdRNSBfe8z8lw==
X-Received: by 2002:a05:6512:3405:b0:4f8:7041:e46a with SMTP id
 i5-20020a056512340500b004f87041e46amr1676473lfr.18.1688062336617; 
 Thu, 29 Jun 2023 11:12:16 -0700 (PDT)
Received: from fedora.36 ([77.252.47.190]) by smtp.gmail.com with ESMTPSA id
 l8-20020ac24a88000000b004f84b36a24fsm2415149lfp.51.2023.06.29.11.12.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 29 Jun 2023 11:12:16 -0700 (PDT)
From: =?UTF-8?q?Micha=C5=82=20Grzelak?= <mchl.grzlk@gmail.com>
To: grub-devel@gnu.org
Cc: =?UTF-8?q?Micha=C5=82=20Grzelak?= <mchl.grzlk@gmail.com>
Subject: [PATCH] configure.ac: Fix typo by adding missing $
Date: Thu, 29 Jun 2023 20:11:04 +0200
Message-Id: <20230629181103.4744-1-mchl.grzlk@gmail.com>
X-Mailer: git-send-email 2.37.3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::12d;
 envelope-from=mchl.grzlk@gmail.com; helo=mail-lf1-x12d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HK_RANDOM_ENVFROM=0.001, HK_RANDOM_FROM=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Thu, 29 Jun 2023 18:12:21 -0000

During configuration of sdl, variable enable_grub_emu_sdl is checked
whether to throw an error message. Howerever, error could not happen
because two unequal strings were compared. Fix this by referencing
value of enable_grub_emu_sdl, not name.

Signed-off-by: Michał Grzelak <mchl.grzlk@gmail.com>
---
 configure.ac | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/configure.ac b/configure.ac
index 9d7854d35..278e5a81f 100644
--- a/configure.ac
+++ b/configure.ac
@@ -1638,7 +1638,7 @@ AC_CHECK_LIB([SDL], [SDL_Init], [LIBSDL="-lSDL"],
       [grub_emu_sdl_excuse=["libSDL header file is required to build \`grub-emu' with SDL support"]])
   [fi]
 
-  if test x"enable_grub_emu_sdl" = xyes && test x"$grub_emu_sdl_excuse" != x ; then
+  if test x"$enable_grub_emu_sdl" = xyes && test x"$grub_emu_sdl_excuse" != x ; then
     AC_MSG_ERROR([SDL support for grub-emu was explicitly requested but can't be compiled ($grub_emu_sdl_excuse)])
   fi
   if test x"$grub_emu_sdl_excuse" = x ; then
-- 
2.37.3


