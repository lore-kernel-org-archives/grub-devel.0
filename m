Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LsTd1-0008Im-Ap
	for mharc-grub-devel@gnu.org; Fri, 10 Apr 2009 23:11:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LsTcx-0008IV-VT
	for grub-devel@gnu.org; Fri, 10 Apr 2009 23:11:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LsTcw-0008Hx-K1
	for grub-devel@gnu.org; Fri, 10 Apr 2009 23:11:30 -0400
Received: from [199.232.76.173] (port=36024 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LsTcw-0008Hs-Fa
	for grub-devel@gnu.org; Fri, 10 Apr 2009 23:11:30 -0400
Received: from [74.93.104.97] (port=54898 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1LsTcw-0005MH-5K
	for grub-devel@gnu.org; Fri, 10 Apr 2009 23:11:30 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id C016F35C12A;
	Fri, 10 Apr 2009 20:11:20 -0700 (PDT)
Date: Fri, 10 Apr 2009 20:11:20 -0700 (PDT)
Message-Id: <20090410.201120.209028258.davem@davemloft.net>
To: grub-devel@gnu.org, mrabran@linux.vnet.ibm.com
From: David Miller <davem@davemloft.net>
In-Reply-To: <1239318043.3478.11.camel@localhost>
References: <20090407.170327.247321919.davem@davemloft.net>
	<20090409.140532.24918882.davem@davemloft.net>
	<1239318043.3478.11.camel@localhost>
X-Mailer: Mew version 6.2.51 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: 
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
X-List-Received-Date: Sat, 11 Apr 2009 03:11:32 -0000

From: Manoel Rebelo Abranches <mrabran@linux.vnet.ibm.com>
Date: Thu, 09 Apr 2009 20:00:43 -0300

> This patch is ok. it shouldn't be int.

Committed, thanks.


