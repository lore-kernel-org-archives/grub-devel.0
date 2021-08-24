Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mIWYF-0008OQ-MK
	for mharc-grub-devel@gnu.org; Tue, 24 Aug 2021 09:33:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40814)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1mIWYE-0008IY-Ba
 for grub-devel@gnu.org; Tue, 24 Aug 2021 09:33:14 -0400
Received: from mail-pg1-x535.google.com ([2607:f8b0:4864:20::535]:40728)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1mIWYA-0003IR-4a
 for grub-devel@gnu.org; Tue, 24 Aug 2021 09:33:14 -0400
Received: by mail-pg1-x535.google.com with SMTP id y23so19774241pgi.7
 for <grub-devel@gnu.org>; Tue, 24 Aug 2021 06:33:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axtens.net; s=google;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=Oq3G9UWtwl8Kv8XqPXNBIb1Iaf8+Lb86D6hF0DJFEaA=;
 b=kO1Pxjj7jPmJM7wjd4rHRD2GkFNJBxDOgB1mJucmEbXy0iFpRsAs7lVmAdkb4VQg2w
 biQkt5QoG1qkTfzKbLIa0dxoBx4lnhtLZ2gIqVDGjDhf+eaM8VEb640Xe7z33DnF9xp5
 rGZ/ae121vcN/6Xh9S/+MB35laVPS89g/uQDw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=Oq3G9UWtwl8Kv8XqPXNBIb1Iaf8+Lb86D6hF0DJFEaA=;
 b=dFIrWPZRaf+d1VOhp8BPQ9mzozjtZ3n6BlFRBbWSjqBuPv93dfF0U6KYNIAjq5gviN
 PIXoS4Lfs/1yEXP+H+4MdTvFOBowtYVgMlDaZl8cyBoXJKXRCEnG/78nSQOs7lYHVVmU
 PDibXWAZb7cyb+vIUNPjVyCWkKCG7pSRUEsybJj/qsBX05QW2h0DBssKbvVYkTcwiXaC
 uRSFr4zTkgnyWsQOkCLFlQGx6OVLTQSRv1X91nggmwFe6uyBLxZ/2CXoohP/klgxp9C9
 3VYoSa5pD6gYoriKJLwNkFrwK6DWn+Xy6y9s+sif8S4t3SPH4qxzsBDHkfbrqGgc7/nh
 0vCQ==
X-Gm-Message-State: AOAM531vzafB8x6pYNogKYXH5ZazsCDWmHx1xQgU1C1IjRkH/s1um/nH
 tYFgi6KZidpK9Rg9vE1Iuuv0+LIE7nKvWA==
X-Google-Smtp-Source: ABdhPJxqzyHU+6s5rL94GekvILKhox2Ru42HgkyyiDVlMST0WuFbtDS57DlrMXODyUHNrtTgRK12Dw==
X-Received: by 2002:a65:41c6:: with SMTP id b6mr37105608pgq.206.1629811988608; 
 Tue, 24 Aug 2021 06:33:08 -0700 (PDT)
Received: from localhost ([2001:4479:e200:df00:90ee:2749:b9b1:fb92])
 by smtp.gmail.com with ESMTPSA id w9sm2725616pjc.14.2021.08.24.06.33.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 24 Aug 2021 06:33:08 -0700 (PDT)
From: Daniel Axtens <dja@axtens.net>
To: grub-devel@gnu.org
Cc: Daniel Axtens <dja@axtens.net>
Subject: [RFC PATCH 6/7] x86_64-efi: Support Rust
Date: Tue, 24 Aug 2021 23:32:42 +1000
Message-Id: <20210824133243.3296813-7-dja@axtens.net>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <20210824133243.3296813-1-dja@axtens.net>
References: <20210824133243.3296813-1-dja@axtens.net>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::535;
 envelope-from=dja@axtens.net; helo=mail-pg1-x535.google.com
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
X-List-Received-Date: Tue, 24 Aug 2021 13:33:14 -0000

Only tested in qemu, not on real hardware.

Signed-off-by: Daniel Axtens <dja@axtens.net>
---
 grub-core/lib/rust/targets/x86_64-efi.json | 27 ++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 grub-core/lib/rust/targets/x86_64-efi.json

diff --git a/grub-core/lib/rust/targets/x86_64-efi.json b/grub-core/lib/rust/targets/x86_64-efi.json
new file mode 100644
index 000000000000..00f1a2b6badf
--- /dev/null
+++ b/grub-core/lib/rust/targets/x86_64-efi.json
@@ -0,0 +1,27 @@
+{
+  "arch": "x86_64",
+  "cpu": "x86-64",
+  "env": "gnu",
+  "data-layout": "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128",
+  "dynamic-linking": true,
+  "llvm-target": "x86_64-unknown-linux-gnu",
+  "max-atomic-width": 64,
+  "os": "none",
+  "position-independent-executables": true,
+  "pre-link-args": {
+    "gcc": [
+      "-m64"
+    ]
+  },
+  "target-pointer-width": "64",
+  "features": "-mmx,-sse,+soft-float",
+  "relocation-model": "static",
+  "code-model": "large",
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


