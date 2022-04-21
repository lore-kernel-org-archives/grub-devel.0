Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nhRYQ-00047o-6b
	for mharc-grub-devel@gnu.org; Thu, 21 Apr 2022 03:48:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36970)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1nhRYO-00046R-6V
 for grub-devel@gnu.org; Thu, 21 Apr 2022 03:48:40 -0400
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432]:43591)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1nhRYF-0001Iy-D7
 for grub-devel@gnu.org; Thu, 21 Apr 2022 03:48:36 -0400
Received: by mail-pf1-x432.google.com with SMTP id y14so3473202pfe.10
 for <grub-devel@gnu.org>; Thu, 21 Apr 2022 00:48:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axtens.net; s=google;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=vcZCETR9+0hcBEb3o37kwZFtyPkDooaeDktMYVf6FKA=;
 b=EkKN7IJ6SsX1hBD4TRWEpIxapqDjB3h/KVDLRz5at0mn6xv9GNYOeI7sj9ze8bhY7B
 kZSiemYQYLzEuIquyUEbUxq0sJO3rZsJ+DqmwKrL36YlrAxl+g7xnvufSH/VnI7obfAL
 iShhtNzXS0ntSzNA4zmlkHvtvIb+8jkDHqbag=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=vcZCETR9+0hcBEb3o37kwZFtyPkDooaeDktMYVf6FKA=;
 b=UQzgKz+w80gnKAUnHu7DYj3ic7/8RPegYkAZ3nWPWyHe2XtONPiqlfCgK9NLrdPpKn
 7TiNzB6mNasMsLOy+8G4cQtnzubrIABgI5Xiv8SnRK58KL2cDExMeLFo2WU9tbRsRBm5
 UbZPVfyOLWyLiSl+VtxKj0O7zJLCPe2xArF2dRjUSR1EEtDZ8W+AlipgtdNzWIqKXxMy
 VjvqdDpY6TKIFUr+yITYsbi5u9PEsT7FntbtA4v5hlBusM2PdehKaSIPf+fOP4SZrbuL
 Qj8d5gh1PDvQEVJMWdFtG5W7s+g5APU/cQP4sCbVhl6Mj4xuChFAPiiMZkOjA6lCZgSW
 R08w==
X-Gm-Message-State: AOAM53297txC90cKAGTIwF770+SPwlp3VmwgL8pACvdTk8S2ScV8bFgm
 dUvj6IeoBn5Lgi9CzhB7MBq++3rSo6qa6g==
X-Google-Smtp-Source: ABdhPJyLZw9bF6owfxHrcNff+M/sRo/oTPIIE+1eeOvjQGqKOENx0+yd0P4RX3xP9+tnpkwAw9lemQ==
X-Received: by 2002:a05:6a00:1506:b0:50a:754e:5d4c with SMTP id
 q6-20020a056a00150600b0050a754e5d4cmr20325831pfu.37.1650527308781; 
 Thu, 21 Apr 2022 00:48:28 -0700 (PDT)
Received: from localhost ([2001:4479:e000:e400:4260:be14:52a8:8c94])
 by smtp.gmail.com with ESMTPSA id
 1-20020a17090a0d4100b001cd4989fedasm1686533pju.38.2022.04.21.00.48.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 21 Apr 2022 00:48:28 -0700 (PDT)
From: Daniel Axtens <dja@axtens.net>
To: grub-devel@gnu.org
Cc: rashmica.g@gmail.com, alastair@d-silva.org, nayna@linux.ibm.com,
 sudhakar@linux.ibm.com, Daniel Axtens <dja@axtens.net>,
 Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH v3 19/19] ieee1275: enter lockdown based on /ibm,secure-boot
Date: Thu, 21 Apr 2022 17:47:14 +1000
Message-Id: <20220421074714.1561049-20-dja@axtens.net>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20220421074714.1561049-1-dja@axtens.net>
References: <20220421074714.1561049-1-dja@axtens.net>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::432;
 envelope-from=dja@axtens.net; helo=mail-pf1-x432.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, T_SCC_BODY_TEXT_LINE=-0.01,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 21 Apr 2022 07:48:40 -0000

If the 'ibm,secure-boot' property of the root node is 2 or greater,
enter lockdown.

Signed-off-by: Daniel Axtens <dja@axtens.net>
Reviewed-by: Stefan Berger <stefanb@linux.ibm.com>
---
 docs/grub.texi                 |  4 ++--
 grub-core/Makefile.core.def    |  1 +
 grub-core/kern/ieee1275/init.c | 27 +++++++++++++++++++++++++++
 include/grub/lockdown.h        |  3 ++-
 4 files changed, 32 insertions(+), 3 deletions(-)

diff --git a/docs/grub.texi b/docs/grub.texi
index 605cac768e28..f89c1e86214a 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -6253,8 +6253,8 @@ Measured boot is currently only supported on EFI platforms.
 @section Lockdown when booting on a secure setup
 
 The GRUB can be locked down when booted on a secure boot environment, for example
-if the UEFI secure boot is enabled. On a locked down configuration, the GRUB will
-be restricted and some operations/commands cannot be executed.
+if UEFI or Power secure boot is enabled. On a locked down configuration, the
+GRUB will be restricted and some operations/commands cannot be executed.
 
 The @samp{lockdown} variable is set to @samp{y} when the GRUB is locked down.
 Otherwise it does not exit.
diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index 3bc10095d0fa..67940de38943 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -319,6 +319,7 @@ kernel = {
   powerpc_ieee1275 = kern/powerpc/cache.S;
   powerpc_ieee1275 = kern/powerpc/dl.c;
   powerpc_ieee1275 = kern/powerpc/compiler-rt.S;
+  powerpc_ieee1275 = kern/lockdown.c;
 
   sparc64_ieee1275 = kern/sparc64/cache.S;
   sparc64_ieee1275 = kern/sparc64/dl.c;
diff --git a/grub-core/kern/ieee1275/init.c b/grub-core/kern/ieee1275/init.c
index ec591e6e13ec..f59f08d980a1 100644
--- a/grub-core/kern/ieee1275/init.c
+++ b/grub-core/kern/ieee1275/init.c
@@ -44,6 +44,7 @@
 #ifdef __sparc__
 #include <grub/machine/kernel.h>
 #endif
+#include <grub/lockdown.h>
 
 /* The maximum heap size we're going to claim at boot. Not used by sparc. */
 #ifdef __i386__
@@ -631,6 +632,30 @@ grub_parse_cmdline (void)
     }
 }
 
+static void
+grub_get_ieee1275_secure_boot (void)
+{
+  grub_ieee1275_phandle_t root;
+  int rc;
+  grub_uint32_t is_sb;
+
+  grub_ieee1275_finddevice ("/", &root);
+
+  rc = grub_ieee1275_get_integer_property (root, "ibm,secure-boot", &is_sb,
+                                           sizeof (is_sb), 0);
+
+  /* ibm,secure-boot:
+   * 0 - disabled
+   * 1 - audit
+   * 2 - enforce
+   * 3 - enforce + OS-specific behaviour
+   *
+   * We only support enforce.
+   */
+  if (rc >= 0 && is_sb >= 2)
+    grub_lockdown ();
+}
+
 grub_addr_t grub_modbase;
 
 void
@@ -656,6 +681,8 @@ grub_machine_init (void)
 #else
   grub_install_get_time_ms (grub_rtc_get_time_ms);
 #endif
+
+  grub_get_ieee1275_secure_boot ();
 }
 
 void
diff --git a/include/grub/lockdown.h b/include/grub/lockdown.h
index 40531fa823bf..ebfee4bf06e7 100644
--- a/include/grub/lockdown.h
+++ b/include/grub/lockdown.h
@@ -24,7 +24,8 @@
 #define GRUB_LOCKDOWN_DISABLED       0
 #define GRUB_LOCKDOWN_ENABLED        1
 
-#ifdef GRUB_MACHINE_EFI
+#if defined(GRUB_MACHINE_EFI) || \
+    (defined(__powerpc__) && defined(GRUB_MACHINE_IEEE1275))
 extern void
 EXPORT_FUNC (grub_lockdown) (void);
 extern int
-- 
2.32.0


