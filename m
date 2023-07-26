Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qOlcK-0000aK-LO
	for mharc-grub-devel@gnu.org; Wed, 26 Jul 2023 17:00:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qOlcJ-0000ZU-Br
 for grub-devel@gnu.org; Wed, 26 Jul 2023 17:00:19 -0400
Received: from mail-ua1-x933.google.com ([2607:f8b0:4864:20::933])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qOlcG-0003z0-G7
 for grub-devel@gnu.org; Wed, 26 Jul 2023 17:00:19 -0400
Received: by mail-ua1-x933.google.com with SMTP id
 a1e0cc1a2514c-799a451ca9cso133445241.2
 for <grub-devel@gnu.org>; Wed, 26 Jul 2023 14:00:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1690405214;
 x=1691010014; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=PRMbFnFLCklmi+vnKdzOUTZ4TDUDmqFVqxfRs+Psctc=;
 b=qpTKqs70hcbIt+AWf0YBuunHBuaHJqcM6v3QEOPYnq9Tp4vbCTzVp591UqZfy8brPs
 2BjKRrzfYvY4x55Iw52C3BwVIehmpVHZLf1CrG2qsqRjPKOpSYKMfgaJfHUPC6bmSjTa
 H76nUhb7twpWzThQNePhvcLu808nx2HlT0IFJ9EUIBm6Mtm4nKdH0l63FHfhx6v6tShL
 2x/kL1Qlimr2jEnt+VaQ8sNq3c8zfQ6SphaPqBCVHictGW5l0AgkVaJty/n+6RdwD5au
 ejCHLAWYU3t0jeU3e4IMq1ZEHAqRcjL35n31GbzV1W1VHFm2TgpOfcO4QFCdnHeK4d21
 vM8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1690405214; x=1691010014;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=PRMbFnFLCklmi+vnKdzOUTZ4TDUDmqFVqxfRs+Psctc=;
 b=NSz4hy7QdVZnDDRf/NswGsz+whTIM7wkuA0IqIhBrzN6pkb8KamyQSPkspyhY++acp
 RXC7a5sinRBD44uw+olWtZKwrfVZIl8zgKpmrK/V0SZb2DMat+VGuEkqR9Qh9G9pThVA
 XKeH1ckE/IfHpzeUzwSmmIL3UMHJ1mVcPHOL53ExcEbpBsVkohOq7LUx3l1OYcIEa86o
 9PAQgpB9Bf1PjCpVUuDgY1Pfwj6c1B61zW771BfsZwV++ecmxENDsaCIuBmlwQMiIfAZ
 N7nDQ2ENP5YEQgwV9AN6k6mRlJWrwcP4FuTI8zJB6S/d1Snb7lh6Mywg8OHE26xXl9ce
 amUA==
X-Gm-Message-State: ABy/qLYfd5jpF2KulqF6AjARJMGihA89exnSt+miUgka4aEwFmDYB26e
 5KGrG5fUgkPGGWBZ/Wkz73+y/0E/vr8eiNm44g4=
X-Google-Smtp-Source: APBJJlFDc1vwYcHDAKn09i2GVnzeNQ7DqN3pzXmLjgwFU2JXGusJs/gMeMZJvi8YwBEdkzOEk1yHcA==
X-Received: by 2002:a67:db82:0:b0:444:9c6d:41c6 with SMTP id
 f2-20020a67db82000000b004449c6d41c6mr264342vsk.0.1690405214405; 
 Wed, 26 Jul 2023 14:00:14 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 k16-20020a9f30d0000000b00786e3afb765sm14506uab.0.2023.07.26.14.00.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 26 Jul 2023 14:00:13 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Peter Jones <pjones@redhat.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH 2/4] efi: Add efi-export-env and efi-load-env commands
Date: Wed, 26 Jul 2023 16:00:00 -0500
Message-Id: <d000cdbd046835dba32be19ee79ae3a1436b50f7.1690405064.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1690405064.git.development@efficientek.com>
References: <cover.1690405064.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::933;
 envelope-from=development@efficientek.com; helo=mail-ua1-x933.google.com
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
X-List-Received-Date: Wed, 26 Jul 2023 21:00:19 -0000

From: Peter Jones <pjones@redhat.com>

This adds "efi-export-env VARIABLES" and "efi-load-env", which manipulate
the environment block stored in the EFI variable
GRUB_ENV-91376aff-cba6-42be-949d-06fde81128e8.

Signed-off-by: Peter Jones <pjones@redhat.com>
Fix rebase, cherry-pick issues, grub_efi_guid_t -> grub_guid_t,
  module name bug, missing return bug, memory leaks, formatting
Add support for specifying multiple variables at once for efi-export-env.
Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 docs/grub.texi               |  24 +++++
 grub-core/Makefile.core.def  |   6 ++
 grub-core/commands/efi/env.c | 182 +++++++++++++++++++++++++++++++++++
 grub-core/kern/efi/efi.c     |   3 +
 grub-core/lib/envblk.c       |  43 +++++++++
 include/grub/lib/envblk.h    |   3 +
 6 files changed, 261 insertions(+)
 create mode 100644 grub-core/commands/efi/env.c

diff --git a/docs/grub.texi b/docs/grub.texi
index b39b72230c6f..730e8c8d75a4 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -4324,6 +4324,8 @@ you forget a command, you can run the command @command{help}
 * distrust::                    Remove a pubkey from trusted keys
 * drivemap::                    Map a drive to another
 * echo::                        Display a line of text
+* efi-export-env::              Export environment variable to UEFI
+* efi-load-env::                Load the grub environment from UEFI
 * efitextmode::                 Set/Get text output mode resolution
 * eval::                        Evaluate agruments as GRUB commands
 * export::                      Export an environment variable
@@ -4784,6 +4786,28 @@ character will print that character.
 @end deffn
 
 
+@node efi-export-env
+@subsection efi-export-env
+
+@deffn Command efi-export-env varname [varname @dots{}]
+Export the given GRUB variables to the GRUB_ENV UEFI variable as a GRUB
+environment block. The contents of an existing environment block in GRUB_ENV
+will be merged. So variables existing in GRUB_ENV but not given as arguements
+will be unaffected by this command.
+@end deffn
+
+
+@node efi-load-env
+@subsection efi-load-env
+
+@deffn Command efi-load-env
+Load the grub environment from the GRUB_ENV UEFI variable. This will overwrite
+existing variables if they exist in the environment block present in the UEFI
+variable. Other existing GRUB variables will be unchanged. This can allow for
+the persistence of state across boots.
+@end deffn
+
+
 @node efitextmode
 @subsection efitextmode
 
diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index 0b447dd6dc67..a6e6b8cb135a 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -825,6 +825,12 @@ module = {
   enable = efi;
 };
 
+module = {
+  name = efienv;
+  common = commands/efi/env.c;
+  enable = efi;
+};
+
 module = {
   name = efifwsetup;
   efi = commands/efi/efifwsetup.c;
diff --git a/grub-core/commands/efi/env.c b/grub-core/commands/efi/env.c
new file mode 100644
index 000000000000..b5775bcbd4bc
--- /dev/null
+++ b/grub-core/commands/efi/env.c
@@ -0,0 +1,182 @@
+/* env.c - commands to load/export environment block to EFI variable */
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2023  Free Software Foundation, Inc.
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
+#include <grub/dl.h>
+#include <grub/mm.h>
+#include <grub/misc.h>
+#include <grub/types.h>
+#include <grub/mm.h>
+#include <grub/misc.h>
+#include <grub/efi/api.h>
+#include <grub/efi/efi.h>
+#include <grub/env.h>
+#include <grub/lib/envblk.h>
+#include <grub/command.h>
+
+GRUB_MOD_LICENSE ("GPLv3+");
+
+static const grub_guid_t grub_env_guid = GRUB_EFI_GRUB_VARIABLE_GUID;
+
+static grub_err_t
+grub_efi_export_env (grub_command_t cmd __attribute__ ((unused)),
+		     int argc, char *argv[])
+{
+  const char *value;
+  char *old_value;
+  struct grub_envblk envblk_s = { NULL, 0 };
+  grub_envblk_t envblk = &envblk_s;
+  grub_err_t err = GRUB_ERR_NONE;
+  int i, changed = 1;
+  grub_efi_status_t status;
+
+  grub_dprintf ("efienv", "argc:%d\n", argc);
+  for (i = 0; i < argc; i++)
+    grub_dprintf ("efienv", "argv[%d]: %s\n", i, argv[i]);
+
+  if (argc < 1)
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("variable names expected"));
+
+  status = grub_efi_get_variable ("GRUB_ENV", &grub_env_guid, &envblk_s.size,
+				  (void **) &envblk_s.buf);
+  if (envblk_s.buf == NULL || envblk_s.size < 1 || status != GRUB_EFI_SUCCESS)
+    {
+      char *buf = grub_malloc (DEFAULT_ENVBLK_SIZE + 1);
+      if (!buf)
+        return grub_errno;
+
+      grub_memcpy (buf, GRUB_ENVBLK_SIGNATURE, sizeof (GRUB_ENVBLK_SIGNATURE) - 1);
+      grub_memset (buf + sizeof (GRUB_ENVBLK_SIGNATURE) - 1, '#',
+	      DEFAULT_ENVBLK_SIZE - sizeof (GRUB_ENVBLK_SIGNATURE) + 1);
+      buf[DEFAULT_ENVBLK_SIZE] = '\0';
+
+      envblk_s.buf = buf;
+      envblk_s.size = DEFAULT_ENVBLK_SIZE;
+    }
+  else
+    {
+      char *buf = grub_realloc (envblk_s.buf, envblk_s.size + 1);
+      if (buf == NULL)
+	{
+	  err = grub_errno;
+	  goto cleanup;
+	}
+
+      envblk_s.buf = buf;
+      envblk_s.buf[envblk_s.size] = '\0';
+    }
+
+  for (i = 0; i < argc; i++)
+    {
+      err = grub_envblk_get (envblk, argv[i], &old_value);
+      if (err != GRUB_ERR_NONE)
+	{
+	  grub_dprintf ("efienv", "grub_envblk_get returned %d\n", err);
+	  goto cleanup;
+	}
+
+      value = grub_env_get (argv[i]);
+      if ((value == NULL && old_value == NULL) ||
+	  (value && old_value && !grub_strcmp (old_value, value)))
+	changed = 0;
+
+      if (old_value != NULL)
+	grub_free (old_value);
+
+      if (changed == 0)
+	{
+	  grub_dprintf ("efienv", "No changes necessary for \"%s\"\n", argv[i]);
+	  continue;
+	}
+
+      if (value != NULL)
+	{
+	  grub_dprintf ("efienv", "setting \"%s\" to \"%s\"\n", argv[i], value);
+	  grub_envblk_set (envblk, argv[i], value);
+	}
+      else
+	{
+	  grub_dprintf ("efienv", "deleting \"%s\" from envblk\n", argv[i]);
+	  grub_envblk_delete (envblk, argv[0]);
+	}
+
+      grub_dprintf ("efienv", "envblk is %" PRIuGRUB_SIZE " bytes:\n\"%s\"\n",
+		    envblk_s.size, envblk_s.buf);
+    }
+
+  grub_dprintf ("efienv", "removing GRUB_ENV\n");
+  status = grub_efi_set_variable ("GRUB_ENV", &grub_env_guid, NULL, 0);
+  if (status != GRUB_EFI_SUCCESS)
+    grub_dprintf ("efienv", "removal returned 0x%" PRIxGRUB_EFI_UINTN_T "\n", status);
+
+  grub_dprintf ("efienv", "setting GRUB_ENV\n");
+  status = grub_efi_set_variable ("GRUB_ENV", &grub_env_guid,
+				  envblk_s.buf, envblk_s.size);
+  if (status != GRUB_EFI_SUCCESS)
+    grub_dprintf ("efienv", "setting GRUB_ENV returned %" PRIxGRUB_EFI_UINTN_T "\n", status);
+
+ cleanup:
+  grub_free (envblk_s.buf);
+
+  return err;
+}
+
+static int
+set_var (const char *name, const char *value,
+	 void *whitelist __attribute__((__unused__)))
+{
+  grub_env_set (name, value);
+  return 0;
+}
+
+static grub_err_t
+grub_efi_load_env (grub_command_t cmd __attribute__ ((unused)),
+		   int argc, char *argv[] __attribute__((__unused__)))
+{
+  struct grub_envblk envblk_s = { NULL, 0 };
+  grub_envblk_t envblk = &envblk_s;
+
+  if (argc > 0)
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("unexpected argument"));
+
+  grub_efi_get_variable ("GRUB_ENV", &grub_env_guid, &envblk_s.size,
+                         (void **) &envblk_s.buf);
+  if (envblk_s.buf == NULL || envblk_s.size < 1)
+    return 0;
+
+  grub_envblk_iterate (envblk, NULL, set_var);
+  grub_free (envblk_s.buf);
+
+  return GRUB_ERR_NONE;
+}
+
+static grub_command_t export_cmd, loadenv_cmd;
+
+GRUB_MOD_INIT(efienv)
+{
+  export_cmd = grub_register_command ("efi-export-env", grub_efi_export_env,
+	    N_("VARIABLE_NAME [VARIABLE_NAME ...]"),
+	    N_("Export environment variable to UEFI."));
+  loadenv_cmd = grub_register_command ("efi-load-env", grub_efi_load_env,
+	    NULL, N_("Load the grub environment from UEFI."));
+}
+
+GRUB_MOD_FINI(efienv)
+{
+  grub_unregister_command (export_cmd);
+  grub_unregister_command (loadenv_cmd);
+}
diff --git a/grub-core/kern/efi/efi.c b/grub-core/kern/efi/efi.c
index 4b60495333e0..2b6bd7e2413d 100644
--- a/grub-core/kern/efi/efi.c
+++ b/grub-core/kern/efi/efi.c
@@ -224,6 +224,9 @@ grub_efi_set_variable_with_attributes (const char *var, const grub_guid_t *guid,
   if (status == GRUB_EFI_SUCCESS)
     return GRUB_ERR_NONE;
 
+  if (status == GRUB_EFI_NOT_FOUND && datasize == 0)
+    return GRUB_ERR_NONE;
+
   return grub_error (GRUB_ERR_IO, "could not set EFI variable `%s'", var);
 }
 
diff --git a/grub-core/lib/envblk.c b/grub-core/lib/envblk.c
index ce55ad1f8118..443297779839 100644
--- a/grub-core/lib/envblk.c
+++ b/grub-core/lib/envblk.c
@@ -214,6 +214,49 @@ grub_envblk_delete (grub_envblk_t envblk, const char *name)
     }
 }
 
+struct get_var_state {
+  const char * const name;
+  char * value;
+  int found;
+};
+
+static int
+get_var (const char * const name, const char * const value, void *statep)
+{
+  struct get_var_state *state = (struct get_var_state *) statep;
+
+  if (!grub_strcmp (state->name, name))
+    {
+      state->found = 1;
+      state->value = grub_strdup (value);
+      if (state->value == NULL)
+	grub_errno = grub_error (GRUB_ERR_OUT_OF_MEMORY, N_("out of memory"));
+
+      return 1;
+    }
+
+  return 0;
+}
+
+grub_err_t
+grub_envblk_get (grub_envblk_t envblk, const char * const name, char ** const value)
+{
+  struct get_var_state state = {
+      .name = name,
+      .value = NULL,
+      .found = 0,
+  };
+
+  grub_envblk_iterate (envblk, (void *) &state, get_var);
+
+  *value = state.value;
+
+  if (state.found && state.value == NULL)
+    return grub_errno;
+
+  return GRUB_ERR_NONE;
+}
+
 void
 grub_envblk_iterate (grub_envblk_t envblk,
                      void *hook_data,
diff --git a/include/grub/lib/envblk.h b/include/grub/lib/envblk.h
index c3e655921709..ab969af24612 100644
--- a/include/grub/lib/envblk.h
+++ b/include/grub/lib/envblk.h
@@ -22,6 +22,8 @@
 #define GRUB_ENVBLK_SIGNATURE	"# GRUB Environment Block\n"
 #define GRUB_ENVBLK_DEFCFG	"grubenv"
 
+#define DEFAULT_ENVBLK_SIZE	1024
+
 #ifndef ASM_FILE
 
 struct grub_envblk
@@ -33,6 +35,7 @@ typedef struct grub_envblk *grub_envblk_t;
 
 grub_envblk_t grub_envblk_open (char *buf, grub_size_t size);
 int grub_envblk_set (grub_envblk_t envblk, const char *name, const char *value);
+grub_err_t grub_envblk_get (grub_envblk_t envblk, const char * const name, char ** const value);
 void grub_envblk_delete (grub_envblk_t envblk, const char *name);
 void grub_envblk_iterate (grub_envblk_t envblk,
                           void *hook_data,
-- 
2.34.1


