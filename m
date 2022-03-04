Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nQ1eN-0001o3-EO
	for mharc-grub-devel@gnu.org; Fri, 04 Mar 2022 01:42:51 -0500
Received: from eggs.gnu.org ([209.51.188.92]:52022)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ehaouas@noos.fr>) id 1nQ1eF-0001hl-CE
 for grub-devel@gnu.org; Fri, 04 Mar 2022 01:42:43 -0500
Received: from smtp26.services.sfr.fr ([93.17.128.192]:40135)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ehaouas@noos.fr>) id 1nQ1eC-0005Px-8c
 for grub-devel@gnu.org; Fri, 04 Mar 2022 01:42:42 -0500
X-mail-filterd: {"version":"1.3.4", "queueID":"4K8yvx67nXz1LQKdG",
 "contextId":"b35689dc-11a9-40a2-86ba-db51a9bbf9d7"}
Received: from debian.numericable.fr (89-156-196-228.rev.numericable.fr
 [89.156.196.228])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by msfrf2606.sfr.fr (SMTP Server) with ESMTPS id 4K8yvx67nXz1LQKdG;
 Fri,  4 Mar 2022 07:42:37 +0100 (CET)
X-mail-filterd: {"version":"1.3.4", "queueID":"4K8yvx5Ntbz1LQKcv",
 "contextId":"7ca4db10-916b-4040-8110-a88b226c5cf0"}
X-sfr-mailing: LEGIT
X-sfr-spamrating: 40
X-sfr-spam: not-spam
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=noos.fr; s=202006;
 t=1646376157; h=From:To:Cc:Subject:Date:In-Reply-To:References; bh=C0/W16HubS
 LoIDMXhzAkHhALPWAwu8I1MMswxus1BBY=; b=lLjb2oDvnA4yakXDAXbqvdBJbg7ZgxjnVq7XEo
 iED94qwzkt8JjeOquPzJERy4uzyyU2SLv2lIMPy8WY4Au6XWPcy3AHfnPmMPI0tAsMFHo7tLtfUS
 iVpO1Kxi0eUnPdtFt0uKfKh6w4tjjC0d6XVS84H2SLUsiUmw3aCfHKETY61W/Qe9lxBsuMFd5Hcq
 mNv3xKfWf+FMddYQSwJNKH0J+nb236/eHEplMjeeANs5bhu8zxvyPhGe9Cqw2tyLu3mlB+JX0+mz
 Luxzgboj8XfOammzZUk7RdKe2hFuDyGL2L8FaaKbEtnAWAp+Ci5bq1gc61mncQhEhjg/vDFebEWA
 ==
Received: from debian.numericable.fr (89-156-196-228.rev.numericable.fr
 [89.156.196.228])
 by msfrf2606.sfr.fr (SMTP Server) with ESMTP id 4K8yvx5Ntbz1LQKcv;
 Fri,  4 Mar 2022 07:42:37 +0100 (CET)
Received: from debian.numericable.fr (89-156-196-228.rev.numericable.fr
 [89.156.196.228])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 (Authenticated sender: ehaouas@noos.fr)
 by msfrf2606.sfr.fr (SMTP Server) with ESMTPSA;
 Fri,  4 Mar 2022 07:42:37 +0100 (CET)
Authentication-Results: sfr.fr; auth=pass (LOGIN) smtp.auth=ehaouas@noos.fr
From: Elyes Haouas <ehaouas@noos.fr>
To: grub-devel@gnu.org
Cc: Elyes Haouas <ehaouas@noos.fr>
Subject: [PATCH 06/21] gfxmenu: Remove trailing whitespaces
Date: Fri,  4 Mar 2022 07:42:00 +0100
Message-Id: <20220304064215.2474-6-ehaouas@noos.fr>
X-Mailer: git-send-email 2.35.1
In-Reply-To: <20220304064215.2474-1-ehaouas@noos.fr>
References: <20220304064215.2474-1-ehaouas@noos.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=93.17.128.192; envelope-from=ehaouas@noos.fr;
 helo=smtp26.services.sfr.fr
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
X-List-Received-Date: Fri, 04 Mar 2022 06:42:43 -0000

Signed-off-by: Elyes Haouas <ehaouas@noos.fr>
---
 grub-core/gettext/gettext.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/grub-core/gettext/gettext.c b/grub-core/gettext/gettext.c
index 4d02e62c1..7a1c14e4f 100644
--- a/grub-core/gettext/gettext.c
+++ b/grub-core/gettext/gettext.c
@@ -51,7 +51,7 @@ struct header
   grub_uint32_t offset_translation;
 };
 
-struct string_descriptor 
+struct string_descriptor
 {
   grub_uint32_t length;
   grub_uint32_t offset;
@@ -206,7 +206,7 @@ grub_gettext_translate_real (struct grub_gettext_context *ctx,
 	    }
 	  grub_error_pop ();
 	  depth--;
-	  return ret;      
+	  return ret;
 	}
     }
 
@@ -235,7 +235,7 @@ grub_gettext_translate_real (struct grub_gettext_context *ctx,
 	    }
 	  grub_error_pop ();
 	  depth--;
-	  return ret;      
+	  return ret;
 	}
     }
 
@@ -452,7 +452,7 @@ void
 grub_gettext_reread_prefix (const char *val)
 {
   grub_err_t err;
-  err = grub_gettext_init_ext (&main_context, grub_env_get ("lang"), 
+  err = grub_gettext_init_ext (&main_context, grub_env_get ("lang"),
 			       grub_env_get ("locale_dir"),
 			       val);
   if (err)
@@ -519,7 +519,7 @@ GRUB_MOD_INIT (gettext)
   grub_register_command_p1 ("gettext", grub_cmd_translate,
 			    N_("STRING"),
 			    /* TRANSLATORS: It refers to passing the string through gettext.
-			       So it's "translate" in the same meaning as in what you're 
+			       So it's "translate" in the same meaning as in what you're
 			       doing now.
 			     */
 			    N_("Translates the string with the current settings."));
-- 
2.35.1


