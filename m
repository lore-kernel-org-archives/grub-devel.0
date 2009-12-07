Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NHRMT-0002iv-6i
	for mharc-grub-devel@gnu.org; Sun, 06 Dec 2009 19:21:57 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NHRMQ-0002iS-KC
	for grub-devel@gnu.org; Sun, 06 Dec 2009 19:21:54 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NHRMO-0002i8-Io
	for grub-devel@gnu.org; Sun, 06 Dec 2009 19:21:53 -0500
Received: from [199.232.76.173] (port=50561 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NHRMO-0002i5-FM
	for grub-devel@gnu.org; Sun, 06 Dec 2009 19:21:52 -0500
Received: from 74-93-104-97-washington.hfc.comcastbusiness.net
	([74.93.104.97]:53459 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1NHRMO-0008OP-K9
	for grub-devel@gnu.org; Sun, 06 Dec 2009 19:21:52 -0500
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id D27F224C6E2;
	Sun,  6 Dec 2009 16:21:50 -0800 (PST)
Date: Sun, 06 Dec 2009 16:21:50 -0800 (PST)
Message-Id: <20091206.162150.193719844.davem@davemloft.net>
To: rmh@aybabtu.com
From: David Miller <davem@davemloft.net>
In-Reply-To: <20091206131026.GA24598@thorin>
References: <20091206.012146.124293458.davem@davemloft.net>
	<20091206131026.GA24598@thorin>
X-Mailer: Mew version 6.2 on Emacs 23.1 / Mule 6.0 (HANACHIRUSATO)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: grub-devel@gnu.org
Subject: Re: Broken common.rmk change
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
X-List-Received-Date: Mon, 07 Dec 2009 00:21:55 -0000

From: Robert Millan <rmh@aybabtu.com>
Date: Sun, 6 Dec 2009 14:10:26 +0100

> We're actually in the process of getting rid of device.map;

Meanwhile, please fix the regression you added to the tree. :-)

And I'll look into what you've mentioned to see if that kind of scheme
will work properly on Sparc.


