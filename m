Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LteOG-0003l4-GM
	for mharc-grub-devel@gnu.org; Tue, 14 Apr 2009 04:53:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LteOE-0003kw-ON
	for grub-devel@gnu.org; Tue, 14 Apr 2009 04:53:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LteOE-0003kk-7p
	for grub-devel@gnu.org; Tue, 14 Apr 2009 04:53:10 -0400
Received: from [199.232.76.173] (port=41146 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LteOE-0003kh-4b
	for grub-devel@gnu.org; Tue, 14 Apr 2009 04:53:10 -0400
Received: from [74.93.104.97] (port=54878 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1LteOD-0006lI-No
	for grub-devel@gnu.org; Tue, 14 Apr 2009 04:53:09 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 96E31C8C1B0;
	Tue, 14 Apr 2009 01:53:00 -0700 (PDT)
Date: Tue, 14 Apr 2009 01:53:00 -0700 (PDT)
Message-Id: <20090414.015300.182574272.davem@davemloft.net>
To: grub-devel@gnu.org, jpsinthemix@verizon.net
From: David Miller <davem@davemloft.net>
In-Reply-To: <49E454B8.7060800@verizon.net>
References: <49E3E185.3040609@verizon.net> <1239674082.14603.6.camel@mj>
	<49E454B8.7060800@verizon.net>
X-Mailer: Mew version 6.2.51 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: 
Subject: Re: grub-fstest build issue in grub2-r2071 +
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
X-List-Received-Date: Tue, 14 Apr 2009 08:53:10 -0000

From: John Stanley <jpsinthemix@verizon.net>
Date: Tue, 14 Apr 2009 05:17:44 -0400

> An update: I looked at the change between r2077 and r2104 and it looks
> like the relevant code is util/hostdisk.c; I've attached a patch that
> appears to fix the problem.

Sorry about that bug.

I did test that patch, I wonder why it worked for me :-)


