Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lCvpN-0006Nv-IT
	for mharc-grub-devel@gnu.org; Thu, 18 Feb 2021 21:47:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:35738)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lCvpM-0006MU-7A
 for grub-devel@gnu.org; Thu, 18 Feb 2021 21:47:32 -0500
Received: from mail-qt1-x830.google.com ([2607:f8b0:4864:20::830]:44118)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lCvpI-00008g-Kd
 for grub-devel@gnu.org; Thu, 18 Feb 2021 21:47:31 -0500
Received: by mail-qt1-x830.google.com with SMTP id h16so2996043qth.11
 for <grub-devel@gnu.org>; Thu, 18 Feb 2021 18:47:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=hV6pa9T3WPUSLkVmXD/BWw2g1B4wZo5GYv3GHfTJXAs=;
 b=cQG5SGeoUVXPv0YJMzd9B9xuNbDfRb24fK9YUyQp7KsomDNee+JNVX2HOM9e7IT68X
 MatwrTqo9zaNxtq0oqfgLynDeuY4UITNlnXlsLYaSZtqqnRvHcjwXbC4fXHwX9/to94E
 jsNHUrdQ/DSaWvOa9vNbF79yTMMkM5jk9dBOur7JR8LgoNpAFuCR6ha8s09sx6qfT7pp
 rrFVRBFAbI8u+1OTAw5ApsM3OYleJoba1HjD3kLZ8ePm7htgeLszvDIHLndZp8sIw9EF
 6Kw/qnRG99TB1++iF4H6Ab+UudKJgl83bTzZdC4p/JRsCTRgn1E2faqKhdK/03DvfH6g
 iSUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=hV6pa9T3WPUSLkVmXD/BWw2g1B4wZo5GYv3GHfTJXAs=;
 b=eynh5PTDSdljhZa60F/mGHFDlewaCh24ptS7tcWu8woHkYPQcQPdnfitgw9KjnBKKg
 K7bL/OK8UzJPsUrEJxSS3uHR7Z+lVV4mkZVXDtmJE2RmrTI5nHIG6fjBtnvl9IZRnwTv
 NFlDAVm6Zr/74ai5+AV3O6bU187jBPMZN2CmBf3CcwmZ0vMNbqTB7ySwOMbP4HqZQahu
 IFcyR8mXx8dG1OBY+JBRjH9cEu/5rfZ/GMzirFSNImwr/BujcxMRrfExFXSxSrfBt8me
 osUnW0Tps/mRaqp4sBWbiPy/VveeqiPDQ9ZtQAhGENqnXFIpKStlV6Hlmld3wrqRIgLy
 egww==
X-Gm-Message-State: AOAM533sF29oSK9aRl4GHQmNzw4DIGC9eqn/dU2R1zhqyn+iOfL+1siK
 J49itseGgUGevTEZl9Ycga+gn3bLl5fAWg==
X-Google-Smtp-Source: ABdhPJwVEgsSAjtoaFTYtvJC70NogupkMPQtfIiB4YVOcoAgCQVXZbcG0FuZeJ/OBJmXJzX55OLdtA==
X-Received: by 2002:ac8:358e:: with SMTP id k14mr7131772qtb.319.1613702846612; 
 Thu, 18 Feb 2021 18:47:26 -0800 (PST)
Received: from localhost.localdomain
 ([2605:a601:aac5:3700:c323:c101:d96b:34f1])
 by smtp.gmail.com with ESMTPSA id y2sm5341515qkj.56.2021.02.18.18.47.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 18 Feb 2021 18:47:26 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v4 08/13] error: Use %p format code for pointer types
Date: Thu, 18 Feb 2021 20:47:09 -0600
Message-Id: <83e0cdcfa4280ccd65ed420f4512edf290e35aaa.1613700218.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1613700218.git.development@efficientek.com>
References: <cover.1613700218.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::830;
 envelope-from=development@efficientek.com; helo=mail-qt1-x830.google.com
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
X-List-Received-Date: Fri, 19 Feb 2021 02:47:32 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/loader/i386/pc/linux.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/grub-core/loader/i386/pc/linux.c b/grub-core/loader/i386/pc/linux.c
index 814988ab9..0bc5d6807 100644
--- a/grub-core/loader/i386/pc/linux.c
+++ b/grub-core/loader/i386/pc/linux.c
@@ -230,9 +230,9 @@ grub_cmd_linux (grub_command_t cmd __attribute__ ((unused)),
       && GRUB_LINUX_ZIMAGE_ADDR + grub_linux16_prot_size
       > grub_linux_real_target)
     {
-      grub_error (GRUB_ERR_BAD_OS, "too big zImage (0x%x > 0x%x), use bzImage instead",
+      grub_error (GRUB_ERR_BAD_OS, "too big zImage (%p > %p), use bzImage instead",
 		  (char *) GRUB_LINUX_ZIMAGE_ADDR + grub_linux16_prot_size,
-		  (grub_size_t) grub_linux_real_target);
+		  (void *) grub_linux_real_target);
       goto fail;
     }
 
-- 
2.27.0


