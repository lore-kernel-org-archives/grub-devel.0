Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NHSJW-00046N-Os
	for mharc-grub-devel@gnu.org; Sun, 06 Dec 2009 20:22:58 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NHSJT-00044u-6x
	for grub-devel@gnu.org; Sun, 06 Dec 2009 20:22:55 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NHSJS-00044i-1x
	for grub-devel@gnu.org; Sun, 06 Dec 2009 20:22:54 -0500
Received: from [199.232.76.173] (port=52099 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NHSJR-00044a-PC
	for grub-devel@gnu.org; Sun, 06 Dec 2009 20:22:53 -0500
Received: from 74-93-104-97-washington.hfc.comcastbusiness.net
	([74.93.104.97]:36241 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1NHSJS-0004q2-1F
	for grub-devel@gnu.org; Sun, 06 Dec 2009 20:22:54 -0500
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 3FB1524C6E2;
	Sun,  6 Dec 2009 17:22:52 -0800 (PST)
Date: Sun, 06 Dec 2009 17:22:52 -0800 (PST)
Message-Id: <20091206.172252.144134315.davem@davemloft.net>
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
X-List-Received-Date: Mon, 07 Dec 2009 01:22:55 -0000

From: Robert Millan <rmh@aybabtu.com>
Date: Sun, 6 Dec 2009 14:10:26 +0100

> grub-mkconfig generates a grub.cfg that relies on UUIDs instead
> of hardcoding, etc.

Well, for one thing I don't use initrd's for my Linux kernels,
therefore specifying root devices via UUIDs isn't going to work.


