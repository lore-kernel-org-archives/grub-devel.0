Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LrLGW-00029G-CW
	for mharc-grub-devel@gnu.org; Tue, 07 Apr 2009 20:03:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LrLGU-000292-Ke
	for grub-devel@gnu.org; Tue, 07 Apr 2009 20:03:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LrLGU-00028e-3H
	for grub-devel@gnu.org; Tue, 07 Apr 2009 20:03:38 -0400
Received: from [199.232.76.173] (port=46359 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LrLGT-00028b-S3
	for grub-devel@gnu.org; Tue, 07 Apr 2009 20:03:37 -0400
Received: from [74.93.104.97] (port=34157 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1LrLGT-0007Yj-CE
	for grub-devel@gnu.org; Tue, 07 Apr 2009 20:03:37 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id C75D6C8D936
	for <grub-devel@gnu.org>; Tue,  7 Apr 2009 17:03:27 -0700 (PDT)
Date: Tue, 07 Apr 2009 17:03:27 -0700 (PDT)
Message-Id: <20090407.170327.247321919.davem@davemloft.net>
To: grub-devel@gnu.org
From: David Miller <davem@davemloft.net>
X-Mailer: Mew version 6.2.51 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: [PATCH]: grub: Fix type of 'actual' size arguments to ieee1275
 interfaces.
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
X-List-Received-Date: Wed, 08 Apr 2009 00:03:38 -0000


The 'actual' argument to various ieee1275 functions is of type
"grub_ssize_t" but several spots were erroneously using "int".

This happens to work on powerpc but does not on sparc64.

2009-04-07  David S. Miller  <davem@davemloft.net>

	* kern/ieee1275/init.c (grub_machine_init): Make 'actual' grub_ssize_t.
	* kern/ieee1275/openfw.c (grub_children_iterate): Likewise.
	(grub_devalias_iterate): Likewise.
---
 kern/ieee1275/init.c   |    2 +-
 kern/ieee1275/openfw.c |    4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/kern/ieee1275/init.c b/kern/ieee1275/init.c
index d345ba2..27783cc 100644
--- a/kern/ieee1275/init.c
+++ b/kern/ieee1275/init.c
@@ -213,7 +213,7 @@ void
 grub_machine_init (void)
 {
   char args[256];
-  int actual;
+  grub_ssize_t actual;
 
   grub_ieee1275_init ();
 
diff --git a/kern/ieee1275/openfw.c b/kern/ieee1275/openfw.c
index 4c8cc6a..d70c3ba 100644
--- a/kern/ieee1275/openfw.c
+++ b/kern/ieee1275/openfw.c
@@ -53,7 +53,7 @@ grub_children_iterate (char *devpath,
       char childname[64];
       char fullname[64];
       struct grub_ieee1275_devalias alias;
-      int actual;
+      grub_ssize_t actual;
 
       if (grub_ieee1275_get_property (child, "device_type", &childtype,
 				      sizeof childtype, &actual))
@@ -86,7 +86,7 @@ grub_devalias_iterate (int (*hook) (struct grub_ieee1275_devalias *alias))
 {
   grub_ieee1275_phandle_t aliases;
   char aliasname[32];
-  int actual;
+  grub_ssize_t actual;
   struct grub_ieee1275_devalias alias;
 
   if (grub_ieee1275_finddevice ("/aliases", &aliases))
-- 
1.6.2.2



