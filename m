Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LtG6l-0000CU-BV
	for mharc-grub-devel@gnu.org; Mon, 13 Apr 2009 02:57:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LtG6j-0000AX-RM
	for grub-devel@gnu.org; Mon, 13 Apr 2009 02:57:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LtG6j-0000A3-Ad
	for grub-devel@gnu.org; Mon, 13 Apr 2009 02:57:29 -0400
Received: from [199.232.76.173] (port=43982 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LtG6j-00009q-35
	for grub-devel@gnu.org; Mon, 13 Apr 2009 02:57:29 -0400
Received: from mx20.gnu.org ([199.232.41.8]:15703)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <davem@davemloft.net>) id 1LtG6i-0001wN-9a
	for grub-devel@gnu.org; Mon, 13 Apr 2009 02:57:28 -0400
Received: from [74.93.104.97] (helo=sunset.davemloft.net)
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1LtG6h-0007GZ-DP
	for grub-devel@gnu.org; Mon, 13 Apr 2009 02:57:27 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id A7D0F35C4AC
	for <grub-devel@gnu.org>; Sun, 12 Apr 2009 23:56:11 -0700 (PDT)
Date: Sun, 12 Apr 2009 23:56:11 -0700 (PDT)
Message-Id: <20090412.235611.12718373.davem@davemloft.net>
To: grub-devel@gnu.org
From: David Miller <davem@davemloft.net>
X-Mailer: Mew version 6.2.51 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-kernel: by mx20.gnu.org: Linux 2.6 (newer, 3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: grub: Eliminate recursive reads of the same device in
 grub_dl_load_file().
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 13 Apr 2009 06:57:30 -0000


Openfirmware block device drivers do not allow for multiple concurrent
opens of the same device.  It simply does not work.

Fortunately grub doesn't actually need to do this, it just happens
to do so.  Here is the fix for the case of module dependency handling.

The other case that hits this problem is in the FS_UUID support code.
I have patches later which will fix that case too, but that one is a
little more involved as we have to fix some bugs in the the ieee1275
devalias iterator first (for one, it doesn't stop when the callback
returns non-zero as every other iterator in grub2 does).

2009-04-12  David S. Miller  <davem@davemloft.net>

	* kern/dl.c (grub_dl_load_file): Close file immediately when
	we are done using it.
---
 kern/dl.c |   28 +++++++++++++++++++---------
 1 files changed, 19 insertions(+), 9 deletions(-)

diff --git a/kern/dl.c b/kern/dl.c
index bc21403..458ad58 100644
--- a/kern/dl.c
+++ b/kern/dl.c
@@ -584,7 +584,7 @@ grub_dl_load_core (void *addr, grub_size_t size)
 grub_dl_t
 grub_dl_load_file (const char *filename)
 {
-  grub_file_t file;
+  grub_file_t file = NULL;
   grub_ssize_t size;
   void *core = 0;
   grub_dl_t mod = 0;
@@ -596,21 +596,31 @@ grub_dl_load_file (const char *filename)
   size = grub_file_size (file);
   core = grub_malloc (size);
   if (! core)
-    goto failed;
+    {
+      grub_file_close (file);
+      return 0;
+    }
 
   if (grub_file_read (file, core, size) != (int) size)
-    goto failed;
+    {
+      grub_file_close (file);
+      grub_free (core);
+      return 0;
+    }
+
+  /* We must close this before we try to process dependencies.
+     Some disk backends do not handle gracefully multiple concurrent
+     opens of the same device.  */
+  grub_file_close (file);
 
   mod = grub_dl_load_core (core, size);
   if (! mod)
-    goto failed;
+    {
+      grub_free (core);
+      return 0;
+    }
   
   mod->ref_count = 0;
-
- failed:
-  grub_file_close (file);
-  grub_free (core);
-
   return mod;
 }
 
-- 
1.6.2.3



