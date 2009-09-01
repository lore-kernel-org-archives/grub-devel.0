Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mibma-0000fl-Px
	for mharc-grub-devel@gnu.org; Tue, 01 Sep 2009 18:24:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MibmY-0000eb-3S
	for grub-devel@gnu.org; Tue, 01 Sep 2009 18:24:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MibmX-0000e9-HN
	for grub-devel@gnu.org; Tue, 01 Sep 2009 18:24:53 -0400
Received: from [199.232.76.173] (port=32918 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MibmX-0000e3-9w
	for grub-devel@gnu.org; Tue, 01 Sep 2009 18:24:53 -0400
Received: from 74-93-104-97-washington.hfc.comcastbusiness.net
	([74.93.104.97]:48506 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1MibmW-0006IV-Mc
	for grub-devel@gnu.org; Tue, 01 Sep 2009 18:24:53 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 2F33AC8C405;
	Tue,  1 Sep 2009 15:25:04 -0700 (PDT)
Date: Tue, 01 Sep 2009 15:25:03 -0700 (PDT)
Message-Id: <20090901.152503.161631309.davem@davemloft.net>
To: grub-devel@gnu.org, phcoder@gmail.com
From: David Miller <davem@davemloft.net>
In-Reply-To: <d7ead6de0909011002q2c71c9fau57d7a76729b7b917@mail.gmail.com>
References: <d7ead6de0909010712h441e45a5t967f053b0327b39b@mail.gmail.com>
	<ca0f59980909010719w1996577fj455563f98a6a8e4b@mail.gmail.com>
	<d7ead6de0909011002q2c71c9fau57d7a76729b7b917@mail.gmail.com>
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
X-List-Received-Date: Tue, 01 Sep 2009 22:24:54 -0000

From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 1 Sep 2009 19:02:39 +0200

> Even if it's not so I still think dropping support for old building
> environments is a good thing since it decreases bug possibilities
> and so maintainance work too.

It also decreases your testing base.

I think this change is short-sighted.

If anything, only make this restriction on x86 platforms,
which is the only place where this issue even happens.


