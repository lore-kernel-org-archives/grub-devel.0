Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mN7Sr-0005mC-U5
	for mharc-grub-devel@gnu.org; Mon, 06 Sep 2021 01:46:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45828)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1mN7Sn-0005ec-F4
 for grub-devel@gnu.org; Mon, 06 Sep 2021 01:46:37 -0400
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035]:56244)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1mN7Sl-0004Tm-RN
 for grub-devel@gnu.org; Mon, 06 Sep 2021 01:46:37 -0400
Received: by mail-pj1-x1035.google.com with SMTP id i13so3578774pjv.5
 for <grub-devel@gnu.org>; Sun, 05 Sep 2021 22:46:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axtens.net; s=google;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=MZkw5IEByftTzYZqDIwWSWrW4aUtGRmQfG9vmU47KiE=;
 b=jdLHJLp0CX9Z6bbRtFGgNvq4EMLwKVC0puCSJrOLf1qGGBO2HHKXoFTFZz+mjtKhDF
 ijN1FWM1UFSqfxmCnE5hkg/qWy+HuaY41ccANAqOSpw0Iqf8aeEAuZtlwNC6vBVe24RW
 xWdJ/Ea5DlCCciNjTehX12Ak6InS2kbeNSDb0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=MZkw5IEByftTzYZqDIwWSWrW4aUtGRmQfG9vmU47KiE=;
 b=tM3Fng5ewV4ToeEz5aQpx1WzHaD15QpsdQrgiLSQGrY/ZUJqzmDFdoa+d4ZAWXGmGz
 5oJChLGIGJPhXDFOJsxrd2l8FBA2lvP0buLBRF14wBBl944AD99LB9DKemCZ7eu/D3in
 iwGnTJyw/FglR3r/qRJU1VNLc4u4hwrM2xYFocYFwye59oakFa+j3SdLFz1nGys2Q1y0
 JJrbg2C5iyWiqw6P3hNvlXwzC+MC3+qEXR5e3DNUNqXQeySqmbPbM44px1c2BX+T73Up
 iLNc1Lf8hxHcDZ4w96zJOYrIGQ7/dm9uEjkaJnHez8uxULdCv0DPUSoRQQqoebBEjqUg
 cWrQ==
X-Gm-Message-State: AOAM533fNM5iik+A9SrjqkDtALlNgDtmLixt5Dtvpi8Hv2MHXDWeejlT
 nT2qV2os2uPcfF8WpqnGOPKrMOmPVsqBbg==
X-Google-Smtp-Source: ABdhPJzAwfZ0AmINKiXuUqIYyszSVJrNQEW9x9ZxKqbv9c5vBNZsZtW8mBYxCZzcrMGp/iyx4GnZ3A==
X-Received: by 2002:a17:90b:1d02:: with SMTP id
 on2mr12514898pjb.204.1630907194284; 
 Sun, 05 Sep 2021 22:46:34 -0700 (PDT)
Received: from localhost ([2001:4479:e200:df00:dadc:1c0c:1283:1cdb])
 by smtp.gmail.com with ESMTPSA id b27sm7369076pge.52.2021.09.05.22.46.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 05 Sep 2021 22:46:33 -0700 (PDT)
From: Daniel Axtens <dja@axtens.net>
To: grub-devel@gnu.org
Cc: Daniel Axtens <dja@axtens.net>
Subject: [PATCH 5/5] powerpc: remove GRUB_IEEE1275_FLAG_NO_ANSI
Date: Mon,  6 Sep 2021 15:46:15 +1000
Message-Id: <20210906054615.217738-5-dja@axtens.net>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <20210906054615.217738-1-dja@axtens.net>
References: <20210906054615.217738-1-dja@axtens.net>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1035;
 envelope-from=dja@axtens.net; helo=mail-pj1-x1035.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 06 Sep 2021 05:46:38 -0000

Open Hack'Ware was the only user.

Signed-off-by: Daniel Axtens <dja@axtens.net>
---
 grub-core/term/ieee1275/console.c | 4 +---
 include/grub/ieee1275/ieee1275.h  | 3 ---
 2 files changed, 1 insertion(+), 6 deletions(-)

diff --git a/grub-core/term/ieee1275/console.c b/grub-core/term/ieee1275/console.c
index ad2574d65086..0664dfd8a3c3 100644
--- a/grub-core/term/ieee1275/console.c
+++ b/grub-core/term/ieee1275/console.c
@@ -248,9 +248,7 @@ grub_console_init_lately (void)
 {
   const char *type;
 
-  if (grub_ieee1275_test_flag (GRUB_IEEE1275_FLAG_NO_ANSI))
-    type = "dumb";
-  else if (grub_ieee1275_test_flag (GRUB_IEEE1275_FLAG_CURSORONOFF_ANSI_BROKEN))
+  if (grub_ieee1275_test_flag (GRUB_IEEE1275_FLAG_CURSORONOFF_ANSI_BROKEN))
     type = "ieee1275-nocursor";
   else
     type = "ieee1275";
diff --git a/include/grub/ieee1275/ieee1275.h b/include/grub/ieee1275/ieee1275.h
index 6ce347e1ce30..b24505295bca 100644
--- a/include/grub/ieee1275/ieee1275.h
+++ b/include/grub/ieee1275/ieee1275.h
@@ -106,9 +106,6 @@ enum grub_ieee1275_flag
   /* OLPC / XO firmware hangs when accessing USB devices.  */
   GRUB_IEEE1275_FLAG_OFDISK_SDCARD_ONLY,
 
-  /* Open Hack'Ware don't support the ANSI sequence.  */
-  GRUB_IEEE1275_FLAG_NO_ANSI,
-
   /* OpenFirmware hangs on qemu if one requests any memory below 1.5 MiB.  */
   GRUB_IEEE1275_FLAG_NO_PRE1_5M_CLAIM,
 
-- 
2.30.2


