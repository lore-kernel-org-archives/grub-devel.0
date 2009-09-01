Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mibkc-0008A1-DK
	for mharc-grub-devel@gnu.org; Tue, 01 Sep 2009 18:22:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mibka-00089O-UT
	for grub-devel@gnu.org; Tue, 01 Sep 2009 18:22:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MibkZ-00088q-I5
	for grub-devel@gnu.org; Tue, 01 Sep 2009 18:22:52 -0400
Received: from [199.232.76.173] (port=39044 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MibkZ-00088l-9C
	for grub-devel@gnu.org; Tue, 01 Sep 2009 18:22:51 -0400
Received: from 74-93-104-97-washington.hfc.comcastbusiness.net
	([74.93.104.97]:48504 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1MibkY-0005v7-Nw
	for grub-devel@gnu.org; Tue, 01 Sep 2009 18:22:51 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 20D39C8C405;
	Tue,  1 Sep 2009 15:23:01 -0700 (PDT)
Date: Tue, 01 Sep 2009 15:23:01 -0700 (PDT)
Message-Id: <20090901.152301.07080588.davem@davemloft.net>
To: grub-devel@gnu.org, phcoder@gmail.com
From: David Miller <davem@davemloft.net>
In-Reply-To: <d7ead6de0909010712h441e45a5t967f053b0327b39b@mail.gmail.com>
References: <d7ead6de0909010644v72251ee3j4d015dfad253d1bd@mail.gmail.com>
	<ca0f59980909010704l4d8bee3ewfa723212c0999c88@mail.gmail.com>
	<d7ead6de0909010712h441e45a5t967f053b0327b39b@mail.gmail.com>
X-Mailer: Mew version 6.2.51 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: 
Subject: Re: Require at least gcc 4.2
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
X-List-Received-Date: Tue, 01 Sep 2009 22:22:53 -0000

From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 1 Sep 2009 16:12:20 +0200

> Even if gcc<4.2 seem to work ok I think we shouldn't waste resources
> on it and officially declare a minimal requirement ("you're free to go
> under requirement but don't post bugreports if you do")

You're making it such that I won't be able to do development on my
main sparc development machine, which is using gcc-4.1.3

In my view, this is going a bit overboard as a method to address this
problem.


