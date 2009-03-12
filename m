Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LhlXN-0003ec-8R
	for mharc-grub-devel@gnu.org; Thu, 12 Mar 2009 10:05:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LhlXL-0003eB-JO
	for grub-devel@gnu.org; Thu, 12 Mar 2009 10:05:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LhlXK-0003da-8c
	for grub-devel@gnu.org; Thu, 12 Mar 2009 10:05:26 -0400
Received: from [199.232.76.173] (port=41820 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LhlXK-0003dX-53
	for grub-devel@gnu.org; Thu, 12 Mar 2009 10:05:26 -0400
Received: from [74.93.104.97] (port=53678 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1LhlXJ-0003U0-J3
	for grub-devel@gnu.org; Thu, 12 Mar 2009 10:05:25 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 6DB48C8D973;
	Thu, 12 Mar 2009 07:05:12 -0700 (PDT)
Date: Thu, 12 Mar 2009 07:05:12 -0700 (PDT)
Message-Id: <20090312.070512.194325653.davem@davemloft.net>
To: phcoder@gmail.com
From: David Miller <davem@davemloft.net>
In-Reply-To: <49B91197.6050008@gmail.com>
References: <49B90C69.60703@gmail.com>
	<20090312.062628.260166400.davem@davemloft.net>
	<49B91197.6050008@gmail.com>
X-Mailer: Mew version 6.1 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: grub-devel@gnu.org
Subject: Re: ELF bugfixes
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
X-List-Received-Date: Thu, 12 Mar 2009 14:05:28 -0000

From: phcoder <phcoder@gmail.com>
Date: Thu, 12 Mar 2009 14:43:51 +0100

> Actually what I was doing now was discussing. If we don't discuss we
> may everyone create our own fork. I previously had problems because
> some of the structures in headers didn't have proper alignment
> attribute. My problem was that grub2 didn't load solaris
> kernel. Further it revealed that the problem wasn't the
> attributes. I fixed the problem (see the rest of my patch) however I
> decided to submit also that part to prevent potential problems in
> the future. If you're expert with ELF format and say that this part
> will never be needed, it's ok with me but please stay respectful and
> discuss instead of accusing.

Your type attribute changes look arbitrary because you do not attach
appropriate detailed descriptions as to why you are making them.

They really aren't needed on any system.

If you require them to get things working, there is likely a problem
elsehwere.


