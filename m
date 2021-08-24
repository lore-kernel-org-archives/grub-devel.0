Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mIWYC-0008CS-T5
	for mharc-grub-devel@gnu.org; Tue, 24 Aug 2021 09:33:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40790)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1mIWYA-00085l-VV
 for grub-devel@gnu.org; Tue, 24 Aug 2021 09:33:10 -0400
Received: from mail-pg1-x52f.google.com ([2607:f8b0:4864:20::52f]:37573)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1mIWY6-0003G2-LP
 for grub-devel@gnu.org; Tue, 24 Aug 2021 09:33:10 -0400
Received: by mail-pg1-x52f.google.com with SMTP id 17so19780375pgp.4
 for <grub-devel@gnu.org>; Tue, 24 Aug 2021 06:33:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axtens.net; s=google;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=Z/gzQvt0ZtdVdo1JkN823h4ctN0c7lr+DvP4GxyTw9U=;
 b=FU04GwL3hAZF+6b1iQrOceF80F0JWUArM01zuaqbOswfH6F6tlHmt9EcDP2Vp7uMny
 F3z4qZHFLJ0xyAARYo21AMMuB4CchmaFxDQpD6H+VSYrP7E1SYEH6GV9w3pmQt75CI6d
 2km4G78wpaOdG3R7Aft5us7BzbRAA7NXYcttQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=Z/gzQvt0ZtdVdo1JkN823h4ctN0c7lr+DvP4GxyTw9U=;
 b=fhFzvPd3x2L5DQEMu1wtJgLdqIlgORdEjowK/5/GGnlDu2Zms2CTv4ggna+f5qbYdS
 P7I3gDEEdX6a0l7KrymHGkfyYgOVelMYm3XchOPocvhlacuwxC6LAOPAFtLenZvWgsau
 00ptfMo/lvmUiM0sJfnYlLc9+7hYOGTQ9hnS+VYm+gafqQTKUzN3b25uL29WrGp7DNbX
 /WJOhxtTNyy7LNjPp8OuIvTVf6HOBMttf3Qd4tAE07Z50C1tmanQKfgWVQRMiInumtxJ
 veEu5+/iDlkd9odvt9zfDZr5tJvsTxpuoWmoT5hBsQkwmLgJu99unFi2lws/8XvY/w7F
 1GIw==
X-Gm-Message-State: AOAM530JE6Q1+AXr/3SsoIn1nmyBz55R0hqZinBKVtxJi+kkVtqquekh
 3ua8p5RrR52qQ6LtaDHAzk1+BUczKBkWZA==
X-Google-Smtp-Source: ABdhPJwkEVpC2xhLhTYZG0R9oUsQSjoTcZqdQXe0yBdM7zp5fQWJY1NkageJmESyQ6yJKB6PNFjvew==
X-Received: by 2002:aa7:8754:0:b0:3e2:1de:4f92 with SMTP id
 g20-20020aa78754000000b003e201de4f92mr39407652pfo.16.1629811985210; 
 Tue, 24 Aug 2021 06:33:05 -0700 (PDT)
Received: from localhost ([2001:4479:e200:df00:90ee:2749:b9b1:fb92])
 by smtp.gmail.com with ESMTPSA id n21sm1055742pfo.61.2021.08.24.06.33.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 24 Aug 2021 06:33:04 -0700 (PDT)
From: Daniel Axtens <dja@axtens.net>
To: grub-devel@gnu.org
Cc: Daniel Axtens <dja@axtens.net>
Subject: [RFC PATCH 5/7] powerpc: Support Rust
Date: Tue, 24 Aug 2021 23:32:41 +1000
Message-Id: <20210824133243.3296813-6-dja@axtens.net>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <20210824133243.3296813-1-dja@axtens.net>
References: <20210824133243.3296813-1-dja@axtens.net>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52f;
 envelope-from=dja@axtens.net; helo=mail-pg1-x52f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 24 Aug 2021 13:33:11 -0000

This is all required to get Rust working with powerpc.

Again based mostly on the rustc target.json emitter with a few tweaks
for grub.

To get the rust toolchain:

rustup target add powerpc-unknown-linux-gnu --toolchain nightly

Signed-off-by: Daniel Axtens <dja@axtens.net>
---
 .../lib/rust/targets/powerpc-ieee1275.json    | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 grub-core/lib/rust/targets/powerpc-ieee1275.json

diff --git a/grub-core/lib/rust/targets/powerpc-ieee1275.json b/grub-core/lib/rust/targets/powerpc-ieee1275.json
new file mode 100644
index 000000000000..9ed363373527
--- /dev/null
+++ b/grub-core/lib/rust/targets/powerpc-ieee1275.json
@@ -0,0 +1,28 @@
+{
+  "arch": "powerpc",
+  "data-layout": "E-m:e-p:32:32-i64:64-n32",
+  "dynamic-linking": true,
+  "env": "gnu",
+  "llvm-target": "powerpc-unknown-linux-gnu",
+  "max-atomic-width": 32,
+  "os": "none",
+  "position-independent-executables": true,
+  "pre-link-args": {
+    "gcc": [
+      "-m32"
+    ]
+  },
+  "target-endian": "big",
+  "target-family": [
+    "unix"
+  ],
+  "target-mcount": "_mcount",
+  "target-pointer-width": "32",
+  "features": "-altivec,-vsx,-hard-float",
+  "relocation-model": "static",
+  "code-model": "large",
+  "disable-redzone": true,
+  "panic-strategy": "abort",
+  "singlethread": true,
+  "no-builtins": true
+}
-- 
2.30.2


