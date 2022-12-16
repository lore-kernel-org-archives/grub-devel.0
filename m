Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p63Ie-0003PP-Iq
	for mharc-grub-devel@gnu.org; Fri, 16 Dec 2022 00:30:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1p63Id-0003Oh-7F
 for grub-devel@gnu.org; Fri, 16 Dec 2022 00:30:23 -0500
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1p63Ib-0003mb-FT
 for grub-devel@gnu.org; Fri, 16 Dec 2022 00:30:22 -0500
Received: by mail-pj1-x102e.google.com with SMTP id
 hd14-20020a17090b458e00b0021909875bccso7686224pjb.1
 for <grub-devel@gnu.org>; Thu, 15 Dec 2022 21:30:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=HrfWwiG2UgGiqsfVY0VgVTv6AspecKYhbICTvfuH6co=;
 b=uP89mANvtaQ2o2DlMl8XwdDN+OEK2jR8JqWYHUPE/c3qkzYwLXsqKWx/DzN4WMU2Ph
 QqGO+43zO7BChIW4N+ECk1bFKpvaYiMSCx4xvwqLv+yf28gqGt4recXPPu8x9bDH+LGf
 OmNienYAOXI3SsAH0f7pGAUYm0rO68b31eIwUIn87W0+2cY2p49wwaRPxI6HcSoDbU8i
 d0d3+wbCW+6PY0KPGcU4mYqaiieG9Jsr0FqZk4ijuuZGLK+KXFa8bnczlP0xN2at7+X+
 OzjkRPbijifjzRYBrebjuttkF3yIMux2cO8RwcNIavJjqZZfQbJlrYem5aII7TPh7tS3
 6BLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=HrfWwiG2UgGiqsfVY0VgVTv6AspecKYhbICTvfuH6co=;
 b=fzTGXQ/QGXQt6UHjGTnFJRJl5LrI2KW+6txOb2lAGeLSZwKMkkFAqjWuWyLdUoWR5j
 QFqsjJL1IWDlmcavjhLR1yRP5f1H47WM/+Ls4TT/BZ8p7AjudRdLow+F7UU+iyt5pCIA
 YlIGp53HelTnT9drK3UbXl8hDbGQVyCNM3XhaNnhVAtOk9wEp3/UbnfxlUthhXWcS83Y
 d/EeT4a+k8bxr29VUWR3DzG/XhIuiM+enf1wvXj2mH9njsrbHom0OiUxqT+UwX6d5rYl
 7YGzmmAJMLJX+uNnTc3HF1ucVISYKLhdrLkHBbSvS0VH+6Nyn6LZrTb56Rt3FwwhncdN
 iZ7A==
X-Gm-Message-State: ANoB5pkK85kqgp6R8+RwqaDRqmfqPdCS7kl04vtTiwrBgqq2JS7MQ7nU
 GFAP3twWG2MvIYz2aiQWcMpHX/n5yYu55sXu
X-Google-Smtp-Source: AA0mqf4Do/yuB4VLJSiWynbhKg76qQnaXGQxLHlPYNuIBOf9TgCAPztwXJVETAQee+WeN5lgwdHZJQ==
X-Received: by 2002:a17:902:8218:b0:189:9ef4:4b59 with SMTP id
 x24-20020a170902821800b001899ef44b59mr30115986pln.52.1671168620228; 
 Thu, 15 Dec 2022 21:30:20 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 u4-20020a17090341c400b00187033cac81sm577714ple.145.2022.12.15.21.30.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 15 Dec 2022 21:30:19 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: "grub-devel @ gnu . org" <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH v4 04/15] gdb: Move runtime module loading into
 runtime_load_module
Date: Thu, 15 Dec 2022 23:29:27 -0600
Message-Id: <20221216052938.224564-5-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20221216052938.224564-1-development@efficientek.com>
References: <20221216052938.224564-1-development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102e;
 envelope-from=development@efficientek.com; helo=mail-pj1-x102e.google.com
X-Spam_score_int: 14
X-Spam_score: 1.4
X-Spam_bar: +
X-Spam_report: (1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-List-Received-Date: Fri, 16 Dec 2022 05:30:23 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/gdb_grub.in | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/grub-core/gdb_grub.in b/grub-core/gdb_grub.in
index fc17e3d899..d525a5a11f 100644
--- a/grub-core/gdb_grub.in
+++ b/grub-core/gdb_grub.in
@@ -71,16 +71,22 @@ document load_all_modules
 	Load debugging information for all loaded modules.
 end
 
+define runtime_load_module
+	break grub_dl_add
+	commands
+		silent
+		load_module mod
+		cont
+	end
+end
+document runtime_load_module
+	Load module symbols at runtime as they are loaded.
+end
+
 ###
 
 set confirm off
 file kernel.exec
 target remote :1234
 
-# inform when module is loaded
-break grub_dl_add
-commands
-	silent
-	load_module mod
-	cont
-end
+runtime_load_module
-- 
2.34.1


