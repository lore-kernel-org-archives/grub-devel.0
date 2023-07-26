Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qOlcJ-0000Za-GZ
	for mharc-grub-devel@gnu.org; Wed, 26 Jul 2023 17:00:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qOlcH-0000Xb-Ac
 for grub-devel@gnu.org; Wed, 26 Jul 2023 17:00:17 -0400
Received: from mail-vs1-xe31.google.com ([2607:f8b0:4864:20::e31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qOlcD-0003yV-Fs
 for grub-devel@gnu.org; Wed, 26 Jul 2023 17:00:16 -0400
Received: by mail-vs1-xe31.google.com with SMTP id
 ada2fe7eead31-44360717659so956501137.0
 for <grub-devel@gnu.org>; Wed, 26 Jul 2023 14:00:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1690405212;
 x=1691010012; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=mkwkRQycIZJkPzNw2Ag49b12w8zLjq34dqJsGhrIY+I=;
 b=iv9noJq8hV0bL7rJ925hpN91IiSjBimwB6F2+/bHF2yf1Xg6k5YTqWC/ZPFfBd8wOW
 d8klPF9dAXjIjy44xnR5WraMvmkjfgPHEP1W1B0Tb+TWqScUK8ZpwHe4BlbDd083tjgd
 Re8aEN32zF8DygOJX3ZwZiFXIREn4S0JLgGAiJTjgCzfcfesobTji2NAUa/a7nURXtNj
 DLY961k9DnUQsDpYixda2fsOuJU1Q7kL4L6lVxw4YwPQ7rfpyatgr/kw0xJ7ya4QUAdK
 mhjA1FxJtT/6YtXL4WgLNfDnJX3Bq2+78CeRGZfF6EDoQBoJpI7HXQDa2jc5y0KW6z+s
 V5Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1690405212; x=1691010012;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=mkwkRQycIZJkPzNw2Ag49b12w8zLjq34dqJsGhrIY+I=;
 b=axh18ZuqTWYfUzHQJl33HLPSDI13TtkbvheeyQ2/IrQzxoTIjo/n5aHHkIWrpVN4SW
 d/AKBcVMYpbtWf+9Yq/ZaAj0/Nrkq+VMLrLCjUxzaRp4TL3EBr8nskltR8EBBV9N6JtC
 LKfM93R3e4nRnj/i8qYSfdNENKJJQB91uU1DK8OCjuXfBRD+8B6Htav3NVm8iTQG9B8y
 dmY2t1wEnyB45Rhx8LzzIHVup739Ow2QU9Tm5LJ+ANWzhlgREVlZPUF129zPQcrnHGn4
 EOwEFkzvAfHqZOGWy0rFSj1ygY953dccFllT/YOKpgcMDdj+7sz5V7a5pLYmKr+WoQOr
 E7iQ==
X-Gm-Message-State: ABy/qLajH0WHT/aVCch2ObdhOMQk77egakq+ujvnRZpABHUq/SJYlsh+
 Raw8mUvqC9orYly40mpazhzF3377yK7TWg2+YcY=
X-Google-Smtp-Source: APBJJlGRAMqCllHJDHWr929tueRkv8KR+DqhbuKhrpwDfpxgNrH/0+PEy6PWpZkzsTkf2N4QdbcvEg==
X-Received: by 2002:a05:6102:38c8:b0:443:889c:3599 with SMTP id
 k8-20020a05610238c800b00443889c3599mr96684vst.5.1690405212110; 
 Wed, 26 Jul 2023 14:00:12 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 k16-20020a9f30d0000000b00786e3afb765sm14506uab.0.2023.07.26.14.00.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 26 Jul 2023 14:00:11 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Peter Jones <pjones@redhat.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH 1/4] efi: Load env block from GRUB_ENV EFI variable in early
 init
Date: Wed, 26 Jul 2023 15:59:59 -0500
Message-Id: <15a9c7112eae42d961302427a3dcc62a6475f4f7.1690405064.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1690405064.git.development@efficientek.com>
References: <cover.1690405064.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::e31;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe31.google.com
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
X-List-Received-Date: Wed, 26 Jul 2023 21:00:17 -0000

From: Peter Jones <pjones@redhat.com>

This allows setting GRUB variables before any user interaction or GRUB
script can run. It is primarily intended to be used to turn on early
debugging.

Signed-off-by: Peter Jones <pjones@redhat.com>
Replace grub_efi_guid_t -> grub_guid_t
Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/Makefile.core.def |  1 +
 grub-core/kern/efi/init.c   | 31 +++++++++++++++++++++++++++++++
 include/grub/efi/efi.h      |  5 +++++
 3 files changed, 37 insertions(+)

diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index d2cf29584a1a..0b447dd6dc67 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -219,6 +219,7 @@ kernel = {
   efi = kern/efi/acpi.c;
   efi = kern/efi/sb.c;
   efi = kern/lockdown.c;
+  efi = lib/envblk.c;
   i386_coreboot = kern/i386/pc/acpi.c;
   i386_multiboot = kern/i386/pc/acpi.c;
   i386_coreboot = kern/acpi.c;
diff --git a/grub-core/kern/efi/init.c b/grub-core/kern/efi/init.c
index 9cdda3f5ca05..18329b1eacd7 100644
--- a/grub-core/kern/efi/init.c
+++ b/grub-core/kern/efi/init.c
@@ -28,8 +28,11 @@
 #include <grub/env.h>
 #include <grub/mm.h>
 #include <grub/kernel.h>
+
 #include <grub/stack_protector.h>
 
+#include <grub/lib/envblk.h>
+
 #ifdef GRUB_STACK_PROTECTOR
 
 static grub_efi_char16_t stack_chk_fail_msg[] =
@@ -111,6 +114,31 @@ stack_protector_init (void)
 
 grub_addr_t grub_modbase;
 
+/* Helper for grub_efi_env_init */
+static int
+set_var (const char *name, const char *value,
+	 void *whitelist __attribute__((__unused__)))
+{
+  grub_env_set (name, value);
+  return 0;
+}
+
+static void
+grub_efi_env_init (void)
+{
+  grub_guid_t efi_grub_guid = GRUB_EFI_GRUB_VARIABLE_GUID;
+  struct grub_envblk envblk_s = { NULL, 0 };
+  grub_envblk_t envblk = &envblk_s;
+
+  grub_efi_get_variable ("GRUB_ENV", &efi_grub_guid, &envblk_s.size,
+                         (void **) &envblk_s.buf);
+  if (envblk_s.buf == NULL || envblk_s.size < 1)
+    return;
+
+  grub_envblk_iterate (envblk, NULL, set_var);
+  grub_free (envblk_s.buf);
+}
+
 void
 grub_efi_init (void)
 {
@@ -124,6 +152,9 @@ grub_efi_init (void)
   /* Initialize the memory management system.  */
   grub_efi_mm_init ();
 
+  /* Populate environment with variables from EFI envblk, if it exists.  */
+  grub_efi_env_init ();
+
   /*
    * Lockdown the GRUB and register the shim_lock verifier
    * if the UEFI Secure Boot is enabled.
diff --git a/include/grub/efi/efi.h b/include/grub/efi/efi.h
index 564c2f62045b..aa6a360a4999 100644
--- a/include/grub/efi/efi.h
+++ b/include/grub/efi/efi.h
@@ -25,6 +25,11 @@
 #include <grub/efi/api.h>
 #include <grub/efi/pe32.h>
 
+#define GRUB_EFI_GRUB_VARIABLE_GUID \
+  { 0x91376aff, 0xcba6, 0x42be, \
+    { 0x94, 0x9d, 0x06, 0xfd, 0xe8, 0x11, 0x28, 0xe8 } \
+  }
+
 #define GRUB_LINUX_ARM_MAGIC_SIGNATURE 0x016f2818
 
 struct linux_arch_kernel_header {
-- 
2.34.1


