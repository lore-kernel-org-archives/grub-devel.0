Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lHcoJ-0006OE-Ht
	for mharc-grub-devel@gnu.org; Wed, 03 Mar 2021 20:29:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:35796)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lHcoG-0006No-NN
 for grub-devel@gnu.org; Wed, 03 Mar 2021 20:29:48 -0500
Received: from mail-pg1-x52d.google.com ([2607:f8b0:4864:20::52d]:45429)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lHcoF-0001g7-1a
 for grub-devel@gnu.org; Wed, 03 Mar 2021 20:29:48 -0500
Received: by mail-pg1-x52d.google.com with SMTP id p21so17718990pgl.12
 for <grub-devel@gnu.org>; Wed, 03 Mar 2021 17:29:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=2KUh41ICEPaf6dkVu/ANMR3+CqWSynHEsDLsnm3MHg4=;
 b=yi8J63JnsfaWdq2XC7AazIeOqKG3RvSqrdUiZZ8aHEFqmXwyQihrXoHMp+XUnhGXSh
 0qJIZzfcixu+Wp8Gbaocsz9DsydJ9gTWBZtv27n5KOkpSklDEhz9CJ8qtzSU2+atOVfQ
 7MzIvUPm5DSDUdbGOZXuZUNZ/2UclvArDQz3gtH+C3A6x+1lieZcYtX0sPj6v70a340M
 ku1wBZ05+0OKq8wcUFxLGGEuOPcv3qXhQkq0t84iUAv10LB1Rv/sBofS0t2JvPuN4NvN
 MQuf0DtBkhOyrmWTyrYSY28Ah/EhU1DWjqvLFEDopirec7WIX2XjBLX0R7EhJBaFNPWX
 XS1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=2KUh41ICEPaf6dkVu/ANMR3+CqWSynHEsDLsnm3MHg4=;
 b=Nu+NY/13muSpG2CZrR9E2mxBAEsy2EXyGJ0ngDG4fym3YUxBjTrcRr7zpBzCWdAtOg
 1bX/p8WZnKtmKQ8jZKnqQ8h4USx1f6J9ETxhvZnkZ3Wo0QnyqzblfLUoZNrPEUi2TIk0
 bIPh+xr5vBhhCsLNQqOLqUC5MkiC4QjlISzFIXw9dvK+RmeRmmFzS6oNArITYp3PJ5ih
 n4IlOGG1HSR/CR5pDHFBGnUfjsDbOA3/KNnTXVKmAxoLhZwkEs0cwRmF7l1Ea17+KMTT
 VzcYq0PnmkWSEjlnPTO9yQHUuWR/cwnmDcO/PdOOKvdigNjxSnVFwSHTLPOhGGQwKLEE
 l+eg==
X-Gm-Message-State: AOAM530q8RtUSGrMJptvlR5tPjLLmfVgXNn0nGCX6ZyE+pH/6TZJV40f
 XqAfX7oWpWUlTShAUFBtejMAiYRE2EM4oA==
X-Google-Smtp-Source: ABdhPJwWe5M0AXB6hcN97KNhMLl4TabfwJ5V40IGU2tqBTlEC8CPXraC3kiuVrRohfDPrsacH0tvfw==
X-Received: by 2002:a63:588:: with SMTP id 130mr1483987pgf.375.1614821385198; 
 Wed, 03 Mar 2021 17:29:45 -0800 (PST)
Received: from localhost.localdomain
 ([2605:a601:aac5:3700:a76b:9596:1e1a:28ee])
 by smtp.gmail.com with ESMTPSA id c193sm318190pfc.180.2021.03.03.17.29.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 03 Mar 2021 17:29:44 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH v5 01/13] misc: Format string for grub_error should be a
 literal
Date: Wed,  3 Mar 2021 19:29:06 -0600
Message-Id: <c23a3e4088e9ba617dc3e4b25e131b607c5f3ac0.1614820843.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1614820843.git.development@efficientek.com>
References: <cover.1613700218.git.development@efficientek.com>
 <cover.1614820843.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52d;
 envelope-from=development@efficientek.com; helo=mail-pg1-x52d.google.com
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
X-List-Received-Date: Thu, 04 Mar 2021 01:29:49 -0000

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


