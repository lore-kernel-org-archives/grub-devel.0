Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gLIeM-0004tm-9Z
	for mharc-grub-devel@gnu.org; Fri, 09 Nov 2018 21:05:26 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38619)
	by lists.gnu.org with esmtp (Exim 4.71) (envelope-from
	<3FBvmWw4KCsczn66ur9tn44r66t11tyr.p1zt47o-qr8ryt07.14t@flex--matthewgarrett.bounces.google.com>)
	id 1gLGUj-0007UQ-AA
	for grub-devel@gnu.org; Fri, 09 Nov 2018 18:47:22 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from
	<3FBvmWw4KCsczn66ur9tn44r66t11tyr.p1zt47o-qr8ryt07.14t@flex--matthewgarrett.bounces.google.com>)
	id 1gLGOk-0002U1-Ns
	for grub-devel@gnu.org; Fri, 09 Nov 2018 18:41:11 -0500
Received: from mail-qk1-x749.google.com ([2607:f8b0:4864:20::749]:35103)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from
	<3FBvmWw4KCsczn66ur9tn44r66t11tyr.p1zt47o-qr8ryt07.14t@flex--matthewgarrett.bounces.google.com>)
	id 1gLGOk-0002D9-HW
	for grub-devel@gnu.org; Fri, 09 Nov 2018 18:41:10 -0500
Received: by mail-qk1-x749.google.com with SMTP id k203so7114149qke.2
	for <grub-devel@gnu.org>; Fri, 09 Nov 2018 15:41:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20161025;
	h=date:message-id:mime-version:subject:from:to:cc;
	bh=cmQ9eCGmWjiuQe11ZTfrnRZqaZZp9cXPvKQauOx4pPQ=;
	b=vgVM85WjVamqJ7SqLVPShHiameAcrW2PPpUWRsoByoasKHI/QCmcRRverlRQyOQ+ee
	kSlTs3Vr/3n1LEPeSAcnuianozHGPpYexY634HId/acz6yfl6UYLQ2/KtmZl+Mku4vep
	iSGUBpHLOW0bWxJ1C1st/LcE2ZeFun9Qnsg5+z8U6mjapZ2D1lM1Oj40HG3KQDunG2jh
	79lryx4eIXlLSLxImBSgQaGEa/14TEgaJGxilJGRo2fDk9C+ZNlxDqi5y2m+6dCTcb4y
	W5QJ1i0xhJ4BkVyDg1Bq1W4u16vDYhlpYW8mOqKD2wivGdx809lSOoStrAyzSV9Kdmcg
	YIvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:message-id:mime-version:subject:from:to:cc;
	bh=cmQ9eCGmWjiuQe11ZTfrnRZqaZZp9cXPvKQauOx4pPQ=;
	b=n8AaFQYkDH7v9SFXzXKoQMYqnytuWudC2gn/3xLim5i0LxZLAgm85iIcY9iUINkwQ6
	xExHN13hhvemsqKW+n9d12lq0mf9ztAqt5YKKITPBx4+lbhnsBeEkRVZbIzekZ6MZo9c
	OeQ21ROqk84xxe6KHB/hvvZ2NCmAatJ8IWGiEyiXrtPHKUfObW13IcaN9+slJWOrhwbw
	KiyvZg6c9vwlptasc5dqYjpvx4zgk6r2kV/yc1vGmWxJlg2SpF15Tz2MEx+VxU4a3qB3
	GQXigNTi6LbbjMWbkKI3TRuBShHq9D7yjMp1zf0yyEfr8F+H++yQ6KDvEFvyBkg29KTO
	8NEA==
X-Gm-Message-State: AGRZ1gIYKyJgETIG7dtioleemt+po+Ko4KMrNvUfgPq2ZvD+6ha/pEQi
	CSDT5jPzDGdTT/Um7MzLqxA9RLfTEtvHAi5ulCIq2RlLGmHmsakYeZ0C4S2PaBvsZmD5nAm6EQm
	lNMJxt0mdX2DF+BkHK4914MCkpq30vB2NXJoBC7Na+vqvk76HWqYCdkvQDkeg4gjRrTCzxtt9ZA
	DTqA==
X-Google-Smtp-Source: AJdET5fdNLfV+2S47iUz40YgslqIO3zdwahEzpr5UoUE4qh8wXRXxnQK5jmcb96B2S00l+Hj3waund+xx9FkANyqXCgFMg==
X-Received: by 2002:ac8:29d1:: with SMTP id 17mr4981603qtt.43.1541806868607;
	Fri, 09 Nov 2018 15:41:08 -0800 (PST)
Date: Fri,  9 Nov 2018 15:41:01 -0800
Message-Id: <20181109234103.207730-1-matthewgarrett@google.com>
Mime-Version: 1.0
X-Mailer: git-send-email 2.19.1.930.g4563a0d9d0-goog
Subject: [PATCH 1/3] verifiers: Verify commands executed by grub
From: Matthew Garrett <matthewgarrett@google.com>
To: grub-devel@gnu.org
Cc: Matthew Garrett <mjg59@google.com>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4864:20::749
X-Mailman-Approved-At: Fri, 09 Nov 2018 21:05:24 -0500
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
X-List-Received-Date: Fri, 09 Nov 2018 23:47:22 -0000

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


