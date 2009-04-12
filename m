Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lsuiy-0004zZ-Ft
	for mharc-grub-devel@gnu.org; Sun, 12 Apr 2009 04:07:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lsuiv-0004yZ-Gk
	for grub-devel@gnu.org; Sun, 12 Apr 2009 04:07:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lsuiu-0004yN-Qt
	for grub-devel@gnu.org; Sun, 12 Apr 2009 04:07:28 -0400
Received: from [199.232.76.173] (port=35694 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lsuiu-0004yK-Ng
	for grub-devel@gnu.org; Sun, 12 Apr 2009 04:07:28 -0400
Received: from [74.93.104.97] (port=47518 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1Lsuiu-0006HK-8T
	for grub-devel@gnu.org; Sun, 12 Apr 2009 04:07:28 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 2F533C8C0DD;
	Sun, 12 Apr 2009 01:07:19 -0700 (PDT)
Date: Sun, 12 Apr 2009 01:07:19 -0700 (PDT)
Message-Id: <20090412.010719.229891360.davem@davemloft.net>
To: grub-devel@gnu.org, phcoder@gmail.com
From: David Miller <davem@davemloft.net>
In-Reply-To: <49E0EB22.4070308@gmail.com>
References: <200904111919.49761.okuji@enbug.org>
	<20090411.044848.183598331.davem@davemloft.net>
	<49E0EB22.4070308@gmail.com>
X-Mailer: Mew version 6.2.51 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: 
Subject: Re: [PATCH]: grub: Fix handling of long printf arguments on 64-bit.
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
X-List-Received-Date: Sun, 12 Apr 2009 08:07:29 -0000

From: phcoder <phcoder@gmail.com>
Date: Sat, 11 Apr 2009 21:10:26 +0200

> I do not agree with having separate grub_itoa/grub_ltoa/grub_lltoa in
> kernel where the size is critical. We should have only lltoa and use
> it in all contexts.

I look forward to your patch implementing this improvement :-)



