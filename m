Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pFLly-0000jq-UW
	for mharc-grub-devel@gnu.org; Tue, 10 Jan 2023 16:03:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pFLlk-0000ix-0L
 for grub-devel@gnu.org; Tue, 10 Jan 2023 16:02:52 -0500
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pFLli-0001fA-1t
 for grub-devel@gnu.org; Tue, 10 Jan 2023 16:02:51 -0500
Received: by mail-pj1-x1035.google.com with SMTP id q64so13701996pjq.4
 for <grub-devel@gnu.org>; Tue, 10 Jan 2023 13:02:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=jocxPlBIeyJrKygxWNwcHuEAV7FqtDKX8keF0lt6jzA=;
 b=QOztxf0gJwKplnb7BLafTaoS5/5fIE3eqHSlM6ihYfF5iMMoAZOksF3SHEBEfeydge
 2G7BqFPIcQ8jO7BI/kIliLfSculJx7G0wHxpICEEJb8g8nwddfAWXFqg/9HsPMeF/2et
 vX6piMpUE5fb/RQLngkVKp2wBvBal/0BI0rTZobfTHDCBEN/YW6v/ePW+YNM5LckgXA0
 HkSufgYltA9jgwvxjHl7YEuAzKkUc/6z/hv0PlrWyrykmVNABi47Yo8YR2Ug8GQ4qnC6
 ijWr0V9PNiyS9EJ/r3pwdD25vfcySWSgyY93xQNQd9hIUH51cUpbe7zEGva4k7sezuE7
 DR1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=jocxPlBIeyJrKygxWNwcHuEAV7FqtDKX8keF0lt6jzA=;
 b=qfNn+83ofbqlh6hJ1f18eGLRDRpDG2gV7Caqhx70g9weGr2x++OiljhwguZ9ZGa0Im
 lQS7XbKzPFi/EFmm+ssw4zVOxSldzJpdJHkqjUSCwDUStwYh8qGtI5EZe3QK6ix7emSD
 ilfCG+k6tuGsTXBEHANoLeem4o1SVuJ/LXYwVXi1lckBKO7oPaks2YJ00zWreSAOMHpQ
 bPikYBDzLVvau7unrRQ0+jMZmk0tPJ5/H8P5JrjTzopO8DFZeIMGBE45K0G15LUa3AHa
 b9kuO6MqzexNaErLl2Qxfa84xtFA51pvw1LMcvZuRiy7+3fbUHo4nxfrjb+0ndUwVtuk
 rOqA==
X-Gm-Message-State: AFqh2ko8XoXAbRhA+ox1caAS4vvSFgV/MNdmtioydUIS/ZDOc342Iq+u
 UGH/BbAeqXFJwWujUnFQA45GMMigGOcwo4TX
X-Google-Smtp-Source: AMrXdXvYX6azGX7w1Z26xaBFxEElIwYqruuj9jeIDhODOP5VVl607e/vhYjZV4gfdakPaZXg3h74Vg==
X-Received: by 2002:a17:90a:65c5:b0:226:5900:f2f4 with SMTP id
 i5-20020a17090a65c500b002265900f2f4mr104446pjs.4.1673384567794; 
 Tue, 10 Jan 2023 13:02:47 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.254.238.56])
 by smtp.gmail.com with ESMTPSA id
 c5-20020a17090abf0500b001fb1de10a4dsm7468043pjs.33.2023.01.10.13.02.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 10 Jan 2023 13:02:46 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH] tests: Fix help test to reflect updated help output
Date: Tue, 10 Jan 2023 15:02:15 -0600
Message-Id: <20230110210215.1245916-1-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1035;
 envelope-from=development@efficientek.com; helo=mail-pj1-x1035.google.com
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
X-List-Received-Date: Tue, 10 Jan 2023 21:02:52 -0000

Commit f5759a878 (normal/help: Add paging instructions to normal and help
prompts) changed the output of the help command, which broke the help
test. This change allows the test to pass.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 tests/help_test.in | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/tests/help_test.in b/tests/help_test.in
index b08cf20138..630e9860ae 100644
--- a/tests/help_test.in
+++ b/tests/help_test.in
@@ -8,6 +8,9 @@ Show a help message.
 
 -h, --help              Display this help and exit.
 -u, --usage             Display the usage of this command and exit.
+
+
+To enable less(1)-like paging, \"set pager=1\".
 Hello World"
 outpu="$(echo 'help help; hello' | @builddir@/grub-shell)"
 
-- 
2.34.1


