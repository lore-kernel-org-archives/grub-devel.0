Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LwZEu-0003ZD-2h
	for mharc-grub-devel@gnu.org; Wed, 22 Apr 2009 05:59:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LwZEs-0003Yn-0p
	for grub-devel@gnu.org; Wed, 22 Apr 2009 05:59:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LwZEq-0003YK-GU
	for grub-devel@gnu.org; Wed, 22 Apr 2009 05:59:32 -0400
Received: from [199.232.76.173] (port=47187 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LwZEq-0003YG-BC
	for grub-devel@gnu.org; Wed, 22 Apr 2009 05:59:32 -0400
Received: from [74.93.104.97] (port=48329 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1LwZEp-00069I-Np
	for grub-devel@gnu.org; Wed, 22 Apr 2009 05:59:32 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 763C0C8C1B0
	for <grub-devel@gnu.org>; Wed, 22 Apr 2009 02:59:23 -0700 (PDT)
Date: Wed, 22 Apr 2009 02:59:23 -0700 (PDT)
Message-Id: <20090422.025923.216855998.davem@davemloft.net>
To: grub-devel@gnu.org
From: David Miller <davem@davemloft.net>
In-Reply-To: <20090419.172454.193715137.davem@davemloft.net>
References: <20090419.172454.193715137.davem@davemloft.net>
X-Mailer: Mew version 6.2.51 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH]: grub: Handle the case where the root node has
 size-cells but not address-cells.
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
X-List-Received-Date: Wed, 22 Apr 2009 09:59:34 -0000

From: David Miller <davem@davemloft.net>
Date: Sun, 19 Apr 2009 17:24:54 -0700 (PDT)

> 2009-04-19  David S. Miller  <davem@davemloft.net>
> 
> 	* kern/ieee1275/mmap.c (grub_machine_mmap_iterate): If size_cells
> 	is larger than address_cells, use that value for address_cells too.

Committed.


