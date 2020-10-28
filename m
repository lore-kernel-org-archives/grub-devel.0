Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kXaix-0000Zy-Kc
	for mharc-grub-devel@gnu.org; Tue, 27 Oct 2020 21:58:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46430)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1kXaiv-0000Xx-BU
 for grub-devel@gnu.org; Tue, 27 Oct 2020 21:58:01 -0400
Received: from mail-pg1-x544.google.com ([2607:f8b0:4864:20::544]:44998)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1kXair-0007nN-B9
 for grub-devel@gnu.org; Tue, 27 Oct 2020 21:57:59 -0400
Received: by mail-pg1-x544.google.com with SMTP id o3so1839378pgr.11
 for <grub-devel@gnu.org>; Tue, 27 Oct 2020 18:57:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axtens.net; s=google;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=gqH1vM0Vt4hFwf7qDyOIcfcTnMJT+A0t+EtU+YuLlDI=;
 b=Pwu5F6hQIvKSYWE/ylXJ2xfS+qMjOt0Xex3KGqp9AJXMXVmhbU4UAIwz38g0aLap15
 HI9sFNWQ7BlQwky/j8C4ZZNh9VbEFaIX8oBEBaSj7idSNML2fKr3Ei9+e8QYSNCoUiW2
 6QW2RZmk6cRsk9ywBAvjz/ec39tekYosgWte4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=gqH1vM0Vt4hFwf7qDyOIcfcTnMJT+A0t+EtU+YuLlDI=;
 b=NhvOLJIPYuCXCNZ+ZecGybJUg9dE4dNcZFFtjGcDakybpTQ1CjQbfriXe/gr1KxqPc
 sayA1nCYdfbkFSW1pZ+ovzoaySDeanqS3LtGeK4ZsjpkcDdnMdacRZXwxKfVDnVAAYfE
 JlYOJk/V7nt8vwPH08+WifdPmX0+/98P7YaxknnriVR/SNSKE5/eVcRBdAd7uorNQXfZ
 5MzyoiMcj8BycpXOHBexvQJKd2Gyf1OZ7hwU81lWdmB6Tu41L60ld/W7UKqyFDmUD5H/
 h0soy9w6Cq7HuR0ccTXC/7wQAmEYMHXWCVS78F2oAAki/SqjItDN8IdYWy5zEI9uGU6j
 Q0Ww==
X-Gm-Message-State: AOAM530/6XTepv3tApVHMi/twVoonFtfXyZ2Q64Ow59b8430XrvT3MUc
 9qNcJXGTKMM2BrwgxQIjTVcz1ygMHfwWKg==
X-Google-Smtp-Source: ABdhPJymbh/RtZs23CTHlVVLeMuOOl32THHBoWnAeVCKd0QZ6yg/ma5hJKKptKIcXIUM0IOkhkzYQw==
X-Received: by 2002:a63:530c:: with SMTP id h12mr4401597pgb.424.1603850275217; 
 Tue, 27 Oct 2020 18:57:55 -0700 (PDT)
Received: from localhost
 (2001-44b8-1113-6700-b4f7-e8d4-abaa-2197.static.ipv6.internode.on.net.
 [2001:44b8:1113:6700:b4f7:e8d4:abaa:2197])
 by smtp.gmail.com with ESMTPSA id q23sm3666273pfg.192.2020.10.27.18.57.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 27 Oct 2020 18:57:54 -0700 (PDT)
From: Daniel Axtens <dja@axtens.net>
To: grub-devel@gnu.org
Cc: rashmica.g@gmail.com, alastair@d-silva.org, Daniel Axtens <dja@axtens.net>
Subject: [PATCH v2 04/18] verifiers: factor unsafe module handling out of
 shim_lock
Date: Wed, 28 Oct 2020 12:57:21 +1100
Message-Id: <20201028015735.1131291-5-dja@axtens.net>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20201028015735.1131291-1-dja@axtens.net>
References: <20201028015735.1131291-1-dja@axtens.net>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::544;
 envelope-from=dja@axtens.net; helo=mail-pg1-x544.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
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
X-List-Received-Date: Wed, 28 Oct 2020 01:58:01 -0000

Other verifiers that implement secure boot may want to be able to
reuse the same list and behaviour.

Signed-off-by: Daniel Axtens <dja@axtens.net>
---
 grub-core/commands/efi/shim_lock.c | 45 +++++++++++------------------
 grub-core/commands/verifiers.c     | 46 ++++++++++++++++++++++++++++++
 include/grub/verify.h              | 13 +++++++++
 3 files changed, 75 insertions(+), 29 deletions(-)

diff --git a/grub-core/commands/efi/shim_lock.c b/grub-core/commands/efi/shim_lock.c
index 764098cfc83e..bad594b4620d 100644
--- a/grub-core/commands/efi/shim_lock.c
+++ b/grub-core/commands/efi/shim_lock.c
@@ -42,16 +42,12 @@ typedef struct grub_efi_shim_lock_protocol grub_efi_shim_lock_protocol_t;
 static grub_efi_guid_t shim_lock_guid = GRUB_EFI_SHIM_LOCK_GUID;
 static grub_efi_shim_lock_protocol_t *sl;
 
-/* List of modules which cannot be loaded if UEFI secure boot mode is enabled. */
-static const char * const disabled_mods[] = {"iorw", "memrw", "wrmsr", NULL};
-
 static grub_err_t
 shim_lock_init (grub_file_t io, enum grub_file_type type,
 		void **context __attribute__ ((unused)),
 		enum grub_verify_flags *flags)
 {
-  const char *b, *e;
-  int i;
+  const char *dangerous_mod;
 
   *flags = GRUB_VERIFY_FLAGS_SKIP_VERIFICATION;
 
@@ -61,22 +57,13 @@ shim_lock_init (grub_file_t io, enum grub_file_type type,
   switch (type & GRUB_FILE_TYPE_MASK)
     {
     case GRUB_FILE_TYPE_GRUB_MODULE:
-      /* Establish GRUB module name. */
-      b = grub_strrchr (io->name, '/');
-      e = grub_strrchr (io->name, '.');
-
-      b = b ? (b + 1) : io->name;
-      e = e ? e : io->name + grub_strlen (io->name);
-      e = (e > b) ? e : io->name + grub_strlen (io->name);
-
-      for (i = 0; disabled_mods[i]; i++)
-	if (!grub_strncmp (b, disabled_mods[i], grub_strlen (b) - grub_strlen (e)))
-	  {
-	    grub_error (GRUB_ERR_ACCESS_DENIED,
-			N_("module cannot be loaded in UEFI secure boot mode: %s"),
-			io->name);
-	    return GRUB_ERR_ACCESS_DENIED;
-	  }
+      if (grub_is_dangerous_module (io))
+	{
+	  grub_error (GRUB_ERR_ACCESS_DENIED,
+		      N_("module cannot be loaded in UEFI secure boot mode: %s"),
+		      io->name);
+	  return GRUB_ERR_ACCESS_DENIED;
+	}
 
       /* Fall through. */
 
@@ -91,14 +78,14 @@ shim_lock_init (grub_file_t io, enum grub_file_type type,
     case GRUB_FILE_TYPE_BSD_KERNEL:
     case GRUB_FILE_TYPE_XNU_KERNEL:
     case GRUB_FILE_TYPE_PLAN9_KERNEL:
-      for (i = 0; disabled_mods[i]; i++)
-	if (grub_dl_get (disabled_mods[i]))
-	  {
-	    grub_error (GRUB_ERR_ACCESS_DENIED,
-			N_("cannot boot due to dangerous module in memory: %s"),
-			disabled_mods[i]);
-	    return GRUB_ERR_ACCESS_DENIED;
-	  }
+      dangerous_mod = grub_dangerous_module_loaded ();
+      if (dangerous_mod)
+	{
+	  grub_error (GRUB_ERR_ACCESS_DENIED,
+		      N_("cannot boot due to dangerous module in memory: %s"),
+		      dangerous_mod);
+	  return GRUB_ERR_ACCESS_DENIED;
+	}
 
       *flags = GRUB_VERIFY_FLAGS_SINGLE_CHUNK;
 
diff --git a/grub-core/commands/verifiers.c b/grub-core/commands/verifiers.c
index aae4d84bb118..1d67a2541dae 100644
--- a/grub-core/commands/verifiers.c
+++ b/grub-core/commands/verifiers.c
@@ -221,6 +221,52 @@ grub_verify_string (char *str, enum grub_verify_string_type type)
   return GRUB_ERR_NONE;
 }
 
+/* List of modules which may allow for verifcation to be bypassed. */
+static const char *const disabled_mods[] = { "iorw", "memrw", "wrmsr", NULL };
+
+/*
+ * Does the module in file `io' allow for the a verifier to be bypassed?
+ *
+ * Returns 1 if so, otherwise 0.
+ */
+char
+grub_is_dangerous_module (grub_file_t io)
+{
+  char *b, *e;
+  int i;
+
+  /* Establish GRUB module name. */
+  b = grub_strrchr (io->name, '/');
+  e = grub_strrchr (io->name, '.');
+
+  b = b ? (b + 1) : io->name;
+  e = e ? e : io->name + grub_strlen (io->name);
+  e = (e > b) ? e : io->name + grub_strlen (io->name);
+
+  for (i = 0; disabled_mods[i]; i++)
+    if (!grub_strncmp (b, disabled_mods[i],
+		       grub_strlen (b) - grub_strlen (e)))
+      return 1;
+  return 0;
+}
+
+/*
+ * Is there already an unsafe module in memory?
+ * Returns the name if one is loaded, otherwise NULL.
+ */
+const char *
+grub_dangerous_module_loaded (void)
+{
+  int i;
+
+  for (i = 0; disabled_mods[i]; i++)
+    if (grub_dl_get (disabled_mods[i]))
+      {
+	return disabled_mods[i];
+      }
+  return NULL;
+}
+
 GRUB_MOD_INIT(verifiers)
 {
   grub_file_filter_register (GRUB_FILE_FILTER_VERIFY, grub_verifiers_open);
diff --git a/include/grub/verify.h b/include/grub/verify.h
index ea049143368e..8c2de132051d 100644
--- a/include/grub/verify.h
+++ b/include/grub/verify.h
@@ -81,4 +81,17 @@ grub_verifier_unregister (struct grub_file_verifier *ver)
 grub_err_t
 grub_verify_string (char *str, enum grub_verify_string_type type);
 
+/*
+ * Does the module in file `io' allow for the a verifier to be bypassed?
+ *
+ * Returns 1 if so, otherwise 0.
+ */
+char grub_is_dangerous_module (grub_file_t io);
+
+/*
+ * Is there already an unsafe module in memory?
+ * Returns the name if one is loaded, otherwise NULL.
+ */
+const char *grub_dangerous_module_loaded (void);
+
 #endif /* ! GRUB_VERIFY_HEADER */
-- 
2.25.1


