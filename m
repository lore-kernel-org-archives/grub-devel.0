Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LlYjD-00075Z-DI
	for mharc-grub-devel@gnu.org; Sun, 22 Mar 2009 21:13:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LlYjC-00075T-6e
	for grub-devel@gnu.org; Sun, 22 Mar 2009 21:13:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LlYjA-00075H-PJ
	for grub-devel@gnu.org; Sun, 22 Mar 2009 21:13:20 -0400
Received: from [199.232.76.173] (port=56512 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LlYjA-00075E-JP
	for grub-devel@gnu.org; Sun, 22 Mar 2009 21:13:20 -0400
Received: from [74.93.104.97] (port=40927 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1LlYjA-0000wm-7d
	for grub-devel@gnu.org; Sun, 22 Mar 2009 21:13:20 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 666E1C8D986;
	Sun, 22 Mar 2009 18:13:08 -0700 (PDT)
Date: Sun, 22 Mar 2009 18:13:08 -0700 (PDT)
Message-Id: <20090322.181308.135919853.davem@davemloft.net>
To: phcoder@gmail.com
From: David Miller <davem@davemloft.net>
In-Reply-To: <49C6C0E2.7020308@gmail.com>
References: <49C61E3D.3040901@gmail.com>
	<20090322.153022.233646325.davem@davemloft.net>
	<49C6C0E2.7020308@gmail.com>
X-Mailer: Mew version 6.1 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: grub-devel@gnu.org
Subject: Re: GRUB device names wrt. ieee1275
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
X-List-Received-Date: Mon, 23 Mar 2009 01:13:22 -0000

From: phcoder <phcoder@gmail.com>
Date: Sun, 22 Mar 2009 23:51:14 +0100

> You could do it the way similar to how it's done on i386-pc:
> jmp use_hardcoded
> <code to retrieve boot block path>
> use_hardcoded:
> And then the grub-setup tool nops out the first jump if stage2
> resides on a disk different than where bootblock is

Sure we could do that.

But I'm trying to figure out why to bother with this if I
already have all of the (tested) logic and infrastructure to
fill in the device path already?

It just seems like another case in the matrix which needs to
be tested, and can thus go wrong.


