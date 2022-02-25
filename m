Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nNb6k-0007HX-1w
	for mharc-grub-devel@gnu.org; Fri, 25 Feb 2022 08:58:06 -0500
Received: from eggs.gnu.org ([209.51.188.92]:44922)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1nNb69-0007C7-1q
 for grub-devel@gnu.org; Fri, 25 Feb 2022 08:57:29 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124]:36663)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1nNb65-00059y-Gq
 for grub-devel@gnu.org; Fri, 25 Feb 2022 08:57:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1645797444;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=AKahMqeKRYfJvDkbi5LGfaAQ0NVOnDVmpgq/kNCNnNE=;
 b=MmdTsZs3Qoy1BB54nxD3bwZWK79hUzqdPUpCXRvyFKyCa2pTEnDd+PvtuSc1YCQe0gVlw8
 pkqn0FWWeURmuh+7GmiDJwnsIBzLmJaVF373ofVsJQteYNIHbgDzOW6tg0BND7jS7VT6ou
 iTe2N8G3AG9GaXf1CBjuuI6YSGNz/0w=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-519-gJvg6qp3MPWfBe1q-GOtXA-1; Fri, 25 Feb 2022 08:57:23 -0500
X-MC-Unique: gJvg6qp3MPWfBe1q-GOtXA-1
Received: by mail-wr1-f71.google.com with SMTP id
 q12-20020adfbb8c000000b001ea938f79e9so904089wrg.23
 for <grub-devel@gnu.org>; Fri, 25 Feb 2022 05:57:23 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=AKahMqeKRYfJvDkbi5LGfaAQ0NVOnDVmpgq/kNCNnNE=;
 b=ItoaiklA57kIZ37yBy0GxkSde4qNZOhYeVGq+2H1UOTgwh3DJvAeij4+oBBMgPpdgx
 CrZ8NnJsEX4OJpEB7eE2F4bbZdh3SH7B+aPWcR4ccCJi4aODEzNU66f7uDE7YPprCfLB
 EH5u/T8GmX1xtlj7Eavv+Kzcf+DCujz+UGMaN5tz9RHukLglmUEsSNEF72KuwvIWUuZb
 /+RMgyIsZmhgOF3SJXfpd61Vck3fBEeKqcXo5G6W3TBOLRzKCu/Mz8UK8xzUXfi0Ucl/
 cA01aL5JNjnVJjoNRY+jonxxUpEJpQlHW+K68Fi7HJjyoK327hzUFgztIz05ItRot035
 1/Aw==
X-Gm-Message-State: AOAM530acxRRSDkKNOhHnCoB3kkb4MAXw1KSsAu2Aqt9Hfqx8XghR2Ph
 E+celXgAp+5xn4fW1RVEZXHshCTC4vjSwqlfozriHyA2ASKOdZBzey7Wzva68Dkpfaal7ReFTA/
 EVAFZJ0MqD6767bWfIy5R3lnguVYojpLEuzFUzYO70VMN5/iYFJ+rx07nc8nI+QE=
X-Received: by 2002:a05:600c:3b06:b0:37c:3ce4:9a31 with SMTP id
 m6-20020a05600c3b0600b0037c3ce49a31mr2842027wms.192.1645797441763; 
 Fri, 25 Feb 2022 05:57:21 -0800 (PST)
X-Google-Smtp-Source: ABdhPJyzejp1eFlBzvYiSfnsxng8BhOhWrxY1Ql05W89i2ApuO8/axBass30GgHaFkWqvHu54UmGmA==
X-Received: by 2002:a05:600c:3b06:b0:37c:3ce4:9a31 with SMTP id
 m6-20020a05600c3b0600b0037c3ce49a31mr2842012wms.192.1645797441511; 
 Fri, 25 Feb 2022 05:57:21 -0800 (PST)
Received: from t590.redhat.com (lfbn-gre-1-180-51.w90-112.abo.wanadoo.fr.
 [90.112.144.51]) by smtp.gmail.com with ESMTPSA id
 p30-20020a1c545e000000b003811f9102c0sm3911049wmi.32.2022.02.25.05.57.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Feb 2022 05:57:21 -0800 (PST)
From: =?UTF-8?q?Renaud=20M=C3=A9trich?= <rmetrich@redhat.com>
To: grub-devel@gnu.org
Cc: =?UTF-8?q?Renaud=20M=C3=A9trich?= <rmetrich@redhat.com>
Subject: [PATCH v4 2/3] search: refactor --no-floppy option to have something
 generic
Date: Fri, 25 Feb 2022 14:57:16 +0100
Message-Id: <20220225135717.66410-3-rmetrich@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20220225135717.66410-1-rmetrich@redhat.com>
References: <20220225135717.66410-1-rmetrich@redhat.com>
MIME-Version: 1.0
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=rmetrich@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=rmetrich@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.082,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Fri, 25 Feb 2022 13:57:37 -0000
X-List-Received-Date: Fri, 25 Feb 2022 13:57:37 -0000

Signed-off-by: Renaud Métrich <rmetrich@redhat.com>
---
 grub-core/commands/search.c      |  8 ++++----
 grub-core/commands/search_wrap.c | 13 +++++++------
 include/grub/search.h            | 14 +++++++++++---
 3 files changed, 22 insertions(+), 13 deletions(-)

diff --git a/grub-core/commands/search.c b/grub-core/commands/search.c
index 51656e361..197eccdf8 100644
--- a/grub-core/commands/search.c
+++ b/grub-core/commands/search.c
@@ -47,7 +47,7 @@ struct search_ctx
 {
   const char *key;
   const char *var;
-  int no_floppy;
+  enum search_flags flags;
   char **hints;
   unsigned nhints;
   int count;
@@ -62,7 +62,7 @@ iterate_device (const char *name, void *data)
   int found = 0;
 
   /* Skip floppy drives when requested.  */
-  if (ctx->no_floppy &&
+  if (ctx->flags & SEARCH_FLAGS_NO_FLOPPY &&
       name[0] == 'f' && name[1] == 'd' && name[2] >= '0' && name[2] <= '9')
     return 0;
 
@@ -261,13 +261,13 @@ try (struct search_ctx *ctx)
 }
 
 void
-FUNC_NAME (const char *key, const char *var, int no_floppy,
+FUNC_NAME (const char *key, const char *var, enum search_flags flags,
 	   char **hints, unsigned nhints)
 {
   struct search_ctx ctx = {
     .key = key,
     .var = var,
-    .no_floppy = no_floppy,
+    .flags = flags,
     .hints = hints,
     .nhints = nhints,
     .count = 0,
diff --git a/grub-core/commands/search_wrap.c b/grub-core/commands/search_wrap.c
index 47fc8eb99..1085218c5 100644
--- a/grub-core/commands/search_wrap.c
+++ b/grub-core/commands/search_wrap.c
@@ -89,6 +89,7 @@ grub_cmd_search (grub_extcmd_context_t ctxt, int argc, char **args)
   const char *id = 0;
   int i = 0, j = 0, nhints = 0;
   char **hints = NULL;
+  enum search_flags flags;
 
   if (state[SEARCH_HINT].set)
     for (i = 0; state[SEARCH_HINT].args[i]; i++)
@@ -180,15 +181,15 @@ grub_cmd_search (grub_extcmd_context_t ctxt, int argc, char **args)
       goto out;
     }
 
+  if (state[SEARCH_NO_FLOPPY].set)
+    flags |= SEARCH_FLAGS_NO_FLOPPY;
+
   if (state[SEARCH_LABEL].set)
-    grub_search_label (id, var, state[SEARCH_NO_FLOPPY].set, 
-		       hints, nhints);
+    grub_search_label (id, var, flags, hints, nhints);
   else if (state[SEARCH_FS_UUID].set)
-    grub_search_fs_uuid (id, var, state[SEARCH_NO_FLOPPY].set,
-			 hints, nhints);
+    grub_search_fs_uuid (id, var, flags, hints, nhints);
   else if (state[SEARCH_FILE].set)
-    grub_search_fs_file (id, var, state[SEARCH_NO_FLOPPY].set, 
-			 hints, nhints);
+    grub_search_fs_file (id, var, flags, hints, nhints);
   else
     grub_error (GRUB_ERR_INVALID_COMMAND, "unspecified search type");
 
diff --git a/include/grub/search.h b/include/grub/search.h
index d80347df3..bbfa6a787 100644
--- a/include/grub/search.h
+++ b/include/grub/search.h
@@ -19,11 +19,19 @@
 #ifndef GRUB_SEARCH_HEADER
 #define GRUB_SEARCH_HEADER 1
 
-void grub_search_fs_file (const char *key, const char *var, int no_floppy,
+enum search_flags
+  {
+    SEARCH_FLAGS_NO_FLOPPY	= 1
+  };
+
+void grub_search_fs_file (const char *key, const char *var,
+			  enum search_flags flags,
 			  char **hints, unsigned nhints);
-void grub_search_fs_uuid (const char *key, const char *var, int no_floppy,
+void grub_search_fs_uuid (const char *key, const char *var,
+			  enum search_flags flags,
 			  char **hints, unsigned nhints);
-void grub_search_label (const char *key, const char *var, int no_floppy,
+void grub_search_label (const char *key, const char *var,
+			enum search_flags flags,
 			char **hints, unsigned nhints);
 
 #endif
-- 
2.34.1


