Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lN43f-0000ir-5E
	for mharc-grub-devel@gnu.org; Thu, 18 Mar 2021 21:36:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43962)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lN43a-0000iU-MB
 for grub-devel@gnu.org; Thu, 18 Mar 2021 21:36:07 -0400
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030]:46815)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lN43W-00086M-SG
 for grub-devel@gnu.org; Thu, 18 Mar 2021 21:36:06 -0400
Received: by mail-pj1-x1030.google.com with SMTP id
 q6-20020a17090a4306b02900c42a012202so4037343pjg.5
 for <grub-devel@gnu.org>; Thu, 18 Mar 2021 18:36:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=LvTnFL6ch4CDjxmucLXSF0V9UVEADjknXuKGlDxo5lQ=;
 b=lNjg6cqu4khZltyW2MJELL/xv3qM6xMNLHsk3dPgq2w/MGCR0kHPtYIGXZ1DZmp5Di
 NeSSmPHUkCXcihHauctsa8A7J9hYvz5ZH7ztH6SH5s9Ip3hGJDthlOZ/exhZoo9MURl6
 CyWS++KoijhLCZQlluOImqNSH0u8Y9OE+HBqrEYeDflOe3CC+iDJb+xduwdroBNtlceA
 lT7U9pIBmSm1YnlVpfJC1lbR9Eb3/yfehhOnZIdLR1PbbTtHx0d7JI05nUN3cYEsbDjf
 zIePvnaKOfAN2GC39foKvE7RBKqrvm2m6QORePlwewHv7PItqFZWEiFFaNGtKBuRCcXM
 GNzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=LvTnFL6ch4CDjxmucLXSF0V9UVEADjknXuKGlDxo5lQ=;
 b=jttRcT8Jrvsa0Kz54YEB7WUujlOye4RKCQBzywvwEM7EvIneB/H5x9iyhRTFION6tF
 /XO2y/J0jRGCW7RUywZTvWCIXsiM9FYTqc5NrOe3fZwS2+lSRBRcYJi8zckaFtFyncei
 MuA0Ha3COUYHslmYPNDdtdSFUO/fBiQJiyhNObOcswB8SMSTN8aEkuwOguXD71mxHY64
 trbqFxq2e5lD4VpndNOZ42JhQ/xUZB00HpobQuQgiIVisx1wXkOeyot0+mEcwxFmH3LP
 heJ/V9RPgwtVZ6kJasbanzLMvCJmjN1OOMhh/bvHo7x80TLHpXFfN10lEBCvS2+i+eR2
 9gBA==
X-Gm-Message-State: AOAM532AJFwVQgoYTTG+N9PlAnshT+Nv1GADBaDDLMoBI1uwFzyxkoY6
 V2u5WbakTJUUDgSih29XZiSJ/MKLJBUv6w==
X-Google-Smtp-Source: ABdhPJxMm193tsQrzyZ0bm/HfXP0zxTqVO0vEBfmSgpYhyUXHJkJMEBoFJueo6PRxtXtYWW0Pi43KA==
X-Received: by 2002:a17:902:c808:b029:e6:4204:f62f with SMTP id
 u8-20020a170902c808b02900e64204f62fmr12534031plx.0.1616117759924; 
 Thu, 18 Mar 2021 18:35:59 -0700 (PDT)
Received: from localhost.localdomain
 ([2605:a601:ab16:db00:2d8f:7736:b0ad:4a36])
 by smtp.gmail.com with ESMTPSA id f19sm3528192pgl.49.2021.03.18.18.35.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 18 Mar 2021 18:35:59 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH] usb: Use GRUB_USB_MAX_CONF macro instead of literal in hub
 for maximum configs
Date: Thu, 18 Mar 2021 20:35:46 -0500
Message-Id: <20210319013546.1397001-1-development@efficientek.com>
X-Mailer: git-send-email 2.27.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1030;
 envelope-from=development@efficientek.com; helo=mail-pj1-x1030.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 19 Mar 2021 01:36:07 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/bus/usb/usbhub.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/grub-core/bus/usb/usbhub.c b/grub-core/bus/usb/usbhub.c
index a06cce302..85ccf3a4b 100644
--- a/grub-core/bus/usb/usbhub.c
+++ b/grub-core/bus/usb/usbhub.c
@@ -82,7 +82,7 @@ grub_usb_hub_add_dev (grub_usb_controller_t controller,
   if (i == GRUB_USBHUB_MAX_DEVICES)
     {
       grub_error (GRUB_ERR_IO, "can't assign address to USB device");
-      for (i = 0; i < 8; i++)
+      for (i = 0; i < GRUB_USB_MAX_CONF; i++)
         grub_free (dev->config[i].descconf);
       grub_free (dev);
       return NULL;
@@ -96,7 +96,7 @@ grub_usb_hub_add_dev (grub_usb_controller_t controller,
 			      i, 0, 0, NULL);
   if (err)
     {
-      for (i = 0; i < 8; i++)
+      for (i = 0; i < GRUB_USB_MAX_CONF; i++)
         grub_free (dev->config[i].descconf);
       grub_free (dev);
       return NULL;
-- 
2.27.0


