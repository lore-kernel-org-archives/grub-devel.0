Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ls1RR-0000MZ-GY
	for mharc-grub-devel@gnu.org; Thu, 09 Apr 2009 17:05:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ls1RP-0000LV-Ap
	for grub-devel@gnu.org; Thu, 09 Apr 2009 17:05:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ls1RO-0000LG-T5
	for grub-devel@gnu.org; Thu, 09 Apr 2009 17:05:43 -0400
Received: from [199.232.76.173] (port=59986 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ls1RO-0000L8-K2
	for grub-devel@gnu.org; Thu, 09 Apr 2009 17:05:42 -0400
Received: from [74.93.104.97] (port=37695 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1Ls1RO-0005kH-4q
	for grub-devel@gnu.org; Thu, 09 Apr 2009 17:05:42 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id B01FB35C4AC
	for <grub-devel@gnu.org>; Thu,  9 Apr 2009 14:05:32 -0700 (PDT)
Date: Thu, 09 Apr 2009 14:05:32 -0700 (PDT)
Message-Id: <20090409.140532.24918882.davem@davemloft.net>
To: grub-devel@gnu.org
From: David Miller <davem@davemloft.net>
In-Reply-To: <20090407.170327.247321919.davem@davemloft.net>
References: <20090407.170327.247321919.davem@davemloft.net>
X-Mailer: Mew version 6.2.51 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH]: grub: Fix type of 'actual' size arguments to ieee1275
 interfaces.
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
X-List-Received-Date: Thu, 09 Apr 2009 21:05:43 -0000

From: David Miller <davem@davemloft.net>
Date: Tue, 07 Apr 2009 17:03:27 -0700 (PDT)

> The 'actual' argument to various ieee1275 functions is of type
> "grub_ssize_t" but several spots were erroneously using "int".
> 
> This happens to work on powerpc but does not on sparc64.
> 
> 2009-04-07  David S. Miller  <davem@davemloft.net>
> 
> 	* kern/ieee1275/init.c (grub_machine_init): Make 'actual' grub_ssize_t.
> 	* kern/ieee1275/openfw.c (grub_children_iterate): Likewise.
> 	(grub_devalias_iterate): Likewise.

Ping?  Review appreciated, thanks!


