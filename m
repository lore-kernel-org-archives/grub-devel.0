Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LrJK3-0003wO-7Q
	for mharc-grub-devel@gnu.org; Tue, 07 Apr 2009 17:59:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LrJK0-0003vt-EW
	for grub-devel@gnu.org; Tue, 07 Apr 2009 17:59:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LrJJz-0003vd-BH
	for grub-devel@gnu.org; Tue, 07 Apr 2009 17:59:07 -0400
Received: from [199.232.76.173] (port=46110 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LrJJz-0003va-5L
	for grub-devel@gnu.org; Tue, 07 Apr 2009 17:59:07 -0400
Received: from [74.93.104.97] (port=35770 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1LrJJy-0004Ii-O8
	for grub-devel@gnu.org; Tue, 07 Apr 2009 17:59:06 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id B162335C12A
	for <grub-devel@gnu.org>; Tue,  7 Apr 2009 14:58:55 -0700 (PDT)
Date: Tue, 07 Apr 2009 14:58:55 -0700 (PDT)
Message-Id: <20090407.145855.166757615.davem@davemloft.net>
To: grub-devel@gnu.org
From: David Miller <davem@davemloft.net>
In-Reply-To: <20090401.171451.174796544.davem@davemloft.net>
References: <20090401.171451.174796544.davem@davemloft.net>
X-Mailer: Mew version 6.2.51 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH]: Fix sparc64's grub_arch_sync_caches()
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
X-List-Received-Date: Tue, 07 Apr 2009 21:59:09 -0000

From: David Miller <davem@davemloft.net>
Date: Wed, 01 Apr 2009 17:14:51 -0700 (PDT)

> 
> 1) Window save was done wrongly, but no matter we don't even
>    need to allocate a register window for such a simple routine,
>    there are enough registers available to do this
> 
> 2) 'flush' operates on at least 8 bytes at a time, as defined
>    by V9, so 8 byte align the extremities of the region and
>    iterate 8 bytes at a time
> 
> 2009-04-01 David S. Miller <davem@davemloft.net>
> 
> 	* kern/sparc64/cache.S: Fix grub_arch_sync_caches implementation.

Ping?


