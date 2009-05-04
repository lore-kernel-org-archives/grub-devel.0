Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M174Y-0007GK-L8
	for mharc-grub-devel@gnu.org; Mon, 04 May 2009 18:55:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M174X-0007Ft-GG
	for grub-devel@gnu.org; Mon, 04 May 2009 18:55:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M174W-0007Fd-Ru
	for grub-devel@gnu.org; Mon, 04 May 2009 18:55:41 -0400
Received: from [199.232.76.173] (port=36991 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M174W-0007FX-N4
	for grub-devel@gnu.org; Mon, 04 May 2009 18:55:40 -0400
Received: from 74-93-104-97-washington.hfc.comcastbusiness.net
	([74.93.104.97]:60982 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1M174W-0007h6-9d
	for grub-devel@gnu.org; Mon, 04 May 2009 18:55:40 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 0A6AF35C00F
	for <grub-devel@gnu.org>; Mon,  4 May 2009 15:55:34 -0700 (PDT)
Date: Mon, 04 May 2009 15:55:33 -0700 (PDT)
Message-Id: <20090504.155533.58518593.davem@davemloft.net>
To: grub-devel@gnu.org
From: David Miller <davem@davemloft.net>
X-Mailer: Mew version 6.2.51 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: [PATCH]: Fix sparc64 build.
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
X-List-Received-Date: Mon, 04 May 2009 22:55:41 -0000


Please be more careful people.

2009-05-04  David S. Miller  <davem@davemloft.net>

	* conf/sparc64-ieee1275.rmk: Fix build due to missing '\'.

--- conf/sparc64-ieee1275.rmk	(revision 2184)
+++ conf/sparc64-ieee1275.rmk	(revision 2187)
@@ -113,12 +113,12 @@
 	kern/device.c kern/disk.c kern/dl.c kern/elf.c kern/env.c	\
 	kern/err.c kern/file.c kern/fs.c kern/loader.c kern/main.c	\
 	kern/misc.c kern/parser.c kern/partition.c kern/reader.c	\
-	kern/rescue_reader.c kern/rescue_parser.c
+	kern/rescue_reader.c kern/rescue_parser.c			\
 	kern/term.c fs/fshelp.c						\
 	kern/list.c kern/handler.c					\
 	lib/arg.c normal/cmdline.c 					\
 	normal/completion.c		 				\
-	normal/main.c normal/menu.c 			\
+	normal/main.c normal/menu.c 					\
 	normal/menu_text.c						\
 	normal/menu_entry.c normal/menu_viewer.c normal/misc.c 		\
 	normal/color.c							\


