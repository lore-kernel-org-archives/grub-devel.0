Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C71yH-0004np-KN
	for mharc-grub-devel@gnu.org; Mon, 13 Sep 2004 21:19:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C71yF-0004nR-Jk
	for grub-devel@gnu.org; Mon, 13 Sep 2004 21:18:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C71yE-0004nA-4j
	for grub-devel@gnu.org; Mon, 13 Sep 2004 21:18:59 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C71yE-0004mt-1F
	for grub-devel@gnu.org; Mon, 13 Sep 2004 21:18:58 -0400
Received: from [207.217.120.228] (helo=mynah.mail.pas.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C71s4-0004oX-GC
	for grub-devel@gnu.org; Mon, 13 Sep 2004 21:12:36 -0400
Received: from bi01p1.co.us.ibm.com ([32.97.110.142] helo=[10.0.0.2])
	by mynah.mail.pas.earthlink.net with asmtp (Exim 4.34)
	id 1C71s3-0001vc-US
	for grub-devel@gnu.org; Mon, 13 Sep 2004 18:12:36 -0700
Mime-Version: 1.0 (Apple Message framework v619)
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-Id: <29337B5F-05EB-11D9-8F77-000A95A0560C@penguinppc.org>
Content-Type: multipart/mixed; boundary=Apple-Mail-23-853038145
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Mon, 13 Sep 2004 20:12:35 -0500
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79b10a4eef8a6b66a8f4887c8a6bb309be350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 32.97.110.142
Subject: [ppc patch] add "enter" command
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
X-List-Received-Date: Tue, 14 Sep 2004 01:18:59 -0000


--Apple-Mail-23-853038145
Content-Transfer-Encoding: 7bit
Content-Type: text/plain;
	charset=US-ASCII;
	format=flowed

This command allows one to drop from the Grub prompt to the Open 
Firmware prompt, then resume Grub again. This is very very useful to 
inspect the state of the device tree, or run the "reset-all" command 
(reboot).

Resuming Grub may not work until future memory-related patches are 
committed; on Old World I was unable to resume until it mysteriously 
started working as I worked on other code. But even so, I believe this 
it is still useful to allow the user to reboot the system.

2004-09-13	Hollis Blanchard	<hollis@penguinppc.org>

	* boot/powerpc/ieee1275/ieee1275.c (grub_ieee1275_enter): New function.
	* include/grub/powerpc/ieee1275/ieee1275.h (grub_ieee1275_enter): New 
prototype.
	* kern/powerpc/ieee1275/init.c (enter_command): New function.
	(grub_machine_init): call grub_register_command for the new command.

-Hollis

--Apple-Mail-23-853038145
Content-Transfer-Encoding: 7bit
Content-Type: application/octet-stream; x-unix-mode=0644;
	name="03-ppc-enter.diff"
Content-Disposition: attachment;
	filename=03-ppc-enter.diff

Index: boot/powerpc/ieee1275/ieee1275.c
===================================================================
RCS file: /cvsroot/grub/grub2/boot/powerpc/ieee1275/ieee1275.c,v
retrieving revision 1.3
diff -u -r1.3 ieee1275.c
--- boot/powerpc/ieee1275/ieee1275.c	27 Jul 2004 17:47:37 -0000	1.3
+++ boot/powerpc/ieee1275/ieee1275.c	14 Sep 2004 00:33:16 -0000
@@ -348,6 +349,20 @@
 }
 
 int
+grub_ieee1275_enter (void)
+{
+  struct enter_args {
+    struct grub_ieee1275_common_hdr common;
+  } args;
+
+  INIT_IEEE1275_COMMON (&args.common, "enter", 0, 0);
+
+  if (IEEE1275_CALL_ENTRY_FN (&args) == -1)
+    return -1;
+  return 0;
+}
+
+int
 grub_ieee1275_exit (void)
 {
   struct exit_args {
Index: include/grub/powerpc/ieee1275/ieee1275.h
===================================================================
RCS file: /cvsroot/grub/grub2/include/grub/powerpc/ieee1275/ieee1275.h,v
retrieving revision 1.3
diff -u -r1.3 ieee1275.h
--- include/grub/powerpc/ieee1275/ieee1275.h	27 Jul 2004 17:47:37 -0000	1.3
+++ include/grub/powerpc/ieee1275/ieee1275.h	14 Sep 2004 00:33:16 -0000
@@ -78,6 +79,7 @@
 				      grub_ieee1275_phandle_t *result);
 int EXPORT_FUNC(grub_ieee1275_parent) (grub_ieee1275_phandle_t node,
 				       grub_ieee1275_phandle_t *result);
+int EXPORT_FUNC(grub_ieee1275_enter) (void);
 int EXPORT_FUNC(grub_ieee1275_exit) (void);
 int EXPORT_FUNC(grub_ieee1275_open) (char *node,
 				     grub_ieee1275_ihandle_t *result);
Index: kern/powerpc/ieee1275/init.c
===================================================================
RCS file: /cvsroot/grub/grub2/kern/powerpc/ieee1275/init.c,v
retrieving revision 1.4
diff -u -r1.4 init.c
--- kern/powerpc/ieee1275/init.c	27 Jul 2004 17:47:37 -0000	1.4
+++ kern/powerpc/ieee1275/init.c	14 Sep 2004 00:33:16 -0000
@@ -28,6 +28,7 @@
 #include <grub/fs.h>
 #include <grub/setjmp.h>
 #include <grub/env.h>
+#include <grub/misc.h>
 
 void grub_ofdisk_init (void);
 void grub_console_init (void);
@@ -43,6 +44,16 @@
   for (;;);
 }
 
+grub_err_t
+enter_command (struct grub_arg_list *state __attribute__ ((unused)),
+	       int argc __attribute__ ((unused)),
+	       char **args __attribute__ ((unused)))
+{
+  grub_printf("Run 'go' to resume GRUB.\n");
+  grub_ieee1275_enter();
+  return 0;
+}
+
 void
 grub_machine_init (void)
 {
@@ -64,6 +75,9 @@
   grub_linux_normal_init ();
   grub_ofdisk_init ();
   grub_console_init ();
+
+  grub_register_command ("enter", enter_command, GRUB_COMMAND_FLAG_BOTH,
+			 "enter", "Drop into Open Firmware.", 0);
 }
 
 int

--Apple-Mail-23-853038145--



