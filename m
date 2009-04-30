Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LzLMf-0001iz-6n
	for mharc-grub-devel@gnu.org; Wed, 29 Apr 2009 21:47:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LzLMd-0001iT-3B
	for grub-devel@gnu.org; Wed, 29 Apr 2009 21:47:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LzLMc-0001i9-Cx
	for grub-devel@gnu.org; Wed, 29 Apr 2009 21:47:02 -0400
Received: from [199.232.76.173] (port=60830 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LzLMc-0001i2-17
	for grub-devel@gnu.org; Wed, 29 Apr 2009 21:47:02 -0400
Received: from 74-93-104-97-washington.hfc.comcastbusiness.net
	([74.93.104.97]:60393 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1LzLMa-0008Mj-Rj
	for grub-devel@gnu.org; Wed, 29 Apr 2009 21:47:01 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 05935C8C183
	for <grub-devel@gnu.org>; Wed, 29 Apr 2009 18:28:54 -0700 (PDT)
Date: Wed, 29 Apr 2009 18:28:53 -0700 (PDT)
Message-Id: <20090429.182853.74953994.davem@davemloft.net>
To: grub-devel@gnu.org
From: David Miller <davem@davemloft.net>
X-Mailer: Mew version 6.2.51 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: [PATCH]: Missing newline at end of file.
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
X-List-Received-Date: Thu, 30 Apr 2009 01:47:03 -0000


The build had been warning about this for a few weeks now,
I finnaly got annoyed enough to fix it :-)

Committed.

2009-04-29  David S. Miller  <davem@davemloft.net>

	* normal/command.c: Add missing newline at end of file.

diff --git a/normal/command.c b/normal/command.c
index 863d45f..3296515 100644
--- a/normal/command.c
+++ b/normal/command.c
@@ -67,4 +67,4 @@ grub_command_execute (char *cmdline, int interactive)
     grub_set_more (0);
 
   return ret;
-}
\ No newline at end of file
+}


