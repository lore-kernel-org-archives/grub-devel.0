Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k1W6u-0007t0-GC
	for mharc-grub-devel@gnu.org; Fri, 31 Jul 2020 10:34:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54406)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k1W6s-0007oN-Mk
 for grub-devel@gnu.org; Fri, 31 Jul 2020 10:34:10 -0400
Received: from mail-pj1-x1042.google.com ([2607:f8b0:4864:20::1042]:52724)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k1W6q-0007ZC-3f
 for grub-devel@gnu.org; Fri, 31 Jul 2020 10:34:10 -0400
Received: by mail-pj1-x1042.google.com with SMTP id kr4so5614281pjb.2
 for <grub-devel@gnu.org>; Fri, 31 Jul 2020 07:34:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=RK10A8luQiIp/4ZrbtoXiIy46BY4rNJeNCU7YUIWzCI=;
 b=inDtC6vHkVYx9jLn7CWPFSDcBVbWLnWTLnqXhrTn7RVk7lObbPT8pffFW1LLE+0pC3
 SddPw1U3sfChsj+FSV/iQzhZpGdYM8F5hq6vnm45fufd+HWvH73y+Qqa6FC5Kd7AXkm1
 FM8xEdm4nXzTrrNFbsGs0SE7i2uoWW/UiBlshKN8Urk+tvX4nZXGBeWyQNZ99Ks8iIo3
 lgElLW9BIiVdrrGuSLOJVZenORbO45tinXZO9cKIyQe74DcZTuwuuSQ8ryBZ3hvXuDr2
 OrpPGXnlbKuyCMhCwsHKrFEIocOt5VxoctvAWH38+ZkWzhMah0RXjly22wu/90+cTBkR
 f74g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=RK10A8luQiIp/4ZrbtoXiIy46BY4rNJeNCU7YUIWzCI=;
 b=HAaGikCILHxf6lkcflpivw35/xfTqdEbVYcs/Zps5PKZBA2/QLUnneiw19SU9t3O5u
 hxqRwlfIJ/mISGH435wDLrelGL6qBP9q36MtBxuTeD5s1XPccmukAQncTMVI6itrKF1T
 /Vo+haK8BlW0mqo34k//RW3ccRc6Q+hxKkI1fS3syE9/Li+By6k/1GYBrinlcjTk33PM
 7PPkYLAEyMwCGuHTwIJvguCN1gx0LMXCfx+pDoEaxT4OjROkP423aXDTmk8vRylxmgGO
 a7txmwO/Y77KXHmSlw0E75T0wd/zR1EQr1DZ4QxqwK5IEzA6760m0m9LwGeiLcEEbF8B
 tHGQ==
X-Gm-Message-State: AOAM5306BLhttShZ83B5DVcru/kgvdYZjWKcoP3H/9MZY+C8TygbnMIQ
 Rj+C3ho9f1y4RTKsnNmxq8Lo3lbMaVI=
X-Google-Smtp-Source: ABdhPJwti3QnWlUAwSdI0ODaU2OPbbz8Uh6yYkGtVZE40gSP+Cf0SDQe8mqHPoSOvv+vlg2hQvlbBA==
X-Received: by 2002:a17:902:aa93:: with SMTP id
 d19mr3797317plr.272.1596206046514; 
 Fri, 31 Jul 2020 07:34:06 -0700 (PDT)
Received: from localhost.localdomain ([189.216.105.24])
 by smtp.gmail.com with ESMTPSA id x136sm9856240pfc.28.2020.07.31.07.34.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 31 Jul 2020 07:34:06 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH] lexer: char const * should be const char *.
Date: Fri, 31 Jul 2020 09:33:20 -0500
Message-Id: <20200731143323.1650165-3-development@efficientek.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20200731143323.1650165-1-development@efficientek.com>
References: <20200731143323.1650165-1-development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1042;
 envelope-from=development@efficientek.com; helo=mail-pj1-x1042.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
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
X-List-Received-Date: Fri, 31 Jul 2020 14:34:11 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/script/lexer.c | 2 +-
 include/grub/script_sh.h | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/grub-core/script/lexer.c b/grub-core/script/lexer.c
index 27daad791..52004d059 100644
--- a/grub-core/script/lexer.c
+++ b/grub-core/script/lexer.c
@@ -346,7 +346,7 @@ grub_script_yylex (union YYSTYPE *value,
 }
 
 void
-grub_script_yyerror (struct grub_parser_param *state, char const *err)
+grub_script_yyerror (struct grub_parser_param *state, const char *err)
 {
   if (err)
     grub_error (GRUB_ERR_INVALID_COMMAND, "%s", err);
diff --git a/include/grub/script_sh.h b/include/grub/script_sh.h
index 6c48e0751..e5b4d8450 100644
--- a/include/grub/script_sh.h
+++ b/include/grub/script_sh.h
@@ -318,7 +318,7 @@ void *grub_script_malloc (struct grub_parser_param *state, grub_size_t size);
 union YYSTYPE;
 int grub_script_yylex (union YYSTYPE *, struct grub_parser_param *);
 int grub_script_yyparse (struct grub_parser_param *);
-void grub_script_yyerror (struct grub_parser_param *, char const *);
+void grub_script_yyerror (struct grub_parser_param *, const char *);
 
 /* Commands to execute, don't use these directly.  */
 grub_err_t grub_script_execute_cmdline (struct grub_script_cmd *cmd);
-- 
2.25.1


