Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pgnTy-0007rA-T7
	for mharc-grub-devel@gnu.org; Mon, 27 Mar 2023 10:05:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1pgnTs-0007oE-Ui
 for grub-devel@gnu.org; Mon, 27 Mar 2023 10:05:53 -0400
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1pgnTm-0002sN-OH
 for grub-devel@gnu.org; Mon, 27 Mar 2023 10:05:52 -0400
Received: by mail-pl1-x62a.google.com with SMTP id u10so8531288plz.7
 for <grub-devel@gnu.org>; Mon, 27 Mar 2023 07:05:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=axtens.net; s=google; t=1679925933;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=/oZBW//xR7f5iq5r3ik7gyBgEUrXH2awdWP5+sAEzlw=;
 b=YjQ4W9M+U0b/Xld026oSmoiobB3ZEtScIiyikufQkci6FVrtbR0E9IpYW9v14caIlI
 DUUGKxIOcJg4FJDkGJ6wfwwiEa0vHOLrHPse7Vkr2rpIIZ5f9PtrPQoQvxjQZ5HTmsXc
 WyXBoyOlvctoM01l2F5M29/f+upT0AtNOmPbM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112; t=1679925933;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=/oZBW//xR7f5iq5r3ik7gyBgEUrXH2awdWP5+sAEzlw=;
 b=AUVfNXEoFRMkWnlgXrRNuT7Z6D8wEe2w27WcT5Zc27c7iWLuLADjFlYjDh2vZ5Bqu8
 FFyb9RuJQv6gHTIAN9W5pR7LkPcqfdfvBeEbLBg38Mdy3LTjvX1fYP4ziBIDnbnyfSGZ
 y2S7O6Ca2RPeU1CmbNk1TETzMpc5KSHsYK4p0/1I0jPr0osNln0kSB8eVzC/GRGJcceV
 QXGngW9A9fDEFwWfPzW5PK4U/ejCNoUU8wl4NfOyW8rlSVOrjcec1+XC/jwCaYGKZUUv
 xDDMvkv25j2Y9MTi3yEt/Kvws8Btc5oD2PvGFki7yeR+7gH8VUGadKW9pf/lhzufXOqd
 zvZA==
X-Gm-Message-State: AAQBX9f3GH9R5SWrMpGgyfsmbXE9gSnPmCnPM1lUEqj0DAymXAREPTMR
 FTpKIWUttRq1LEPw0zMPeYR5csQwWJ8Ou3htbXs=
X-Google-Smtp-Source: AKy350YCHLp9LWpcOfRF6BkELwzVe3VaXyIvk7DTtjAZOJoexjhBsNiQIJNm5qoK40DjgtRKjyOQnQ==
X-Received: by 2002:a17:902:ce8e:b0:1a0:65ae:df32 with SMTP id
 f14-20020a170902ce8e00b001a065aedf32mr14800636plg.37.1679925933137; 
 Mon, 27 Mar 2023 07:05:33 -0700 (PDT)
Received: from linkitivity.lan (123-243-125-234.tpgi.com.au. [123.243.125.234])
 by smtp.gmail.com with ESMTPSA id
 c11-20020a170902aa4b00b001a1fe42a141sm8493032plr.115.2023.03.27.07.05.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 27 Mar 2023 07:05:32 -0700 (PDT)
From: Daniel Axtens <dja@axtens.net>
To: grub-devel@gnu.org
Cc: Daniel Axtens <dja@axtens.net>
Subject: [PATCH 4/6] tests: create a fuzzer for the jpeg image format
Date: Tue, 28 Mar 2023 01:04:57 +1100
Message-Id: <20230327140459.601018-5-dja@axtens.net>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20230327140459.601018-1-dja@axtens.net>
References: <20230327140459.601018-1-dja@axtens.net>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62a;
 envelope-from=dja@axtens.net; helo=mail-pl1-x62a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 27 Mar 2023 14:05:53 -0000

As with png, but this time testing jpeg.

Signed-off-by: Daniel Axtens <dja@axtens.net>
---
 .gitignore                  |  1 +
 Makefile.util.def           | 21 +++++++++++++++++++++
 grub-core/tests/fuzz/jpeg.c |  3 +++
 3 files changed, 25 insertions(+)
 create mode 100644 grub-core/tests/fuzz/jpeg.c

diff --git a/.gitignore b/.gitignore
index 05cb43189156..1e0340662033 100644
--- a/.gitignore
+++ b/.gitignore
@@ -37,6 +37,7 @@ grub-emu
 grub-emu-lite
 grub-emu-lite.exe
 grub-emu.exe
+grub-fuzz-jpeg
 grub-fuzz-png
 grub-macho2img
 grub_emu_init.c
diff --git a/Makefile.util.def b/Makefile.util.def
index decced46ec19..49d2c67a29f1 100644
--- a/Makefile.util.def
+++ b/Makefile.util.def
@@ -1487,3 +1487,24 @@ program = {
 
   condition = COND_ENABLE_FUZZERS;
 };
+
+program = {
+  name = grub-fuzz-jpeg;
+
+  nostrip = common;
+
+  common = grub-core/video/readers/jpeg.c;
+  common = grub-core/video/bitmap.c;
+  common = grub-core/io/bufio.c;
+
+  extra_dist = grub-core/tests/fuzz/imageXX.c;
+  common = grub-core/tests/fuzz/jpeg.c;
+
+  ldadd = 'libfuzzkern.a grub-core/lib/gnulib/libgnu.a $(LIBDEVMAPPER)';
+
+  cppflags = '-DFUZZING_BUILD_MODE_UNSAFE_FOR_PRODUCTION';
+  cflags='-fsanitize=fuzzer-no-link';
+  ldflags='-fsanitize=fuzzer';
+
+  condition = COND_ENABLE_FUZZERS;
+};
diff --git a/grub-core/tests/fuzz/jpeg.c b/grub-core/tests/fuzz/jpeg.c
new file mode 100644
index 000000000000..f23923d91789
--- /dev/null
+++ b/grub-core/tests/fuzz/jpeg.c
@@ -0,0 +1,3 @@
+#define IMG_EXTENSION "jpg"
+#define MODULE_INIT grub_jpeg_init
+#include "imageXX.c"
-- 
2.25.1


