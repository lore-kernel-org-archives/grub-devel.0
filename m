Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pFLrs-00021Y-8s
	for mharc-grub-devel@gnu.org; Tue, 10 Jan 2023 16:09:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pFLrl-0001y3-Gr
 for grub-devel@gnu.org; Tue, 10 Jan 2023 16:09:06 -0500
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pFLrh-0002br-6O
 for grub-devel@gnu.org; Tue, 10 Jan 2023 16:09:03 -0500
Received: by mail-pj1-x1030.google.com with SMTP id
 cp9-20020a17090afb8900b00226a934e0e5so2090878pjb.1
 for <grub-devel@gnu.org>; Tue, 10 Jan 2023 13:08:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=jm05jxJ5az8ylnU13Nq868W40gdN7kAQZ7GiKiKl9EA=;
 b=x1+Fw1on1NImZXKdasyBO+4yvyfwMChbh9OQU6tcEopU6H1yMMlWGmgDNtr01Tp9xU
 mN+wPFI6DwvKdcQI6ekrzcHiObP8Pqlvc1ptBkgvjO3agy/OK9Jq/yOIff0ZlV25TwPU
 L7YzV/E+7QVYJYUaqOTyddG6TAsRBhqVKOBuMOepeSv0C0JiA+W/B8rC5xpb7ovpoYaF
 MR2TOqHdI/fsvzcX+mwEovWWezG6y5q2Nmhbaqp6Olc2iLPfgz3qLNZ6mm4mYHuPR4b0
 VMUGX5DNy8ApYmia3pS+DC8u/Da2tBAdVnIspPMN8tHGrIL99g3pylZE9/FI2gXP5rqZ
 1tgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=jm05jxJ5az8ylnU13Nq868W40gdN7kAQZ7GiKiKl9EA=;
 b=kdxs21y6K0yQv3OZILKeE3zQoM7XV4LExAcWLGfRSjquzEIscUP0yr4BM0g2SaMWfi
 +OTlzXO6xkl6i47lSgWZfawpLwQRqo1bZ5P6h1sWR6DlIwUTtRAhUSJJd3SQDxwQWRVX
 ZnXHGk4B8rTr7ZdIxAoB9NDvu0E5XycYZSB3Ze+DxzHvz+O0XTuIeuz4LpeEZqE8Chse
 O4gUz0wRc4JePpFE83n/32VkY2pbUxjbmSY2YzpNF2XOMCKnq2kYzWGbRGE11v2bJPkq
 cl74bKw/mbmTlPtyN8gfH00s1cgFld2bhHnlHglaCs9yFMmxghpMC7QZPbeHI9CNJRRF
 vlKQ==
X-Gm-Message-State: AFqh2kr5zkwu9Eur/4TuYByURqL2vy9JiPjtHlNhIM4EdJsMLm1cLK5s
 A5a5p8Uv/4bY5vzlQVmLHmsPLl/hhlHdtqXe
X-Google-Smtp-Source: AMrXdXsEZoPCdHTFq0yfM+hq5w3TLH1nvEkSIn13XvuUYKfaWe/4J4uCzoD0ylGB71R24i+LMSOfmw==
X-Received: by 2002:a05:6a20:842a:b0:b5:d63e:93c3 with SMTP id
 c42-20020a056a20842a00b000b5d63e93c3mr12822615pzd.1.1673384934471; 
 Tue, 10 Jan 2023 13:08:54 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.254.238.56])
 by smtp.gmail.com with ESMTPSA id
 y24-20020aa79438000000b00574ebfdc721sm8832626pfo.16.2023.01.10.13.08.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 10 Jan 2023 13:08:53 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 3/3] misc: efi: Fix spacing
Date: Tue, 10 Jan 2023 15:08:35 -0600
Message-Id: <20230110210835.1246128-4-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20230110210835.1246128-1-development@efficientek.com>
References: <20230110210835.1246128-1-development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1030;
 envelope-from=development@efficientek.com; helo=mail-pj1-x1030.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 10 Jan 2023 21:09:07 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 include/grub/efi/api.h | 58 +++++++++++++++++++++---------------------
 1 file changed, 29 insertions(+), 29 deletions(-)

diff --git a/include/grub/efi/api.h b/include/grub/efi/api.h
index 75efb4d4c2..9e17b675bb 100644
--- a/include/grub/efi/api.h
+++ b/include/grub/efi/api.h
@@ -1077,8 +1077,8 @@ typedef struct grub_efi_input_key grub_efi_input_key_t;
 typedef grub_efi_uint8_t grub_efi_key_toggle_state_t;
 struct grub_efi_key_state
 {
-	grub_efi_uint32_t key_shift_state;
-	grub_efi_key_toggle_state_t key_toggle_state;
+  grub_efi_uint32_t key_shift_state;
+  grub_efi_key_toggle_state_t key_toggle_state;
 };
 typedef struct grub_efi_key_state grub_efi_key_state_t;
 
@@ -1170,10 +1170,10 @@ struct grub_efi_boot_services
 		grub_efi_timer_delay_t type,
 		grub_efi_uint64_t trigger_time);
 
-   grub_efi_status_t
-   (*wait_for_event) (grub_efi_uintn_t num_events,
-		      grub_efi_event_t *event,
-		      grub_efi_uintn_t *index);
+  grub_efi_status_t
+  (*wait_for_event) (grub_efi_uintn_t num_events,
+		     grub_efi_event_t *event,
+		     grub_efi_uintn_t *index);
 
   grub_efi_status_t
   (*signal_event) (grub_efi_event_t event);
@@ -1184,11 +1184,11 @@ struct grub_efi_boot_services
   grub_efi_status_t
   (*check_event) (grub_efi_event_t event);
 
-   grub_efi_status_t
-   (*install_protocol_interface) (grub_efi_handle_t *handle,
-				  grub_efi_guid_t *protocol,
-				  grub_efi_interface_type_t protocol_interface_type,
-				  void *protocol_interface);
+  grub_efi_status_t
+  (*install_protocol_interface) (grub_efi_handle_t *handle,
+				 grub_efi_guid_t *protocol,
+				 grub_efi_interface_type_t protocol_interface_type,
+				 void *protocol_interface);
 
   grub_efi_status_t
   (*reinstall_protocol_interface) (grub_efi_handle_t handle,
@@ -1454,29 +1454,29 @@ typedef grub_efi_status_t (*grub_efi_key_notify_function_t) (
 
 struct grub_efi_simple_text_input_ex_interface
 {
-	grub_efi_status_t
-	(*reset) (struct grub_efi_simple_text_input_ex_interface *this,
-		  grub_efi_boolean_t extended_verification);
+  grub_efi_status_t
+  (*reset) (struct grub_efi_simple_text_input_ex_interface *this,
+	    grub_efi_boolean_t extended_verification);
 
-	grub_efi_status_t
-	(*read_key_stroke) (struct grub_efi_simple_text_input_ex_interface *this,
-			    grub_efi_key_data_t *key_data);
+  grub_efi_status_t
+  (*read_key_stroke) (struct grub_efi_simple_text_input_ex_interface *this,
+		      grub_efi_key_data_t *key_data);
 
-	grub_efi_event_t wait_for_key;
+  grub_efi_event_t wait_for_key;
 
-	grub_efi_status_t
-	(*set_state) (struct grub_efi_simple_text_input_ex_interface *this,
-		      grub_efi_key_toggle_state_t *key_toggle_state);
+  grub_efi_status_t
+  (*set_state) (struct grub_efi_simple_text_input_ex_interface *this,
+	        grub_efi_key_toggle_state_t *key_toggle_state);
 
-	grub_efi_status_t
-	(*register_key_notify) (struct grub_efi_simple_text_input_ex_interface *this,
-				grub_efi_key_data_t *key_data,
-				grub_efi_key_notify_function_t key_notification_function,
-				void **notify_handle);
+  grub_efi_status_t
+  (*register_key_notify) (struct grub_efi_simple_text_input_ex_interface *this,
+			  grub_efi_key_data_t *key_data,
+			  grub_efi_key_notify_function_t key_notification_function,
+			  void **notify_handle);
 
-	grub_efi_status_t
-	(*unregister_key_notify) (struct grub_efi_simple_text_input_ex_interface *this,
-				  void *notification_handle);
+  grub_efi_status_t
+  (*unregister_key_notify) (struct grub_efi_simple_text_input_ex_interface *this,
+			    void *notification_handle);
 };
 typedef struct grub_efi_simple_text_input_ex_interface grub_efi_simple_text_input_ex_interface_t;
 
-- 
2.34.1


