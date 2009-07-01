Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MM1pX-0001zl-PN
	for mharc-grub-devel@gnu.org; Wed, 01 Jul 2009 11:34:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MM1pW-0001z7-Eq
	for grub-devel@gnu.org; Wed, 01 Jul 2009 11:34:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MM1pR-0001wN-P7
	for grub-devel@gnu.org; Wed, 01 Jul 2009 11:34:38 -0400
Received: from [199.232.76.173] (port=56707 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MM1pR-0001wB-DG
	for grub-devel@gnu.org; Wed, 01 Jul 2009 11:34:33 -0400
Received: from c60.cesmail.net ([216.154.195.49]:13201)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MM1pQ-0001NT-Sx
	for grub-devel@gnu.org; Wed, 01 Jul 2009 11:34:33 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 01 Jul 2009 11:34:31 -0400
Received: from mj.roinet.com (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id 43E4234C6D
	for <grub-devel@gnu.org>; Wed,  1 Jul 2009 11:41:58 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
Date: Wed, 01 Jul 2009 11:34:29 -0400
Message-ID: <20090701153429.21771.3959.stgit@mj.roinet.com>
User-Agent: StGIT/0.14.3
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: [PATCH] Fix compilation of utilities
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
X-List-Received-Date: Wed, 01 Jul 2009 15:34:38 -0000

ChangeLog:

	* util/misc.c: Move grub_reboot() and grub_halt() ...
	* util/grub-emu.c: ... here.  Make main_env static.
	* include/grub/util/misc.h: Remove main_env.
---

 include/grub/util/misc.h |    1 -
 util/grub-emu.c          |   18 +++++++++++++++++-
 util/misc.c              |   16 ----------------
 3 files changed, 17 insertions(+), 18 deletions(-)

diff --git a/include/grub/util/misc.h b/include/grub/util/misc.h
index af7cb2d..6a93ab0 100644
--- a/include/grub/util/misc.h
+++ b/include/grub/util/misc.h
@@ -38,7 +38,6 @@
 
 extern char *progname;
 extern int verbosity;
-extern jmp_buf main_env;
 
 void grub_util_warn (const char *fmt, ...);
 void grub_util_info (const char *fmt, ...);
diff --git a/util/grub-emu.c b/util/grub-emu.c
index c133dbe..31365f3 100644
--- a/util/grub-emu.c
+++ b/util/grub-emu.c
@@ -40,7 +40,7 @@
 #include <grub_emu_init.h>
 
 /* Used for going back to the main function.  */
-jmp_buf main_env;
+static jmp_buf main_env;
 
 /* Store the prefix specified by an argument.  */
 static char *prefix = 0;
@@ -69,6 +69,22 @@ grub_arch_dl_relocate_symbols (grub_dl_t mod, void *ehdr)
 }
 
 void
+grub_reboot (void)
+{
+  longjmp (main_env, 1);
+}
+
+void
+grub_halt (
+#ifdef GRUB_MACHINE_PCBIOS
+	   int no_apm __attribute__ ((unused))
+#endif
+	   )
+{
+  grub_reboot ();
+}
+
+void
 grub_machine_init (void)
 {
 }
diff --git a/util/misc.c b/util/misc.c
index 2d00390..f615a42 100644
--- a/util/misc.c
+++ b/util/misc.c
@@ -439,19 +439,3 @@ fail:
 }
 
 #endif /* __MINGW32__ */
-
-void
-grub_reboot (void)
-{
-  longjmp (main_env, 1);
-}
-
-void
-grub_halt (
-#ifdef GRUB_MACHINE_PCBIOS
-	   int no_apm __attribute__ ((unused))
-#endif
-	   )
-{
-  grub_reboot ();
-}


