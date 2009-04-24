Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LxKBw-0000BN-LE
	for mharc-grub-devel@gnu.org; Fri, 24 Apr 2009 08:07:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LxKBu-00009V-IN
	for grub-devel@gnu.org; Fri, 24 Apr 2009 08:07:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LxKBt-00008y-CO
	for grub-devel@gnu.org; Fri, 24 Apr 2009 08:07:38 -0400
Received: from [199.232.76.173] (port=33034 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LxKBt-00008s-7Z
	for grub-devel@gnu.org; Fri, 24 Apr 2009 08:07:37 -0400
Received: from [74.93.104.97] (port=51430 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1LxKBr-0003BU-N9
	for grub-devel@gnu.org; Fri, 24 Apr 2009 08:07:36 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 4081835C00D
	for <grub-devel@gnu.org>; Fri, 24 Apr 2009 05:07:28 -0700 (PDT)
Date: Fri, 24 Apr 2009 05:07:28 -0700 (PDT)
Message-Id: <20090424.050728.58949317.davem@davemloft.net>
To: grub-devel@gnu.org
From: David Miller <davem@davemloft.net>
In-Reply-To: <20090423.033318.128983507.davem@davemloft.net>
References: <20090423.033318.128983507.davem@davemloft.net>
X-Mailer: Mew version 6.2.51 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH]: grub: Fix ieee1275 iteraters to stop when hook()
 returns non-zero.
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
X-List-Received-Date: Fri, 24 Apr 2009 12:07:38 -0000

From: David Miller <davem@davemloft.net>
Date: Thu, 23 Apr 2009 03:33:18 -0700 (PDT)

> 2009-04-23  David S. Miller  <davem@davemloft.net>
> 
> 	* disk/ieee1275/nand.c (grub_nand_iterate): Return
> 	grub_devalias_iterate() result instead of unconditional 0.
> 	* disk/ieee1275/ofdisk.c (grub_ofdisk_iterate): Likewise.
> 	Also, capture hook return value, either directly or via
> 	grub_children_iterate(), and propagate to caller.
> 	* include/grub/ieee1275/ieee1275.h (grub_devalias_iterate,
> 	grub_children_iterate): Return value is now 'int' instead of
> 	'grub_err_t'.
> 	* kern/ieee1275/openfw.c (grub_children_iterate): Fix to behave
> 	like a proper iterator, stopping when hooks return non-zero.
> 	(grub_devalias_iterate): Likewise.

Committed.


