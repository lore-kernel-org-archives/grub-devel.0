Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LgmVa-0003cI-5k
	for mharc-grub-devel@gnu.org; Mon, 09 Mar 2009 16:55:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LgmVW-0003bS-8b
	for grub-devel@gnu.org; Mon, 09 Mar 2009 16:55:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LgmVV-0003aW-1p
	for grub-devel@gnu.org; Mon, 09 Mar 2009 16:55:29 -0400
Received: from [199.232.76.173] (port=37245 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LgmVU-0003aO-Tq
	for grub-devel@gnu.org; Mon, 09 Mar 2009 16:55:28 -0400
Received: from [74.93.104.97] (port=50745 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1LgmVU-0007UQ-45
	for grub-devel@gnu.org; Mon, 09 Mar 2009 16:55:28 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 541BEC8D971;
	Mon,  9 Mar 2009 13:55:14 -0700 (PDT)
Date: Mon, 09 Mar 2009 13:55:14 -0700 (PDT)
Message-Id: <20090309.135514.137659930.davem@davemloft.net>
To: grub-devel@gnu.org, kevin@lacqui.com
From: David Miller <davem@davemloft.net>
In-Reply-To: <49B567F2.3080903@lacqui.com>
References: <49B5471E.4060007@lacqui.com> <1236622187.3486.1.camel@fz.local>
	<49B567F2.3080903@lacqui.com>
X-Mailer: Mew version 6.1 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: 
Subject: Re: Parser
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
X-List-Received-Date: Mon, 09 Mar 2009 20:55:30 -0000

From: Kevin Lacquement <kevin@lacqui.com>
Date: Mon, 09 Mar 2009 12:03:14 -0700

> If we do that, though, we'll still need to create wrapper headers
> for the headers that flex #includes.  Also, does grub depend on gcc,
> or will it work with other C compilers?  I'd like to avoid adding a
> dependency on a specific compiler if the dep doesn't already exist.

Such a dependency already exists, to be honest.

From GCC extensions such as type and function attributes to exporting
libgcc internal symbols, there is a hard dependency on GCC and I doubt
that's going away any time soon.


