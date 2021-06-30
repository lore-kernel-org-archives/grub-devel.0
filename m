Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lyVni-0004SZ-Va
	for mharc-grub-devel@gnu.org; Wed, 30 Jun 2021 04:42:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54250)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1lyVng-0004Qx-5x
 for grub-devel@gnu.org; Wed, 30 Jun 2021 04:42:28 -0400
Received: from mail-pg1-x52a.google.com ([2607:f8b0:4864:20::52a]:42684)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1lyVnd-0004mz-B4
 for grub-devel@gnu.org; Wed, 30 Jun 2021 04:42:27 -0400
Received: by mail-pg1-x52a.google.com with SMTP id d12so1545922pgd.9
 for <grub-devel@gnu.org>; Wed, 30 Jun 2021 01:42:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axtens.net; s=google;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=4Zlh2+kSDbqiXnM+Y5UxkyT0uRqLgrHOAJ0e5y7ufSQ=;
 b=YubQ/Zccx5RDIUCvumtjdSSsY+fohYlWT+C7AYOsOutRfa9NsOs5J7S3C6V+u9RpQf
 Y1oCln4LO6Zf4wZpa0VfWd8PsxxQujsWRk9B2XLMQlxus0aOWZidm7DX85rMXsAG6kTF
 a4VIXRx/NOoeMBadtaVBv2DVr+dNX7kwwFDaw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=4Zlh2+kSDbqiXnM+Y5UxkyT0uRqLgrHOAJ0e5y7ufSQ=;
 b=oiOLDB92YnagxvIoTrROlyUqYUtdfX3jBTBHxWgouCcypKKYJAehzlzNFvrG7IH7sq
 2nfj76ZV0OP9H750BR27ljLqwh9t5knQMkk+ajPRFMWfDAWsXvBOszZgu4M77vGr3VGC
 tnBittKI32Cskrkcd9ESU3J1kycjEHidr3WK318/pFeQQ/NZ+PSOqbxnI+yXGjBHQy4+
 nWWGeJiT5YrwWpAqGPv2E5ETRsUuWZz4zEerNKOd/HyuBhZ1MsRwdsNDuECi9t5NFgKZ
 4UQljc4cRWBXkCKONDVgKDLs9BGAXO4wI38ySHozaYSTbavzUHLRtFzKDFpHWQ4TG/JB
 YqfQ==
X-Gm-Message-State: AOAM531d4602MYrma1OQpiWblhn0OFKBwShf40tFkBQMMdo0A/FJ+7Lm
 0IVxq+xw5v4P7ojer8CwW+tB79J6CmqPSg==
X-Google-Smtp-Source: ABdhPJwnyD8KUaVrBcQmcWwOSedRIdCFAVcoDFz6vzm5S0sl5JAdJF7PlDlHmvL6hkbHkzOdp75TDA==
X-Received: by 2002:a63:4719:: with SMTP id u25mr33408566pga.193.1625042543975; 
 Wed, 30 Jun 2021 01:42:23 -0700 (PDT)
Received: from localhost ([203.206.29.204])
 by smtp.gmail.com with ESMTPSA id t1sm20436095pjo.33.2021.06.30.01.42.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Jun 2021 01:42:23 -0700 (PDT)
From: Daniel Axtens <dja@axtens.net>
To: grub-devel@gnu.org
Cc: rashmica.g@gmail.com, alastair@d-silva.org, nayna@linux.ibm.com,
 Daniel Axtens <dja@axtens.net>
Subject: [PATCH v2 22/22] ieee1275: enter lockdown based on /ibm,secure-boot
Date: Wed, 30 Jun 2021 18:40:31 +1000
Message-Id: <20210630084031.2663622-23-dja@axtens.net>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <20210630084031.2663622-1-dja@axtens.net>
References: <20210630084031.2663622-1-dja@axtens.net>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52a;
 envelope-from=dja@axtens.net; helo=mail-pg1-x52a.google.com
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
X-List-Received-Date: Wed, 30 Jun 2021 08:42:29 -0000

If the 'ibm,secure-boot' property of the root node is 2 or greater,
enter lockdown.

Signed-off-by: Daniel Axtens <dja@axtens.net>
---
 docs/grub.texi                 |  4 ++--
 grub-core/Makefile.core.def    |  1 +
 grub-core/kern/ieee1275/init.c | 27 +++++++++++++++++++++++++++
 include/grub/lockdown.h        |  3 ++-
 4 files changed, 32 insertions(+), 3 deletions(-)

diff --git a/docs/grub.texi b/docs/grub.texi
index 02fcda11e3bd..b13316cdb491 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -6189,8 +6189,8 @@ Measured boot is currently only supported on EFI platforms.
 @section Lockdown when booting on a secure setup
 
 The GRUB can be locked down when booted on a secure boot environment, for example
-if the UEFI secure boot is enabled. On a locked down configuration, the GRUB will
-be restricted and some operations/commands cannot be executed.
+if UEFI or Power secure boot is enabled. On a locked down configuration, the
+GRUB will be restricted and some operations/commands cannot be executed.
 
 The @samp{lockdown} variable is set to @samp{y} when the GRUB is locked down.
 Otherwise it does not exit.
diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index 4aa4cf263d94..775a031f1843 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -317,6 +317,7 @@ kernel = {
   powerpc_ieee1275 = kern/powerpc/cache.S;
   powerpc_ieee1275 = kern/powerpc/dl.c;
   powerpc_ieee1275 = kern/powerpc/compiler-rt.S;
+  powerpc_ieee1275 = kern/lockdown.c;
 
   sparc64_ieee1275 = kern/sparc64/cache.S;
   sparc64_ieee1275 = kern/sparc64/dl.c;
diff --git a/grub-core/kern/ieee1275/init.c b/grub-core/kern/ieee1275/init.c
index 4586bec939b2..5faf4e736074 100644
--- a/grub-core/kern/ieee1275/init.c
+++ b/grub-core/kern/ieee1275/init.c
@@ -44,6 +44,7 @@
 #ifdef __sparc__
 #include <grub/machine/kernel.h>
 #endif
+#include <grub/lockdown.h>
 
 /* The maximum heap size we're going to claim. Not used by sparc.
    We allocate 1/4 of the available memory under 4G, up to this limit. */
@@ -442,6 +443,30 @@ grub_parse_cmdline (void)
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
@@ -467,6 +492,8 @@ grub_machine_init (void)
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
2.30.2


