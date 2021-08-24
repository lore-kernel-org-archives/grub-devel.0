Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mIWYI-00009R-Tn
	for mharc-grub-devel@gnu.org; Tue, 24 Aug 2021 09:33:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40836)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1mIWYH-0008WM-Mx
 for grub-devel@gnu.org; Tue, 24 Aug 2021 09:33:17 -0400
Received: from mail-pg1-x52c.google.com ([2607:f8b0:4864:20::52c]:35490)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1mIWYD-0003Kr-FQ
 for grub-devel@gnu.org; Tue, 24 Aug 2021 09:33:17 -0400
Received: by mail-pg1-x52c.google.com with SMTP id e7so19785291pgk.2
 for <grub-devel@gnu.org>; Tue, 24 Aug 2021 06:33:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axtens.net; s=google;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=178o0bfSzknpMH+s7XfRcTIE7sHfzNCeRawwixH/+wo=;
 b=BiEnKO07WDFgdYzD/3qTir6jgFlG+M6ALq0/22cDjjWTj02wZddYZcH0Kt+iIfZw+g
 S0UWl8DKu/l9llY3zyIfNOT2vEeUZxggiAFUt4s8OZzLEZoYBcXC/GPFp6rVBuN5y4VF
 Y3KsUZOtiWW4VPCwTcN50O9K8eqtYKqhiUNek=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=178o0bfSzknpMH+s7XfRcTIE7sHfzNCeRawwixH/+wo=;
 b=LWKioOwIcNCchWB/DlB8BPexDd/hV3ImjAtASFlJDl9iH+AR8UMck1Xhb58YwebGLi
 XGd+rYuGSqabLIX5ziaEwM6dTGfji79EcoesP41sGerMKlLTL9kLYFSSmexs9kgyl4Sj
 ArnmTDs9caC0FvVc68A7D7ABYHnIzC42f1kjxoP3PdJgSIyatCqKFgCoZKEnnl1uEBjn
 JumlhiYxIpYnbrENtAJWcFI0sbGOqas743NlFrmK61rxFboqG9AOowO3XqyWGi0nQs4o
 06UcaDfBuo0nkfJPOoZU0iP/BW6Z/eSPogQsPvJtSb62Db0r+iKJiSp0AwcnuWXIORHb
 Cv8A==
X-Gm-Message-State: AOAM533Uc6nYUyjUzNTkpEDQu0lqdjldDmcAy2tWAM1tHFUjHOY5BfbR
 ZlvddsRYlKQtVBcLRI9IobfCA/uVWszRbw==
X-Google-Smtp-Source: ABdhPJxgcKSrmCHZc5KVbSj7bGuoXsfr1tnEan0RtR3f/+IQ84DpnjxgZenU9erDO5XR2OvLk5sKJg==
X-Received: by 2002:a63:f050:: with SMTP id s16mr37362822pgj.258.1629811992045; 
 Tue, 24 Aug 2021 06:33:12 -0700 (PDT)
Received: from localhost ([2001:4479:e200:df00:90ee:2749:b9b1:fb92])
 by smtp.gmail.com with ESMTPSA id 23sm22059842pgk.89.2021.08.24.06.33.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 24 Aug 2021 06:33:11 -0700 (PDT)
From: Daniel Axtens <dja@axtens.net>
To: grub-devel@gnu.org
Cc: Daniel Axtens <dja@axtens.net>
Subject: [RFC PATCH 7/7] arm64-efi: Support Rust
Date: Tue, 24 Aug 2021 23:32:43 +1000
Message-Id: <20210824133243.3296813-8-dja@axtens.net>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <20210824133243.3296813-1-dja@axtens.net>
References: <20210824133243.3296813-1-dja@axtens.net>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52c;
 envelope-from=dja@axtens.net; helo=mail-pg1-x52c.google.com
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
X-List-Received-Date: Tue, 24 Aug 2021 13:33:18 -0000

Only tested on qemu, not real hardware.

To get the rust toolchain:

rustup target add aarch64-unknown-linux-gnu --toolchain nightly

Signed-off-by: Daniel Axtens <dja@axtens.net>
---
 grub-core/lib/rust/targets/arm64-efi.json | 27 +++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 grub-core/lib/rust/targets/arm64-efi.json

diff --git a/grub-core/lib/rust/targets/arm64-efi.json b/grub-core/lib/rust/targets/arm64-efi.json
new file mode 100644
index 000000000000..8508ae3e3a31
--- /dev/null
+++ b/grub-core/lib/rust/targets/arm64-efi.json
@@ -0,0 +1,27 @@
+{
+  "arch": "aarch64",
+  "data-layout": "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128",
+  "dynamic-linking": true,
+  "env": "gnu",
+  "llvm-target": "aarch64-unknown-linux-gnu",
+  "max-atomic-width": 128,
+  "os": "none",
+  "position-independent-executables": true,
+  "supported-sanitizers": [
+    "address",
+    "leak",
+    "memory",
+    "thread",
+    "hwaddress"
+  ],
+  "target-mcount": "\u0001_mcount",
+  "target-pointer-width": "64",
+  "features": "-fp,-neon",
+  "disable-redzone": true,
+  "panic-strategy": "abort",
+  "singlethread": true,
+  "no-builtins": true,
+  "stack-probes": {
+    "kind": "none"
+  }
+}
-- 
2.30.2


