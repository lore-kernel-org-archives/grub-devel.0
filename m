Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lCvpF-0006Jb-98
	for mharc-grub-devel@gnu.org; Thu, 18 Feb 2021 21:47:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:35616)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lCvpD-0006JI-2U
 for grub-devel@gnu.org; Thu, 18 Feb 2021 21:47:23 -0500
Received: from mail-qk1-x734.google.com ([2607:f8b0:4864:20::734]:36668)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lCvpA-00005G-V8
 for grub-devel@gnu.org; Thu, 18 Feb 2021 21:47:22 -0500
Received: by mail-qk1-x734.google.com with SMTP id v206so4345152qkb.3
 for <grub-devel@gnu.org>; Thu, 18 Feb 2021 18:47:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=2KUh41ICEPaf6dkVu/ANMR3+CqWSynHEsDLsnm3MHg4=;
 b=bvIEUP6EgG0AYiAeXmaqtWst8RkizQ7QOoy6O/xX/L8A1ApZFa1RKvD4AWl/7W11QT
 YTOkIy3WpkMBwR8bagHCNdmH0F9UlfDR72Tgax/SxBnGstgB17+rFsQrqQKDNXk6Nmdr
 8jjWVzQwBnvxjLp7dzoT8SEol5+q6Zj347fq0s4jNDaZS2S4lJioLAgMQISlgFsPd6gF
 LKdg8URPBUihgTosEVh80mF4/LZ8y6Lsxlii/sA40CwxLsjBZyoL+6RcPTS97LTIstZ7
 UMxWEmnSQ4DTmYCaMqwOWe8eU8URkp/r6DyYNacqLtXKcIbEFFZomDN9/wE63mHpdF7Q
 5lsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=2KUh41ICEPaf6dkVu/ANMR3+CqWSynHEsDLsnm3MHg4=;
 b=qs6wLlTkNTsavLnfPWdpUwPPa9OrE5zuWCymsNwUo0JznzUFbn+PxOPbUCQZ6PNx8Z
 KeMVZL9LTYyrGRHPenvTPAJz3nQwC4KWPrF2pRb6gdSKMJACn8opY6RUpzBBf1cuAb9h
 j3fqP8drSAf49uwMfGI+mSsgLKB05AKqnD3tyGzQk3jfvE7LyDnQhEi9XytmmIBJSK82
 ZQmYkkfGUgb42YoqpYIiZAnkOk6uo0//4suVdZ6UdSqCTV8/DRcmgQ81N4rJHykKwHvA
 gb9xov6+AXXfR5a17jPYe+9x+pi2qeJL7A5U6DA1CGbX15XBDnw1iVMYDqtd3pk61g97
 1gZw==
X-Gm-Message-State: AOAM532M19EZpTKbtpQSY8VgzcCuQZLDGW3LhSCKVJNLVSr/B0BVfRuA
 Sl98KU15OLxS17UQSp+ADFbA73UgaqO7SQ==
X-Google-Smtp-Source: ABdhPJywqxdDd+RHsRmiHoBCuh2+nMutF+rP1BPqNn7PwK0r6pXnMy92knf8eLGRQvTYyRPhK+Csag==
X-Received: by 2002:a37:b404:: with SMTP id d4mr7620257qkf.183.1613702839923; 
 Thu, 18 Feb 2021 18:47:19 -0800 (PST)
Received: from localhost.localdomain
 ([2605:a601:aac5:3700:c323:c101:d96b:34f1])
 by smtp.gmail.com with ESMTPSA id y2sm5341515qkj.56.2021.02.18.18.47.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 18 Feb 2021 18:47:19 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v4 01/13] misc: Format string for grub_error should be a
 literal
Date: Thu, 18 Feb 2021 20:47:02 -0600
Message-Id: <c23a3e4088e9ba617dc3e4b25e131b607c5f3ac0.1613700218.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1613700218.git.development@efficientek.com>
References: <cover.1613700218.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::734;
 envelope-from=development@efficientek.com; helo=mail-qk1-x734.google.com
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
X-List-Received-Date: Fri, 19 Feb 2021 02:47:23 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/loader/efi/chainloader.c | 2 +-
 grub-core/net/tftp.c               | 2 +-
 grub-core/script/lexer.c           | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/grub-core/loader/efi/chainloader.c b/grub-core/loader/efi/chainloader.c
index 7b31c3fb9..2e98947a0 100644
--- a/grub-core/loader/efi/chainloader.c
+++ b/grub-core/loader/efi/chainloader.c
@@ -90,7 +90,7 @@ grub_chainloader_boot (void)
 	      *grub_utf16_to_utf8 ((grub_uint8_t *) buf,
 				   exit_data, exit_data_size) = 0;
 
-	      grub_error (GRUB_ERR_BAD_OS, buf);
+	      grub_error (GRUB_ERR_BAD_OS, "%s", buf);
 	      grub_free (buf);
 	    }
 	}
diff --git a/grub-core/net/tftp.c b/grub-core/net/tftp.c
index 7e659a78b..592bfee34 100644
--- a/grub-core/net/tftp.c
+++ b/grub-core/net/tftp.c
@@ -252,7 +252,7 @@ tftp_receive (grub_net_udp_socket_t sock __attribute__ ((unused)),
     case TFTP_ERROR:
       data->have_oack = 1;
       grub_netbuff_free (nb);
-      grub_error (GRUB_ERR_IO, (char *) tftph->u.err.errmsg);
+      grub_error (GRUB_ERR_IO, "%s", tftph->u.err.errmsg);
       grub_error_save (&data->save_err);
       return GRUB_ERR_NONE;
     default:
diff --git a/grub-core/script/lexer.c b/grub-core/script/lexer.c
index 57778f881..52004d059 100644
--- a/grub-core/script/lexer.c
+++ b/grub-core/script/lexer.c
@@ -349,7 +349,7 @@ void
 grub_script_yyerror (struct grub_parser_param *state, const char *err)
 {
   if (err)
-    grub_error (GRUB_ERR_INVALID_COMMAND, err);
+    grub_error (GRUB_ERR_INVALID_COMMAND, "%s", err);
 
   grub_print_error ();
   state->err++;
-- 
2.27.0


