Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lOCYj-0002l7-Vn
	for mharc-grub-devel@gnu.org; Mon, 22 Mar 2021 00:52:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54750)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lOCYi-0002iS-5d
 for grub-devel@gnu.org; Mon, 22 Mar 2021 00:52:56 -0400
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f]:43748)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lOCYZ-0001ej-Kt
 for grub-devel@gnu.org; Mon, 22 Mar 2021 00:52:55 -0400
Received: by mail-pj1-x102f.google.com with SMTP id
 mz6-20020a17090b3786b02900c16cb41d63so7867342pjb.2
 for <grub-devel@gnu.org>; Sun, 21 Mar 2021 21:52:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=TSkAx+vkNDaZ4VYowbNIKPoruPCiG98nGabuI/c2lFU=;
 b=JeXJm7t0qDgE7ibXzgJjoGN0bCn/E6MJzlHN3BpnDWdTFAkcz4dC71wDucNOQx+/pf
 ms/CPf/U77zvq6t+OjDb/2xNPFx2KfEPPtL5S917oyf4GdKwU74hiHWFKKcSlGow999y
 s7kAudZPQCB3JhqCROD712DScWYj/EM6Y704Qn453/uNES2jtOkeKZxAgbIT9b5a0yTp
 rpTi3VfNYnFWmta26lMxRR5VIvztVhnPxwJ27oWnwfwBQlv/33hmqb8HBdETrl/s9Y7v
 aAKeZ4xAaLspZDehJoIXRATBcovTl+0tnyRf+AMYniRWfEPR7BfrniLwkvrBIwaJYHuj
 QrPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=TSkAx+vkNDaZ4VYowbNIKPoruPCiG98nGabuI/c2lFU=;
 b=g9hiK5WRqCfx6LQpFAN1+U9vAm6nKyrnqEquKaYV/7RgRHdDlZWy6aNIV0SKuE0u9D
 obncXKiogtjdPkcCiu9DTYb3gkTQaKG58+H9cOnozmFbWQEWJSXAyk7ECwhArz5TCDBz
 YSskyjceJlgw8nJp6y0Qs+CxDwb7ZxLdDnIJVj9zY0qRN9EWST837oKxuS4GfTr6PSzk
 43tfgRMbPftV3W6yvXR1qeypqyBITZNo4pMFJ1iMwQTQv0lbXCt18zuvLaqCYYF33DPp
 BbXh/U/zHa0UHilVZ8AkV2wgdFR2QglVQquh7qcQEO+2DGNVSi7T0KyNC01HCeO5H6C1
 JD5g==
X-Gm-Message-State: AOAM532Gfq3Mbo/v/MdakmJikeVEasLonPXZZjoTLXU03AQn4RJfnUY0
 19nsc8HqUJT7W7y2UxBz+0+p6rd+nVIGnA==
X-Google-Smtp-Source: ABdhPJxmgqKwi8c0+yWVWeyB3QHX/Ti1xZlrL03RbsVUw3NrYgKh0BV8hsu9ToZHqvjCBJLsqXp2cg==
X-Received: by 2002:a17:90a:cf8f:: with SMTP id
 i15mr11451285pju.22.1616388766128; 
 Sun, 21 Mar 2021 21:52:46 -0700 (PDT)
Received: from localhost.localdomain
 ([2605:a601:ab16:db00:59d7:d891:def4:a439])
 by smtp.gmail.com with ESMTPSA id q16sm7038913pfs.16.2021.03.21.21.52.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 21 Mar 2021 21:52:45 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 2/2] script: Add script language construct "builtin"
Date: Sun, 21 Mar 2021 23:52:22 -0500
Message-Id: <fbc88529edaf3d5c11d5db776346a8687053b063.1616387295.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1616387295.git.development@efficientek.com>
References: <cover.1616387295.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102f;
 envelope-from=development@efficientek.com; helo=mail-pj1-x102f.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 22 Mar 2021 04:52:56 -0000

Provide a way to access builtin commands which have been hidden by a user-
defined function of the same name.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 Makefile.util.def          |  6 ++++++
 grub-core/script/execute.c | 27 ++++++++++++++++-----------
 tests/grub_cmd_builtin.in  | 37 +++++++++++++++++++++++++++++++++++++
 3 files changed, 59 insertions(+), 11 deletions(-)
 create mode 100644 tests/grub_cmd_builtin.in

diff --git a/Makefile.util.def b/Makefile.util.def
index 756158ffd..877784279 100644
--- a/Makefile.util.def
+++ b/Makefile.util.def
@@ -1043,6 +1043,12 @@ script = {
   common = tests/grub_script_return.in;
 };
 
+script = {
+  testcase;
+  name = grub_cmd_builtin;
+  common = tests/grub_cmd_builtin.in;
+};
+
 script = {
   testcase;
   name = grub_cmd_regexp;
diff --git a/grub-core/script/execute.c b/grub-core/script/execute.c
index 6ce8850ff..1128b1ba5 100644
--- a/grub-core/script/execute.c
+++ b/grub-core/script/execute.c
@@ -931,7 +931,7 @@ grub_err_t
 grub_script_execute_cmdline (struct grub_script_cmd *cmd)
 {
   struct grub_script_cmdline *cmdline = (struct grub_script_cmdline *) cmd;
-  grub_command_t grubcmd;
+  grub_command_t grubcmd = 0;
   grub_err_t ret = 0;
   grub_script_function_t func = 0;
   char errnobuf[18];
@@ -940,6 +940,7 @@ grub_script_execute_cmdline (struct grub_script_cmd *cmd)
   unsigned int i;
   char **args;
   int invert;
+  int builtin;
   struct grub_script_argv argv = { 0, 0, 0 };
 
   /* Lookup the command.  */
@@ -966,11 +967,10 @@ grub_script_execute_cmdline (struct grub_script_cmd *cmd)
   cmdstring[cmdlen - 1] = '\0';
   grub_verify_string (cmdstring, GRUB_VERIFY_COMMAND);
   grub_free (cmdstring);
-  invert = 0;
-  argc = argv.argc - 1;
-  args = argv.args + 1;
   cmdname = argv.args[0];
-  if (grub_strcmp (cmdname, "!") == 0)
+  invert = !grub_strcmp (cmdname, "!");
+  builtin = !grub_strcmp (cmdname, "builtin");
+  if (invert || builtin)
     {
       if (argv.argc < 2 || ! argv.args[1])
 	{
@@ -979,14 +979,19 @@ grub_script_execute_cmdline (struct grub_script_cmd *cmd)
 			     N_("no command is specified"));
 	}
 
-      invert = 1;
-      argc = argv.argc - 2;
-      args = argv.args + 2;
-      cmdname = argv.args[1];
+      argc = argv.argc - (1 + invert + builtin);
+      args = argv.args + 1 + invert + builtin;
+      cmdname = argv.args[invert + builtin];
+    }
+  else
+    {
+      argc = argv.argc - 1;
+      args = argv.args + 1;
     }
   /* Allow user functions to override built in commands. */
-  func = grub_script_function_find (cmdname);
-  if (! func)
+  if (! builtin)
+    func = grub_script_function_find (cmdname);
+  if (! func || builtin)
     {
       grub_errno = GRUB_ERR_NONE;
 
diff --git a/tests/grub_cmd_builtin.in b/tests/grub_cmd_builtin.in
new file mode 100644
index 000000000..ec753e2df
--- /dev/null
+++ b/tests/grub_cmd_builtin.in
@@ -0,0 +1,37 @@
+#! @BUILD_SHEBANG@
+set -e
+
+. "@builddir@/grub-core/modinfo.sh"
+
+function hook_insmod {
+  @builddir@/grub-shell <<EOF
+insmod test
+function insmod {
+  if [ "\$1" != "parttool" ]; then
+    builtin insmod "\$1"
+  fi
+}
+insmod "$1"
+lsmod
+EOF
+}
+
+lsmod_original_file=`mktemp "${TMPDIR:-/tmp}/tmp.lsmod_original.XXXXXXXXXX"` || exit 1
+lsmod_hooked_file=`mktemp "${TMPDIR:-/tmp}/tmp.lsmod_hooked.XXXXXXXXXX"` || exit 1
+
+echo 'insmod test; insmod luks; lsmod' | @builddir@/grub-shell >$lsmod_original_file
+hook_insmod luks >$lsmod_hooked_file
+
+if ! cmp $lsmod_original_file $lsmod_hooked_file; then
+  echo "lsmod output not identical:"
+  diff -u $lsmod_original_file $lsmod_hooked_file
+  exit 1
+fi
+
+
+hook_insmod parttool >$lsmod_hooked_file
+
+if grep -q ^parttool $lsmod_hooked_file; then
+  echo "parttool module was inserted, but should not have been"
+  exit 1
+fi
-- 
2.27.0


