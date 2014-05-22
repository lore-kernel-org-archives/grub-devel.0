Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WnMm9-00021S-Vh
	for mharc-grub-devel@gnu.org; Thu, 22 May 2014 02:46:49 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54106)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <development@efficientek.com>) id 1WnMm1-0001tF-Ki
	for grub-devel@gnu.org; Thu, 22 May 2014 02:46:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <development@efficientek.com>) id 1WnMls-0000Zo-Dq
	for grub-devel@gnu.org; Thu, 22 May 2014 02:46:41 -0400
Received: from mail-ob0-f182.google.com ([209.85.214.182]:53605)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <development@efficientek.com>) id 1WnMls-0000Ze-97
	for grub-devel@gnu.org; Thu, 22 May 2014 02:46:32 -0400
Received: by mail-ob0-f182.google.com with SMTP id wn1so3309290obc.13
	for <grub-devel@gnu.org>; Wed, 21 May 2014 23:46:31 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:in-reply-to
	:references:mime-version:content-type:content-transfer-encoding;
	bh=VnStymD3dVsSiOeCjxiHziyCTRNaAcgVsqt8KatIcfQ=;
	b=XsvM9ox6NLiQrEqD/gOlvnQr61klEhuenS0e668fOEd79NK2c9Gc0uUs9O5hEpYpUH
	P7aRe0aqhrpnLE6widPnCwBxwtdjsb/soTboRqtQrsDIc/inHc7kXe1ifrfNtfNRoaFl
	0JAQrVGJsHmUxzLDAuOWxlaFP71TZHeh39+zO675gJ1wWHzd8Ra8OoQZryWviRASokIb
	M2dmbqUFNW2EXRfOfoMmMwGgTdSiw55x6RXOz1Xv5Qo3m90rMQOeOoaOKDkBmc7YtEBU
	UP47rQEf4dPnpmacMHh4AbBgBnJUSEj70dcfQBGJ7Jl2t/OgzDq/FT+BcWSrcTKGFjjg
	fSIw==
X-Gm-Message-State: ALoCoQk+CEg9hExWzOswlb9i7+I5Tmq5p/UebYqp8g1mohl4l7laRub9ZqfCNZk/gzaGbFh2WefF
X-Received: by 10.182.33.6 with SMTP id n6mr56323326obi.48.1400741191672;
	Wed, 21 May 2014 23:46:31 -0700 (PDT)
Received: from crass-Ideapad-Z570 (cpe-70-117-77-21.austin.res.rr.com.
	[70.117.77.21])
	by mx.google.com with ESMTPSA id z8sm67596044oey.5.2014.05.21.23.46.00
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Wed, 21 May 2014 23:46:01 -0700 (PDT)
Date: Thu, 22 May 2014 01:45:56 -0500
From: Glenn Washburn <development@efficientek.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 2/2] Allow user-defined functions to override builtins.
	[take 2]
Message-ID: <20140522014556.56fb3df7@crass-Ideapad-Z570>
In-Reply-To: <20140522014412.1919b6b3@crass-Ideapad-Z570>
References: <20140522014412.1919b6b3@crass-Ideapad-Z570>
X-Mailer: Claws Mail 3.9.3 (GTK+ 2.24.20; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.214.182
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
X-List-Received-Date: Thu, 22 May 2014 06:46:49 -0000

This is implements the builtin pseudo-command.

---
 grub-core/script/execute.c | 25 +++++++++++++++++++++----
 1 file changed, 21 insertions(+), 4 deletions(-)

diff --git a/grub-core/script/execute.c b/grub-core/script/execute.c
index 857f8c6..2dbc17f 100644
--- a/grub-core/script/execute.c
+++ b/grub-core/script/execute.c
@@ -917,6 +917,7 @@ grub_script_execute_cmdline (struct grub_script_cmd
*cmd) int argc;
   char **args;
   int invert;
+  int builtin;
   struct grub_script_argv argv = { 0, 0, 0 };
 
   /* Lookup the command.  */
@@ -924,6 +925,7 @@ grub_script_execute_cmdline (struct grub_script_cmd
*cmd) return grub_errno;
 
   invert = 0;
+  builtin = 0;
   argc = argv.argc - 1;
   args = argv.args + 1;
   cmdname = argv.args[0];
@@ -937,12 +939,27 @@ grub_script_execute_cmdline (struct
grub_script_cmd *cmd) }
 
       invert = 1;
-      argc = argv.argc - 2;
-      args = argv.args + 2;
-      cmdname = argv.args[1];
+      cmdname = args[0];
+      argc--;
+      args++;
+    }
+  if (grub_strcmp (cmdname, "builtin") == 0)
+    {
+      if (argv.argc < 2 || ! argv.args[1])
+	{
+	  grub_script_argv_free (&argv);
+	  return grub_error (GRUB_ERR_BAD_ARGUMENT,
+			     N_("no command is specified"));
+	}
+
+      builtin = 1;
+      cmdname = args[0];
+      argc--;
+      args++;
     }
   /* Allow user functions to override built in commands. */
-  func = grub_script_function_find (cmdname);
+  if (! builtin)
+    func = grub_script_function_find (cmdname);
   if (! func)
     {
       grub_errno = GRUB_ERR_NONE;
-- 
1.8.3.2


