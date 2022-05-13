Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1npeTf-0007mu-Vv
	for mharc-grub-devel@gnu.org; Fri, 13 May 2022 19:13:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56258)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1npeTa-0007jv-TV
 for grub-devel@gnu.org; Fri, 13 May 2022 19:13:38 -0400
Received: from mail-vk1-xa29.google.com ([2607:f8b0:4864:20::a29]:46993)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1npeTZ-0007X2-Ep
 for grub-devel@gnu.org; Fri, 13 May 2022 19:13:38 -0400
Received: by mail-vk1-xa29.google.com with SMTP id m203so4890963vke.13
 for <grub-devel@gnu.org>; Fri, 13 May 2022 16:13:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=DOtqk5hIpWNIAoNpZcvvcOEHenJFjat+lGcs8e/n37k=;
 b=1piku5uA1RE8JZiQvGhEFYAtDYkcHuq6U2wcrBcKMnW5iio5ULr2x5yw+8laiCcLWJ
 EgyswQ81iQTfXtUxmH+Mhmu//t77Psn6G8RSXWUsVgtpTBVpp9ME8gdGkEDpPMu6HT4O
 i9vwOQ1FaXl3247TzOxzVIxCY1GGQ8fNTMA7Kkw5VkVvLIpeP7UlsA8RHxkqdHbSR9hd
 A4R8thdSCIrSxkPDJuymMRVLIwQjdE0aokfWP7iD6Hon9J6iiLV7wrMfIPR0w2saY3Mj
 yK/8NpJKEdXYSbaxQAQ3hSLAQnemScnqH4nlpsB52aBw5ap7tJcIFYtQkY+owf1rO5lM
 c6nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=DOtqk5hIpWNIAoNpZcvvcOEHenJFjat+lGcs8e/n37k=;
 b=ua20vFHF6USZKeL5yi96m8ZD9TdKyvtdjYPL0fbqpdVBX+4A4eNyL1RPBNMplhOiiy
 D9WrbzhvCGEmomtfEXKdJf9oCtEpdTjbNKjD2QZy0c84MM/ORmkQiJYVwcMktTjTLLMV
 CUSPv3EzF2gSXPdfZvsJPlbrsThGanawhjugqvBjg34p4CXjm3/h9EYd7ReVWloQyvNU
 kJkXNht3XjuntwWOpJRnA60AW1r0+IgBDGntrRlFcb+FxobkUwcQL/xO6oKLkmtFZZC5
 56fBts+lBq4P0ZWOcsemXfr7UBCM03vVQAYPpjd6yoNdJQbaqe6YnWsSh2b2zlcTMASt
 L4Gg==
X-Gm-Message-State: AOAM532Nh0ULHnyLaB8SkD0z832ijslaIFQ62YDpS9z3d4YCSOg5emtc
 Ci2c/R4G0BboEelywuKNZglXo7kE+Ar5KDjF
X-Google-Smtp-Source: ABdhPJznwE3K3hEHtPDtfcEfHyxWBpGpbCg8Yuu/treEFlecXl7f+E+fI42spY/TpS/aL0HNjA02mw==
X-Received: by 2002:a1f:43c1:0:b0:352:898d:3b16 with SMTP id
 q184-20020a1f43c1000000b00352898d3b16mr3225767vka.5.1652483616429; 
 Fri, 13 May 2022 16:13:36 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 129-20020a1f1387000000b0034e6f1fd067sm423865vkt.49.2022.05.13.16.13.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 13 May 2022 16:13:35 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Peter Jones <pjones@redhat.com>, Robbie Harwood <rharwood@redhat.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 14/15] gdb: Add ability to turn on shell tracing for gdb
 helper script
Date: Fri, 13 May 2022 18:12:47 -0500
Message-Id: <b07b0377289fe1d379db6bc703996c275c8b29a4.1652482822.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1652482822.git.development@efficientek.com>
References: <cover.1652482822.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::a29;
 envelope-from=development@efficientek.com; helo=mail-vk1-xa29.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 13 May 2022 23:13:39 -0000

If envvar GRUB_GDB_TRACE_FILE is set, turn on shell tracing and write
stderr messages, which includes trace messages, to path specified in the
value of the envvar.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/gdb_helper.sh.in | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/grub-core/gdb_helper.sh.in b/grub-core/gdb_helper.sh.in
index 1eaa976fb..13f79bfb0 100644
--- a/grub-core/gdb_helper.sh.in
+++ b/grub-core/gdb_helper.sh.in
@@ -2,6 +2,11 @@
 ### Helper functions for GRUB's GDB script.
 ###
 
+if [ -n "$GRUB_GDB_TRACE_FILE" ]; then
+  set -x
+  exec 2>"$GRUB_GDB_TRACE_FILE"
+fi
+
 alignup() {
   PAD=1
   if [ "$(($1%$2))" -eq 0 ]; then
-- 
2.34.1


