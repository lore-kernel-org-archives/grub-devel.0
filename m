Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NRDF1-0005dc-9d
	for mharc-grub-devel@gnu.org; Sat, 02 Jan 2010 18:18:39 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NRDEz-0005dD-EH
	for grub-devel@gnu.org; Sat, 02 Jan 2010 18:18:37 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NRDEu-0005Xq-QH
	for grub-devel@gnu.org; Sat, 02 Jan 2010 18:18:37 -0500
Received: from [199.232.76.173] (port=59621 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NRDEu-0005Xi-Ly
	for grub-devel@gnu.org; Sat, 02 Jan 2010 18:18:32 -0500
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:51286
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1NRDEu-0001y5-8c
	for grub-devel@gnu.org; Sat, 02 Jan 2010 18:18:32 -0500
Received: from pinux (unknown [192.168.0.78])
	by mail.pina.cat (Postfix) with ESMTPA id D6CDF2894B244
	for <grub-devel@gnu.org>; Sun,  3 Jan 2010 00:18:30 +0100 (CET)
Received: by pinux (Postfix, from userid 1000)
	id D76AB9682; Sun,  3 Jan 2010 00:18:29 +0100 (CET)
Date: Sun, 3 Jan 2010 00:18:29 +0100
From: Carles Pina i Estany <carles@pina.cat>
To: grub-devel@gnu.org
Message-ID: <20100102231829.GA31808@pina.cat>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="bp/iNruPH9dso1Pn"
Content-Disposition: inline
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: change strings main window
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 02 Jan 2010 23:18:37 -0000


--bp/iNruPH9dso1Pn
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline


Hi,

Main window says "Press enter to boot the selected OS".

Problems:
a) not all entries are booting an OS (e.g. change colors)
b) Grub usually loads a Kernel, not an OS
c) (I thought to change because this one): some users maybe doesn't know
what "OS" means

Find a patch that re-words it a bit and makes more accurate.

-- 
Carles Pina i Estany
	http://pinux.info

--bp/iNruPH9dso1Pn
Content-Type: text/x-diff; charset=us-ascii
Content-Disposition: attachment; filename="change_text.patch"

=== modified file 'ChangeLog'
--- ChangeLog	2010-01-02 15:19:57 +0000
+++ ChangeLog	2010-01-02 23:08:06 +0000
@@ -1,3 +1,7 @@
+2010-01-03  Carles Pina i Estany  <carles@pina.cat>
+
+	* normal/menu_text.c (print_message): Change messages.
+
 2010-01-02  Colin Watson  <cjwatson@ubuntu.com>
 
 	* term/i386/pc/at_keyboard.c

=== modified file 'normal/menu_text.c'
--- normal/menu_text.c	2010-01-01 17:58:00 +0000
+++ normal/menu_text.c	2010-01-02 23:08:00 +0000
@@ -214,7 +214,7 @@ entry is highlighted.\n");
 
       grub_free (msg_translated);
 
-      grub_print_message_indented (_("Press enter to boot the selected OS, \
+      grub_print_message_indented (_("Press enter to select an option, \
 \'e\' to edit the commands before booting or \'c\' for a command-line.\n"), STANDARD_MARGIN, STANDARD_MARGIN);
 
       if (nested)
@@ -385,7 +385,7 @@ static void
 print_timeout (int timeout, int offset)
 {
   const char *msg =
-    _("The highlighted entry will be booted automatically in %ds.");
+    _("The highlighted entry will be selected automatically in %ds.");
 
   grub_gotoxy (0, GRUB_TERM_HEIGHT - 3);
 


--bp/iNruPH9dso1Pn--


