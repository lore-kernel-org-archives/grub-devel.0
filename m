Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gLGY7-0002lE-35
	for mharc-grub-devel@gnu.org; Fri, 09 Nov 2018 18:50:51 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41058)
	by lists.gnu.org with esmtp (Exim 4.71) (envelope-from
	<3Vx3mWw4KChA2q99xuCwq77u99w44w1u.s42w7Ar-tuBu1w3A.47w@flex--matthewgarrett.bounces.google.com>)
	id 1gLGY5-0002kX-Dx
	for grub-devel@gnu.org; Fri, 09 Nov 2018 18:50:50 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from
	<3Vx3mWw4KChA2q99xuCwq77u99w44w1u.s42w7Ar-tuBu1w3A.47w@flex--matthewgarrett.bounces.google.com>)
	id 1gLGY4-0003La-DK
	for grub-devel@gnu.org; Fri, 09 Nov 2018 18:50:49 -0500
Received: from mail-ua1-x949.google.com ([2607:f8b0:4864:20::949]:39249)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from
	<3Vx3mWw4KChA2q99xuCwq77u99w44w1u.s42w7Ar-tuBu1w3A.47w@flex--matthewgarrett.bounces.google.com>)
	id 1gLGY4-0003II-7X
	for grub-devel@gnu.org; Fri, 09 Nov 2018 18:50:48 -0500
Received: by mail-ua1-x949.google.com with SMTP id z15so1151104uap.6
	for <grub-devel@gnu.org>; Fri, 09 Nov 2018 15:50:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20161025;
	h=date:message-id:mime-version:subject:from:to:cc;
	bh=cmQ9eCGmWjiuQe11ZTfrnRZqaZZp9cXPvKQauOx4pPQ=;
	b=FmOhJjkD9C41tQYcgEx08eIHmMS6VCwYyvB7VSAHYzk8kWv1wXP094R+Rncu8H/xzw
	RQR4LXwUq9FWKIB2hZVLmS1eFE1A3B5mVWffByl/9gT9ZtGkIJzhOua2sz1DKAX8yDdM
	Tw3RbPOKbqk47AtSod9HAbkas14dlo8BWdS5idB3POWmdd3OQaEuFb9xOWYhTqH4T8rf
	SCV2mGzWVojAFZ7rhfID96ulEZYDeb03bmaMP/agC/VhVqxtpQOKjPq1OEoVJOlyl06Z
	vRDel7xBhjYtfADVX1gMM/6nlxYHb2DD6vIVOn0uNH4rLiuy2FYt9oVql8Fm0UANGXCP
	EEtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:message-id:mime-version:subject:from:to:cc;
	bh=cmQ9eCGmWjiuQe11ZTfrnRZqaZZp9cXPvKQauOx4pPQ=;
	b=hoPqZw3ueto+eEC15MlYyZkEh20tS54PpTUTheu5qdlPKtEZEDJvl7CfXIAxM9c7LW
	bzzbGpz3RDQIEgBs0UlRxocgdz4spvr8P56x7jM9Pbh3i/ijaGc3OWYACQBrJGMb0SAP
	6rcxCpZ15DTOE/DgyYbyex6/TEw0H5bx/wpuSsjo0cFEFXcbivNfEb9BNDZ4/k+VUD6m
	JpQlhbWSk/Xc7g7Z9LhEr+QD5XtcnVSa140W1+h6ykvMDZU1Agkfyrktec7saacnOGlI
	1zqS04xaVijEqCAiL//5/tSHXyonuKGqBB55oluuo9nOEZMUYiEEVCg64XDTYasCI0zN
	btIA==
X-Gm-Message-State: AGRZ1gIzSZOoG1+KLC1E3JteQbROyrdDjdxsXxfUfFf1TbFU1YbNnHrR
	sBiNa+dNKxzm6s2MgcG6JhWtQFZBSH66cUMufmP7V802/TxoypvKCepurA7lXi3iaTbhNJHwfjG
	CrynCW6JbdLUac3iQN1UVYrhutae4+PwRYi25DwHXFvqJ1JJbSYPJZv4MB1tvf5HQtJjVI3lkEu
	d5Ug==
X-Google-Smtp-Source: AJdET5fWKBSs54GZa3ds3CXw7VxfiLsduZI+9m5HScn3/54SCq1u96T+76mdXcgw0g5cx/OlYiCkZXDSg3lcDuL+XEaX+Q==
X-Received: by 2002:a67:7f89:: with SMTP id a131mr9167505vsd.1.1541807447053; 
	Fri, 09 Nov 2018 15:50:47 -0800 (PST)
Date: Fri,  9 Nov 2018 15:50:41 -0800
Message-Id: <20181109235043.212182-1-matthewgarrett@google.com>
Mime-Version: 1.0
X-Mailer: git-send-email 2.19.1.930.g4563a0d9d0-goog
Subject: [PATCH 1/3] verifiers: Verify commands executed by grub
From: Matthew Garrett <matthewgarrett@google.com>
To: grub-devel@gnu.org
Cc: Matthew Garrett <mjg59@google.com>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4864:20::949
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 09 Nov 2018 23:50:50 -0000

From: Matthew Garrett <mjg59@google.com>

Pass all commands executed by grub to the verifiers layer. Most
verifiers will ignore this, but some (such as the TPM verifier) want to
be able to measure and log each command executed in order to ensure that
the boot state is as expected.
---
 grub-core/script/execute.c | 27 ++++++++++++++++++++++++---
 include/grub/verify.h      |  1 +
 2 files changed, 25 insertions(+), 3 deletions(-)

diff --git a/grub-core/script/execute.c b/grub-core/script/execute.c
index a8502d907..ee299fd0e 100644
--- a/grub-core/script/execute.c
+++ b/grub-core/script/execute.c
@@ -27,6 +27,7 @@
 #include <grub/normal.h>
 #include <grub/extcmd.h>
 #include <grub/i18n.h>
+#include <grub/verify.h>
 
 /* Max digits for a char is 3 (0xFF is 255), similarly for an int it
    is sizeof (int) * 3, and one extra for a possible -ve sign.  */
@@ -929,8 +930,9 @@ grub_script_execute_cmdline (struct grub_script_cmd *cmd)
   grub_err_t ret = 0;
   grub_script_function_t func = 0;
   char errnobuf[18];
-  char *cmdname;
-  int argc;
+  char *cmdname, *cmdstring;
+  int argc, offset = 0, cmdlen = 0;
+  unsigned int i;
   char **args;
   int invert;
   struct grub_script_argv argv = { 0, 0, 0 };
@@ -939,6 +941,26 @@ grub_script_execute_cmdline (struct grub_script_cmd *cmd)
   if (grub_script_arglist_to_argv (cmdline->arglist, &argv) || ! argv.args[0])
     return grub_errno;
 
+  for (i = 0; i < argv.argc; i++)
+    {
+      cmdlen += grub_strlen (argv.args[i]) + 1;
+    }
+
+  cmdstring = grub_malloc (cmdlen);
+  if (!cmdstring)
+    {
+      return grub_error (GRUB_ERR_OUT_OF_MEMORY,
+			 N_("cannot allocate command buffer"));
+    }
+
+  for (i = 0; i < argv.argc; i++)
+    {
+      offset += grub_snprintf (cmdstring + offset, cmdlen - offset, "%s ",
+			       argv.args[i]);
+    }
+  cmdstring[cmdlen - 1] = '\0';
+  grub_verify_string (cmdstring, GRUB_VERIFY_COMMAND);
+  grub_free (cmdstring);
   invert = 0;
   argc = argv.argc - 1;
   args = argv.args + 1;
@@ -1163,4 +1185,3 @@ grub_script_execute (struct grub_script *script)
 
   return grub_script_execute_cmd (script->cmd);
 }
-
diff --git a/include/grub/verify.h b/include/grub/verify.h
index 79022b422..460f2e20a 100644
--- a/include/grub/verify.h
+++ b/include/grub/verify.h
@@ -31,6 +31,7 @@ enum grub_verify_string_type
   {
     GRUB_VERIFY_KERNEL_CMDLINE,
     GRUB_VERIFY_MODULE_CMDLINE,
+    GRUB_VERIFY_COMMAND,
   };
 
 struct grub_file_verifier
-- 
2.19.1.930.g4563a0d9d0-goog


