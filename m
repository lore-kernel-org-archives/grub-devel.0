Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lHyFl-0004SZ-7B
	for mharc-grub-devel@gnu.org; Thu, 04 Mar 2021 19:23:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:51624)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lHyFP-0004HT-UN
 for grub-devel@gnu.org; Thu, 04 Mar 2021 19:23:16 -0500
Received: from mail-qv1-xf36.google.com ([2607:f8b0:4864:20::f36]:42295)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lHyFI-0006NI-K6
 for grub-devel@gnu.org; Thu, 04 Mar 2021 19:23:15 -0500
Received: by mail-qv1-xf36.google.com with SMTP id r5so174833qvv.9
 for <grub-devel@gnu.org>; Thu, 04 Mar 2021 16:23:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=OmX918xmE22tI752PUXxYlR22UDVctdnH6jb+Mu20ZU=;
 b=Rx0JWi2csXnIXUZZ16OpBMnUi6D6LtQmQuq3aGG3dgTvJg/0c+lQ82NN9+gR7bn86U
 FMNLJCgwhhkqOlCx1DSNW8iMA5iS01WWrKPKQ6bPw4CU5FCJW+MUgbCMw5oDx5MrfY/I
 vRi5Rh6YsT7Tzexiw4IWndYRC28Y8/YPY2TMOYRteNBELsXDXZJEur5R4SPwFPkFOuYH
 1Zb3831bVLduA5qR5RSufq95soXhLrfG/hpOZ+kd2P/udFdaa4drFVrBVnf3J4GhMOmH
 KLYgsGjOMs3ObAucuQ707YMRORO0GYUJ6SGhPY6aEZXMTQxXhfJ5nKzGifjnpFJKEQiV
 0CKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=OmX918xmE22tI752PUXxYlR22UDVctdnH6jb+Mu20ZU=;
 b=Hly1yx0zEvuiTpn/o3g8OiWDxbJqTtqIxb0NifD0OIaP5Gzl/knKPxy1E8zWJ3KyXF
 T8tJ56MODsqvu63+cIFLdvNEHBVRLSLO4xR7meR+v7N5ZpebWHrV+xZBCHsMm0JNczDg
 ehbdoUAtIrxdg/EKBS/BaxA9YhkO/P5bEkmzJS6u3ct/P4MLDjfR/jHTnNAXH0SR1dC0
 6g4k+aBpJlXtSEJr1PtrMd3IXJMgi69hZhfvt++Lq/7pbh8u9O+hSKcHfTqxf7KG+G94
 8bKBKgm98DrLjyTzBLziBQmxz9LYZPaTccBB8AmKJbwNCHC4CHfr/aVLtN8r0fwqqGa7
 1opw==
X-Gm-Message-State: AOAM532cbkfcheeF/E0eIRvsPBy8dUguMsHLiP4nSNQ5NeLrjYYoxHEc
 Dy/CC2Cv0Qpt9CiHxkjXuu/VJVQluDdRKg==
X-Google-Smtp-Source: ABdhPJxqtZeXopWdjuxaGm4o3oedULXK7UgyyfjlE2GBqx9w/R6H/py/EYcY/co9tkuW8X+KGFe33g==
X-Received: by 2002:a0c:90c9:: with SMTP id p67mr6618062qvp.14.1614903787202; 
 Thu, 04 Mar 2021 16:23:07 -0800 (PST)
Received: from localhost.localdomain
 ([2605:a601:aac5:3700:9763:81c2:19e4:8a8f])
 by smtp.gmail.com with ESMTPSA id 75sm674558qkd.114.2021.03.04.16.23.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 04 Mar 2021 16:23:06 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH v6 01/14] misc: Format string for grub_error should be a
 literal
Date: Thu,  4 Mar 2021 18:22:32 -0600
Message-Id: <3d410be1a7d059a1d51dd79b0979504c26173ac9.1614903653.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1614903653.git.development@efficientek.com>
References: <cover.1613700218.git.development@efficientek.com>
 <cover.1614903653.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::f36;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf36.google.com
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
X-List-Received-Date: Fri, 05 Mar 2021 00:23:16 -0000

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
index 1f3793ed8..7f44b30f5 100644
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


