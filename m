Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nhRXz-0003Yu-Rp
	for mharc-grub-devel@gnu.org; Thu, 21 Apr 2022 03:48:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36700)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1nhRXr-0003HH-VJ
 for grub-devel@gnu.org; Thu, 21 Apr 2022 03:48:07 -0400
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635]:39534)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1nhRXj-0001Eo-QB
 for grub-devel@gnu.org; Thu, 21 Apr 2022 03:48:04 -0400
Received: by mail-pl1-x635.google.com with SMTP id c12so4086114plr.6
 for <grub-devel@gnu.org>; Thu, 21 Apr 2022 00:47:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axtens.net; s=google;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=IHCRptoOLKXBbwmqAeMJ3GBKCSv4K9IZkHs0jWTx9fY=;
 b=MT0islKCzJPMtBdr6qEJJTsV/IcQL3tV06Kr6S/VmxDq7l6I8Bb5Yk1nalKJ54Odtb
 EgovSxdu317uAR43MSQ1u0UCZMF5m4X2i54KIshmnMCg0NReWbDUO1P0WQdOljJEvtyx
 /i7zU/T/wc+udtz9UkwJ3VESvyk9E28hT1B7E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=IHCRptoOLKXBbwmqAeMJ3GBKCSv4K9IZkHs0jWTx9fY=;
 b=SkBpQuSkWhasmr8Iy7xrSagUPd8A1Xn6rLCdkmtRj7DpzLxHbV4k5umk5D5awJhXC9
 eSoHLP9RPOFltaP2wuIz/4DH9vocZIfiXXSDZmywpbuJYBDnd97VJA/rUJ8JakEgn6mC
 f1u6IhlglombV3xo+iR7zrL075jDJZoLuwZyuVEQ5OG6iXKf5Xc8kM7EofgkGkbUnPsQ
 kzIvmlMofp4wcrIZbMOR6wX2kXCgo3UdS6Fyn8KPcEVfn6aQoI7a119N3fsfd5VMrely
 BMaMiG56Fs4LPI43YBn4vwBfqJeko27/wUdiQRVvTGKF5wB+LUjBBFWMqft219NMrn+3
 nThw==
X-Gm-Message-State: AOAM533yGwHOXjREuoanPLHOhk27zNfG0x1SQ+AckBwKkhM8QJ75Vfrt
 lIG2t+JtpYjnprqeU57uoxoBz80gvq+Ofg==
X-Google-Smtp-Source: ABdhPJw+cdcIIrfYDAho0WbbBMXq/ji7KVHVUUxc0dn0hrXtp0hq3UavDYpZ1pdV01HMlyDI/EoQeA==
X-Received: by 2002:a17:90a:d081:b0:1d2:89b0:83a8 with SMTP id
 k1-20020a17090ad08100b001d289b083a8mr8969191pju.143.1650527278406; 
 Thu, 21 Apr 2022 00:47:58 -0700 (PDT)
Received: from localhost ([2001:4479:e000:e400:4260:be14:52a8:8c94])
 by smtp.gmail.com with ESMTPSA id
 m13-20020a62a20d000000b004fe0ce6d7a1sm22763104pff.193.2022.04.21.00.47.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 21 Apr 2022 00:47:58 -0700 (PDT)
From: Daniel Axtens <dja@axtens.net>
To: grub-devel@gnu.org
Cc: rashmica.g@gmail.com, alastair@d-silva.org, nayna@linux.ibm.com,
 sudhakar@linux.ibm.com, Daniel Axtens <dja@axtens.net>,
 Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH v3 11/19] libtasn1: compile into asn1 module
Date: Thu, 21 Apr 2022 17:47:06 +1000
Message-Id: <20220421074714.1561049-12-dja@axtens.net>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20220421074714.1561049-1-dja@axtens.net>
References: <20220421074714.1561049-1-dja@axtens.net>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::635;
 envelope-from=dja@axtens.net; helo=mail-pl1-x635.google.com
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
X-List-Received-Date: Thu, 21 Apr 2022 07:48:08 -0000

Create a wrapper file that specifies the module license.
Set up the makefile so it is built.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Stefan Berger <stefanb@linux.ibm.com>

---

v3: Proper copyright headers.
---
 grub-core/Makefile.core.def        | 15 +++++++++++++++
 grub-core/lib/libtasn1_wrap/wrap.c | 27 +++++++++++++++++++++++++++
 2 files changed, 42 insertions(+)
 create mode 100644 grub-core/lib/libtasn1_wrap/wrap.c

diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index 5af8b780c2a1..2d73bb41bf42 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -2540,3 +2540,18 @@ module = {
   common = commands/i386/wrmsr.c;
   enable = x86;
 };
+
+module = {
+  name = asn1;
+  common = lib/libtasn1/lib/decoding.c;
+  common = lib/libtasn1/lib/coding.c;
+  common = lib/libtasn1/lib/element.c;
+  common = lib/libtasn1/lib/structure.c;
+  common = lib/libtasn1/lib/parser_aux.c;
+  common = lib/libtasn1/lib/gstr.c;
+  common = lib/libtasn1/lib/errors.c;
+  common = lib/libtasn1_wrap/wrap.c;
+  cflags = '$(CFLAGS_POSIX) $(CFLAGS_GNULIB)';
+  // -Wno-type-limits comes from libtasn1's configure.ac
+  cppflags = '$(CPPFLAGS_POSIX) $(CPPFLAGS_GNULIB) -I$(srcdir)/lib/libtasn1/lib -Wno-type-limits';
+};
diff --git a/grub-core/lib/libtasn1_wrap/wrap.c b/grub-core/lib/libtasn1_wrap/wrap.c
new file mode 100644
index 000000000000..8f6bc5c12dff
--- /dev/null
+++ b/grub-core/lib/libtasn1_wrap/wrap.c
@@ -0,0 +1,27 @@
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2020, 2022 Free Software Foundation, Inc.
+ *  Copyright (C) 2020, 2022 IBM Corporation
+ *
+ *  GRUB is free software: you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation, either version 3 of the License, or
+ *  (at your option) any later version.
+ *
+ *  GRUB is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
+ */
+
+#include <grub/dl.h>
+
+/*
+ * libtasn1 is provided under LGPL2.1+, which is compatible
+ * with GPL3+. As Grub as a whole is under GPL3+, this module
+ * is therefore under GPL3+ also.
+ */
+GRUB_MOD_LICENSE ("GPLv3+");
-- 
2.32.0


