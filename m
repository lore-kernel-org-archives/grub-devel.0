Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LtGtr-0000da-K7
	for mharc-grub-devel@gnu.org; Mon, 13 Apr 2009 03:48:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LtGtp-0000d0-QW
	for grub-devel@gnu.org; Mon, 13 Apr 2009 03:48:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LtGto-0000cK-7t
	for grub-devel@gnu.org; Mon, 13 Apr 2009 03:48:13 -0400
Received: from [199.232.76.173] (port=41466 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LtGto-0000cH-1Q
	for grub-devel@gnu.org; Mon, 13 Apr 2009 03:48:12 -0400
Received: from [74.93.104.97] (port=35529 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1LtGtn-0006rL-Ge
	for grub-devel@gnu.org; Mon, 13 Apr 2009 03:48:11 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 44FD835C4AC;
	Mon, 13 Apr 2009 00:48:02 -0700 (PDT)
Date: Mon, 13 Apr 2009 00:48:02 -0700 (PDT)
Message-Id: <20090413.004802.156092726.davem@davemloft.net>
To: grub-devel@gnu.org, forumanarchy@gmail.com
From: David Miller <davem@davemloft.net>
In-Reply-To: <7abf96460904130040i4842c6earb0f1cc6929166ffa@mail.gmail.com>
References: <20090412.235354.211857775.davem@davemloft.net>
	<7abf96460904130040i4842c6earb0f1cc6929166ffa@mail.gmail.com>
X-Mailer: Mew version 6.2.51 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: 
Subject: Re: [PATCH]: grub: Add Sun partition support to grub-probe and
 grub-fstest.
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
X-List-Received-Date: Mon, 13 Apr 2009 07:48:14 -0000

From: Chip Panarchy <forumanarchy@gmail.com>
Date: Mon, 13 Apr 2009 17:40:22 +1000

> Hello
> 
> When you mention 'Sun Partition' what file-system are you specifying?
> 
> ZFS?
> UFS?

EXT3, but the sun "partition" support has to be there for grub tools
to even get at the filesystems at all.


