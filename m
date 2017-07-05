Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dSriU-0006kJ-IW
	for mharc-grub-devel@gnu.org; Wed, 05 Jul 2017 17:20:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41571)
	by lists.gnu.org with esmtp (Exim 4.71) (envelope-from
	<3BFhdWQUKCvknkh6Ahpphmf.dpnhsvc-efwfmhov.psh@flex--matthewgarrett.bounces.google.com>)
	id 1dSriS-0006gR-18
	for grub-devel@gnu.org; Wed, 05 Jul 2017 17:20:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from
	<3BFhdWQUKCvknkh6Ahpphmf.dpnhsvc-efwfmhov.psh@flex--matthewgarrett.bounces.google.com>)
	id 1dSriR-0007eA-4O
	for grub-devel@gnu.org; Wed, 05 Jul 2017 17:20:07 -0400
Received: from mail-pf0-x249.google.com ([2607:f8b0:400e:c00::249]:37687)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from
	<3BFhdWQUKCvknkh6Ahpphmf.dpnhsvc-efwfmhov.psh@flex--matthewgarrett.bounces.google.com>)
	id 1dSriQ-0007bx-Vf
	for grub-devel@gnu.org; Wed, 05 Jul 2017 17:20:07 -0400
Received: by mail-pf0-x249.google.com with SMTP id g68so76889pfd.4
	for <grub-devel@gnu.org>; Wed, 05 Jul 2017 14:20:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20161025;
	h=mime-version:date:in-reply-to:message-id:references:subject:from:to
	:cc; bh=27RODkiMUBsDAsRmj5t562pWGGIv1cDOQLEj4Wy1BNE=;
	b=lYmSC4a58e/fP9cAfd6aXhh6HRrPuiL9WTuvois1j+Ga+UsA89NupsOCnbC2t2aYkZ
	PNQjTQXesbfy2bhWHSGvGCFLV5D3ahL7UVx64ZtyIZiwZMqgXhYIOunF7aprG8AEVKXB
	oNg+nkICeYl2Ee5uDoLZ6PL7TqsJzo68mZ1wPm17FjfIKYPfXmyaHjcOtuoW7ShPINWd
	oXRqEDqny6+n04RoMmEMEFi9+dVX/YRf5dC2cIj4qw3fjFY7pBK55Wo+kxz7vgqHonLM
	qr9bna9roZAp71mmonjK+ycwWEy2pqSr2bio6BDQnbN6obbPhWY7Ac1Ml2rkJ17WrDSp
	Ug5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:date:in-reply-to:message-id
	:references:subject:from:to:cc;
	bh=27RODkiMUBsDAsRmj5t562pWGGIv1cDOQLEj4Wy1BNE=;
	b=PTkS2TF3cpZeOL4ZpGlyv+ECWizgDbw9Wi/IvhFjeZDRUGvrlTWW214dTNA4bu3nOw
	Sg1aB1p2vdRHp9ojinyglQT74NtRG92QSQ1ITzoDw7aKcWACtOiuIiOsc7YbBLl0ILX7
	4isHvfOsJhQ9bLNIN/CnFEU/jSjvIAMI55GAWs5pcKvjF3XMFEEgOFVSelxWo6TDwbRT
	/Sk7vcx2GPt4Z9yxf41cSAO1gQNCj3eahA4WRpS44CGHc+GvSjcLhJMLO7fcIEivmX0g
	VFnVs9/Rhrk0rmcK4p+fWzV+mmnE53txU0LxfOMXyGFuC1qmbwCWOraj1XP5E2yB8m/z
	OjcQ==
X-Gm-Message-State: AIVw1115u/AK1rebYx1kd06QAhdQboO8XkdCa6Q1TQzOfcfbXygJNhh9
	kkAiPXap6cuQDE8vlNE4TvyZT7kAN5ZS7b4IzUfCGjktRo9pKxk79Yu4hyL0SmKn8YYfRb4XjVA
	TFf3O5l7z
MIME-Version: 1.0
X-Received: by 10.98.31.153 with SMTP id l25mr124594pfj.18.1499289604093; Wed,
	05 Jul 2017 14:20:04 -0700 (PDT)
Date: Wed,  5 Jul 2017 14:19:56 -0700
In-Reply-To: <20170705211957.116885-1-mjg59@google.com>
Message-Id: <20170705211957.116885-2-mjg59@google.com>
References: <20170705211957.116885-1-mjg59@google.com>
X-Mailer: git-send-email 2.13.2.725.g09c95d1e9-goog
Subject: [PATCH 1/2] Verify commands executed by grub
From: Matthew Garrett <mjg59@google.com>
To: grub-devel@gnu.org
Cc: Matthew Garrett <mjg59@google.com>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400e:c00::249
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
X-List-Received-Date: Wed, 05 Jul 2017 21:20:09 -0000

Pass commands to the verification code. We want to be able to log these
in the TPM verification case.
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
index acab4f437..517d386d0 100644
--- a/include/grub/verify.h
+++ b/include/grub/verify.h
@@ -11,6 +11,7 @@ enum grub_verify_string_type
   {
     GRUB_VERIFY_KERNEL_CMDLINE,
     GRUB_VERIFY_MODULE_CMDLINE,
+    GRUB_VERIFY_COMMAND,
   };
 
 struct grub_file_verifier
-- 
2.13.2.725.g09c95d1e9-goog


