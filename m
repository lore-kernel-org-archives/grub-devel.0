Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nhRXu-0003NW-OL
	for mharc-grub-devel@gnu.org; Thu, 21 Apr 2022 03:48:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36454)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1nhRXO-00038i-2Z
 for grub-devel@gnu.org; Thu, 21 Apr 2022 03:47:38 -0400
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b]:38409)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1nhRXL-0001AH-J6
 for grub-devel@gnu.org; Thu, 21 Apr 2022 03:47:37 -0400
Received: by mail-pg1-x52b.google.com with SMTP id s137so3981729pgs.5
 for <grub-devel@gnu.org>; Thu, 21 Apr 2022 00:47:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axtens.net; s=google;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=JHoSMyskBQm/L72qSTJ7J+xL+uEahRjVxryGmVHhZeA=;
 b=J+GXqIAVuLcbE2L6o44LxUgUyhHrHmA/ZrxfhKXeJlwh81cvsBgnr4oFmgeVLlQHit
 uBp4WCd4Qz+XQhn8bqeTAXSOiAGUygO3cvrMjtzSIZ9a0mTIsIjDj4D/4a4l/D0E5iuN
 PLXSjEe1gdJzLb5ZcvBhkaeD5wUzKeD6d639Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=JHoSMyskBQm/L72qSTJ7J+xL+uEahRjVxryGmVHhZeA=;
 b=ht4wD4622Z/bPSa0++k8imBtPZsGeR4GvvTJcUAF9rkuXEUw1oJg6BgFF+pM1umtXv
 7GVvcioHFQaXQtHbjTSayJOCA22wCE4L98HdXJ7gjo/YlNmBwMDU/E/PS+g66zzFiyhh
 lsV3D91MdSK0oPZFeio5wauLVDR02xtJX6H5KhnCtKuZhaoFAxK39Vk2jui539AidqR/
 IW97DqK1RlEus7hp8HYbD4ZUTxda06xSzpExekUhrsMm2Oe0uXXQAz23KMb+8D0CaW32
 5XLuRsqJs8ObsSF9AMdK6TM1clRvRuMluK1eine4xybeqvDmYmtk8XXagS1pZ5t+/RIU
 55Mw==
X-Gm-Message-State: AOAM532zEMAHQ73TeVbJDmlidUwDmvS8xuB769xO/O+5YHoYxTkG0EUg
 mUFYeHZUTltZ9L91AV/XakxiCo19DaAzzw==
X-Google-Smtp-Source: ABdhPJxkk5ZxHyK9eyQtFCOsfBmWrVBZF5wxXYh6GVsKRhhvTqZt6UDKdEtr/PKGJcqTQRxpbNevHA==
X-Received: by 2002:a05:6a00:10cc:b0:506:e0:d6c3 with SMTP id
 d12-20020a056a0010cc00b0050600e0d6c3mr27473658pfu.33.1650527253974; 
 Thu, 21 Apr 2022 00:47:33 -0700 (PDT)
Received: from localhost ([2001:4479:e000:e400:4260:be14:52a8:8c94])
 by smtp.gmail.com with ESMTPSA id
 p6-20020aa79e86000000b0050a5ccf5c4asm16700546pfq.89.2022.04.21.00.47.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 21 Apr 2022 00:47:33 -0700 (PDT)
From: Daniel Axtens <dja@axtens.net>
To: grub-devel@gnu.org
Cc: rashmica.g@gmail.com, alastair@d-silva.org, nayna@linux.ibm.com,
 sudhakar@linux.ibm.com, Daniel Axtens <dja@axtens.net>,
 Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH v3 04/19] dl: provide a fake grub_dl_set_persistent for the
 emu target
Date: Thu, 21 Apr 2022 17:46:59 +1000
Message-Id: <20220421074714.1561049-5-dja@axtens.net>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20220421074714.1561049-1-dja@axtens.net>
References: <20220421074714.1561049-1-dja@axtens.net>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52b;
 envelope-from=dja@axtens.net; helo=mail-pg1-x52b.google.com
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
X-List-Received-Date: Thu, 21 Apr 2022 07:47:38 -0000

Trying to start grub-emu with a module that calls grub_dl_set_persistent
will crash because grub-emu fakes modules and passes NULL to the module
init function.

Provide an empty function for the emu case.

Fixes: ee7808e2197c (dl: Add support for persistent modules)
Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Stefan Berger <stefanb@linux.ibm.com>
---
 include/grub/dl.h | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/include/grub/dl.h b/include/grub/dl.h
index acb4d42327d7..ff1e291243a7 100644
--- a/include/grub/dl.h
+++ b/include/grub/dl.h
@@ -242,11 +242,22 @@ grub_dl_get (const char *name)
   return 0;
 }
 
+#ifdef GRUB_MACHINE_EMU
+/*
+ * Under grub-emu, modules are faked and NULL is passed to GRUB_MOD_INIT.
+ * So we fake this out to avoid a NULL deref.
+ */
+static inline void
+grub_dl_set_persistent (grub_dl_t mod __attribute__((unused)))
+{
+}
+#else
 static inline void
 grub_dl_set_persistent (grub_dl_t mod)
 {
   mod->persistent = 1;
 }
+#endif
 
 static inline int
 grub_dl_is_persistent (grub_dl_t mod)
-- 
2.32.0


