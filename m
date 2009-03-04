Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LehEG-0007nr-EH
	for mharc-grub-devel@gnu.org; Tue, 03 Mar 2009 21:53:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LehEC-0007m6-CL
	for grub-devel@gnu.org; Tue, 03 Mar 2009 21:53:00 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LehE9-0007kh-PX
	for grub-devel@gnu.org; Tue, 03 Mar 2009 21:52:58 -0500
Received: from [199.232.76.173] (port=33222 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LehE9-0007kZ-GI
	for grub-devel@gnu.org; Tue, 03 Mar 2009 21:52:57 -0500
Received: from [74.93.104.97] (port=55352 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1LehE8-00044v-Sn
	for grub-devel@gnu.org; Tue, 03 Mar 2009 21:52:57 -0500
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id CC60535C04E
	for <grub-devel@gnu.org>; Tue,  3 Mar 2009 18:15:08 -0800 (PST)
Date: Tue, 03 Mar 2009 18:15:08 -0800 (PST)
Message-Id: <20090303.181508.53165554.davem@davemloft.net>
To: grub-devel@gnu.org
From: David Miller <davem@davemloft.net>
X-Mailer: Mew version 6.1 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: [PATCH 0/7]: Get sparc building again.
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
X-List-Received-Date: Wed, 04 Mar 2009 02:53:01 -0000


Here is a series of patches that fix the most obvious sparc bugs and
get the grub2 tree building again.

I have code for boot/ that will implement the sparc boot blocks and
things of that nature, but that will come later.

First things first, let's get it to actually build. :)


