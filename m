Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dLU9e-0006wU-9A
	for mharc-grub-devel@gnu.org; Thu, 15 Jun 2017 08:45:42 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45405)
	by lists.gnu.org with esmtp (Exim 4.71) (envelope-from
	<399JBWQUKCnQebYx1YggYdW.UgeYjmT-VWnWdYfm.gjY@flex--matthewgarrett.bounces.google.com>)
	id 1dLIXE-0000dN-Ng
	for grub-devel@gnu.org; Wed, 14 Jun 2017 20:21:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from
	<399JBWQUKCnQebYx1YggYdW.UgeYjmT-VWnWdYfm.gjY@flex--matthewgarrett.bounces.google.com>)
	id 1dLIXD-0001Ir-PQ
	for grub-devel@gnu.org; Wed, 14 Jun 2017 20:21:16 -0400
Received: from mail-oi0-x24a.google.com ([2607:f8b0:4003:c06::24a]:34197)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from
	<399JBWQUKCnQebYx1YggYdW.UgeYjmT-VWnWdYfm.gjY@flex--matthewgarrett.bounces.google.com>)
	id 1dLIXD-0001I5-Kd
	for grub-devel@gnu.org; Wed, 14 Jun 2017 20:21:15 -0400
Received: by mail-oi0-x24a.google.com with SMTP id e84so424384oig.1
	for <grub-devel@gnu.org>; Wed, 14 Jun 2017 17:21:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20161025;
	h=mime-version:date:in-reply-to:message-id:references:subject:from:to
	:cc; bh=uB+x9o3K4lVTPs5jFy7eHxBQnwgkzBV4oLF3Hq4s8pg=;
	b=TXcU/GwgyEsp1fA7oxmV00vLqgkXBJUqyxXGZmDVAEtSRbLZNM5DxxLuMeOJcL5O/W
	e8KMQRc2PByQHsmq+jAA9BvI4B7ZLTaxASofwJJKw7Yfqz2WpI7klF0YcUMtyqONbW6R
	q2i8MHCCGVs2PQC3Lrei7o0MLRPf7f9eO+IvZPT7Hzr5N3FGlmXJUHfI0iIKvgdD64F9
	Ad3FBpGScnwngI0k2lF2HpzfBTfUvD6DmP33xoVfUxRLXiK27DweojuqsPuA+GOq0w6j
	DIAwpFgCPM+EPLrYOnrnjELA6aMfzu9n3fLcwFZgdutWJYYHQkCoY24RxGXstdiUwkZO
	Cg0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:date:in-reply-to:message-id
	:references:subject:from:to:cc;
	bh=uB+x9o3K4lVTPs5jFy7eHxBQnwgkzBV4oLF3Hq4s8pg=;
	b=tVdtPlWOMQnpY7A+T/f5gJRiqtQGYRNU59MA2n/GXC0dwCe4BrjPYqp4DQfuHHGeBX
	JbTfFGYzf65Zk/1fQSdrLTEv5gSdANlIBEkK4QLkpMNeJ4AMi0ziJh0Ac4WQ8vqNBpDp
	Pg3ruO4mzrPUiFbAcViBhy+R5CS9D7casehT/tosR+GxcwXfxmAw8jD/rej8CX9CuFl/
	RVi7Rq5J3jO58N165uKYSf05mAvALEUfb22CfKJXQCQ+DHJtI0LfJUH/vDxdCxswk3z4
	Nc8Hzosu1/ZDdvHD2n01Qmg0LOSyD3Da2ekoHOtUFXaHEoqZIbXqeKT39BJ9Ju4nMsIs
	1+jg==
X-Gm-Message-State: AKS2vOzcV/GWaM9YbdUioMHL1zg3bL3CgLh0F3o+qzrfhyLtuoQD+vp5
	ZHvd5BJKXwGe8qWvt0FbL/7xLBzj9RgBnMrIcZilO2N9Ty/XZUGvIOElnj+ApLAtXDNxOp1PTd0
	BeBsPdplE
MIME-Version: 1.0
X-Received: by 10.157.4.235 with SMTP id 98mr1532740otm.16.1497486071928; Wed,
	14 Jun 2017 17:21:11 -0700 (PDT)
Date: Wed, 14 Jun 2017 17:21:01 -0700
In-Reply-To: <20170615002102.123757-1-mjg59@google.com>
Message-Id: <20170615002102.123757-3-mjg59@google.com>
References: <20170615002102.123757-1-mjg59@google.com>
X-Mailer: git-send-email 2.13.1.518.g3df882009-goog
Subject: [PATCH 2/3] Verify commands executed by grub
From: Matthew Garrett <mjg59@google.com>
To: grub-devel@gnu.org
Cc: Matthew Garrett <mjg59@google.com>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4003:c06::24a
X-Mailman-Approved-At: Thu, 15 Jun 2017 08:45:40 -0400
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
X-List-Received-Date: Thu, 15 Jun 2017 00:21:18 -0000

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
index 891036eb4..317b6efaf 100644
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
2.13.1.518.g3df882009-goog


