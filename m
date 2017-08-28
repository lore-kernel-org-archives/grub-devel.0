Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dmPE5-00083p-2O
	for mharc-grub-devel@gnu.org; Mon, 28 Aug 2017 14:57:33 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47864)
	by lists.gnu.org with esmtp (Exim 4.71) (envelope-from <ps@pks.im>)
	id 1dmPE2-000826-GY
	for grub-devel@gnu.org; Mon, 28 Aug 2017 14:57:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ps@pks.im>) id 1dmPDx-0003O8-Kd
	for grub-devel@gnu.org; Mon, 28 Aug 2017 14:57:30 -0400
Received: from out2-smtp.messagingengine.com ([66.111.4.26]:46765)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <ps@pks.im>) id 1dmPDx-0003Nj-FW
	for grub-devel@gnu.org; Mon, 28 Aug 2017 14:57:25 -0400
Received: from compute1.internal (compute1.nyi.internal [10.202.2.41])
	by mailout.nyi.internal (Postfix) with ESMTP id 0CB3F21544;
	Mon, 28 Aug 2017 14:57:25 -0400 (EDT)
Received: from frontend1 ([10.202.2.160])
	by compute1.internal (MEProxy); Mon, 28 Aug 2017 14:57:25 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:date:from:message-id:subject:to
	:x-me-sender:x-me-sender:x-sasl-enc:x-sasl-enc; s=fm1; bh=iYNNjB
	YTgBMp39vHp4YY73W7H30hRsoorxfOIIOjq7E=; b=YleXLcaCv7IpJMRd929tlq
	RkFHWrfsEn9Zj07aGW+4bp52NqsscGQu30jnxkxabH+nFTxJtgvNoS0wN0DiJFlv
	2TKf1uRhYPah5ecfEJBQIv51OMOSi9bNr9kLSpHwkItwJzh++vFMaCvNKu0kw3N0
	65GvfvXR+WHgf2cJHAzyq6dpFi81W+snqWd17hjQYTTPmuOGnRbnrP6QLKjm3qPn
	HpZW3OYXkDHqZTvXpqAse4yvcYU3eR5tHKY70WHjoogWL6lViqhUFA8f7jQ/g2CI
	8T9ONm7hCJXURHPaelNXsWCQB9asyKI444kptk1Z25nU24mNnNstm9f4S3qC3fSg
	==
X-ME-Sender: <xms:lWekWZzLZE1MLA93q75AhWblktF7_DVUUBF9g72dhnG0l_j0V8KEUQ>
X-Sasl-enc: xV83kzUjntvXWP/337kZ6AcMSLMjSl3dZ9pDdsqNPEMq 1503946644
Received: from localhost (x4e34960a.dyn.telefonica.de [78.52.150.10])
	by mail.messagingengine.com (Postfix) with ESMTPA id 8EBF37FA1C;
	Mon, 28 Aug 2017 14:57:24 -0400 (EDT)
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Patrick Steinhardt <ps@pks.im>
Subject: [PATCH] unix exec: avoid atexit handlers when child exits
Date: Mon, 28 Aug 2017 20:57:19 +0200
Message-Id: <9c10e081472221f2481eba2f627cb778790b6a9b.1503946610.git.ps@pks.im>
X-Mailer: git-send-email 2.14.1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 66.111.4.26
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
X-List-Received-Date: Mon, 28 Aug 2017 18:57:31 -0000

The `grub_util_exec_redirect_all` helper function can be used to
spawn an executable and redirect its output to some files. After calling
`fork()`, the parent will wait for the child to terminate with
`waitpid()` while the child prepares its file descriptors, environment
and finally calls `execvp()`. If something in the children's setup
fails, it will stop by calling `exit(127)`.

Calling `exit()` will cause any function registered via `atexit()` to be
executed, which is usually the wrong thing to do in a child. And
actually, one can easily observe faulty behaviour on musl-based systems
without modprobe(8) installed: executing `grub-install --help` will call
`grub_util_exec_redirect_all` with "modprobe", which obviously fails if
modprobe(8) is not installed. Due to the child now exiting and invoking
the `atexit()` handlers, it will clean up some data structures of the
parent and cause it to be deadlocked in the `waitpid()` syscall.

The issue can easily be fixed by calling `_exit(127)` instead, which is
especially designed to be called when the atexit-handlers should not be
executed.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 grub-core/osdep/unix/exec.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/grub-core/osdep/unix/exec.c b/grub-core/osdep/unix/exec.c
index 935ff120e..db3259f65 100644
--- a/grub-core/osdep/unix/exec.c
+++ b/grub-core/osdep/unix/exec.c
@@ -99,7 +99,7 @@ grub_util_exec_redirect_all (const char *const *argv, const char *stdin_file,
 	{
 	  fd = open (stdin_file, O_RDONLY);
 	  if (fd < 0)
-	    exit (127);
+	    _exit (127);
 	  dup2 (fd, STDIN_FILENO);
 	  close (fd);
 	}
@@ -108,7 +108,7 @@ grub_util_exec_redirect_all (const char *const *argv, const char *stdin_file,
 	{
 	  fd = open (stdout_file, O_WRONLY | O_CREAT, 0700);
 	  if (fd < 0)
-	    exit (127);
+	    _exit (127);
 	  dup2 (fd, STDOUT_FILENO);
 	  close (fd);
 	}
@@ -117,7 +117,7 @@ grub_util_exec_redirect_all (const char *const *argv, const char *stdin_file,
 	{
 	  fd = open (stderr_file, O_WRONLY | O_CREAT, 0700);
 	  if (fd < 0)
-	    exit (127);
+	    _exit (127);
 	  dup2 (fd, STDERR_FILENO);
 	  close (fd);
 	}
@@ -126,7 +126,7 @@ grub_util_exec_redirect_all (const char *const *argv, const char *stdin_file,
       setenv ("LC_ALL", "C", 1);
 
       execvp ((char *) argv[0], (char **) argv);
-      exit (127);
+      _exit (127);
     }
   waitpid (pid, &status, 0);
   if (!WIFEXITED (status))
-- 
2.14.1


