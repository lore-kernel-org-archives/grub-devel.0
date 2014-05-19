Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WmHCb-0000Qe-5S
	for mharc-grub-devel@gnu.org; Mon, 19 May 2014 02:37:37 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41904)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <development@efficientek.com>) id 1WmHCR-0000MP-TX
	for grub-devel@gnu.org; Mon, 19 May 2014 02:37:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <development@efficientek.com>) id 1WmHCK-0004oQ-Dg
	for grub-devel@gnu.org; Mon, 19 May 2014 02:37:27 -0400
Received: from mail-oa0-f49.google.com ([209.85.219.49]:58323)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <development@efficientek.com>) id 1WmHCK-0004nS-91
	for grub-devel@gnu.org; Mon, 19 May 2014 02:37:20 -0400
Received: by mail-oa0-f49.google.com with SMTP id eb12so5661488oac.22
	for <grub-devel@gnu.org>; Sun, 18 May 2014 23:37:19 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:mime-version
	:content-type:content-transfer-encoding;
	bh=6eXbvU8M/XwvwLdqzjLWSyAN23JtpksDLajCL6LqgmA=;
	b=jAq3042voxzkl89h595bbFBEFakpdCs0MVapzbCeRoabBUC3bsSexAs/Okcqvwx2BD
	b6E0hmPFgCrJFixspYtI5QZC9kysdm3mKVqMNJsAZtfRViZ8fmCNJ3vNGlHlYnWzsg2S
	3DFB7fU+sTpk5193tddGGGGnhPm+10U2oANaxbsieqfXkGYdl4gWCZ/qorW8Hyt533ET
	7t6eFBmIod3iH2YbviYcz+jBJ6VGbaq0iAM4Vb4spm3FftVMKVhZG8tEjNLPIHBfoUpM
	iNk521O1zdD6lcn98eXWwDv0xY/DLjIZRtZcjM/QUft8eHPTjr5Y5bvCmG5ytJd8XXXw
	D+IQ==
X-Gm-Message-State: ALoCoQlTcxxX1cEPR0hKgCvH6uYsPqFDyJWMOxgY1/V/re4CVpIWEegk81+he63j2QDb8hz/LkHb
X-Received: by 10.60.62.9 with SMTP id u9mr638935oer.81.1400481439328;
	Sun, 18 May 2014 23:37:19 -0700 (PDT)
Received: from crass-Ideapad-Z570 (cpe-70-117-77-21.austin.res.rr.com.
	[70.117.77.21]) by mx.google.com with ESMTPSA id
	ut8sm30409940obc.22.2014.05.18.23.37.18 for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Sun, 18 May 2014 23:37:18 -0700 (PDT)
Date: Mon, 19 May 2014 01:37:15 -0500
From: Glenn Washburn <development@efficientek.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH] Allow user-defined functions to override builtins.
Message-ID: <20140519013715.1e36d215@crass-Ideapad-Z570>
X-Mailer: Claws Mail 3.9.3 (GTK+ 2.24.20; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.219.49
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 19 May 2014 06:37:35 -0000

Currently, builtin commands take precedence over user-defined
functions.  This patch reverses that precedence, so that users can
"override" builtin commands.  Builtin commands may be accessed by
issuing the command prefixed by an '@' character.

My motivation for this change is to hook insmod in loaded configfiles
which set $prefix to a different location than desired.  If there are
any changes needed to help get this functionality included, please let
me know.

Glenn

---
 grub-core/script/execute.c | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/grub-core/script/execute.c b/grub-core/script/execute.c
index afd5513..0769151 100644
--- a/grub-core/script/execute.c
+++ b/grub-core/script/execute.c
@@ -941,14 +941,15 @@ grub_script_execute_cmdline (struct
grub_script_cmd *cmd) args = argv.args + 2;
       cmdname = argv.args[1];
     }
-  grubcmd = grub_command_find (cmdname);
-  if (! grubcmd)
+  /* Allow user functions to override built in commands. */
+  func = grub_script_function_find (cmdname);
+  if (! func)
     {
       grub_errno = GRUB_ERR_NONE;
 
-      /* It's not a GRUB command, try all functions.  */
-      func = grub_script_function_find (cmdname);
-      if (! func)
+      /* It's not a function, check if GRUB command.  */
+      grubcmd = grub_command_find ((cmdname[0] ==
'@')?(cmdname+1):cmdname);
+      if (! grubcmd)
 	{
 	  /* As a last resort, try if it is an assignment.  */
 	  char *assign = grub_strdup (cmdname);
@@ -977,7 +978,9 @@ grub_script_execute_cmdline (struct grub_script_cmd
*cmd) }
 
   /* Execute the GRUB command or function.  */
-  if (grubcmd)
+  if (func)
+    ret = grub_script_function_call (func, argc, args);
+  else
     {
       if (grub_extractor_level && !(grubcmd->flags
 				    & GRUB_COMMAND_FLAG_EXTRACTOR))
@@ -990,8 +993,6 @@ grub_script_execute_cmdline (struct grub_script_cmd
*cmd) else
 	ret = (grubcmd->func) (grubcmd, argc, args);
     }
-  else
-    ret = grub_script_function_call (func, argc, args);
 
   if (invert)
     {
-- 
1.8.3.2


