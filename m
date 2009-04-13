Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LtSfC-0005q6-QZ
	for mharc-grub-devel@gnu.org; Mon, 13 Apr 2009 16:21:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LtSfB-0005pV-7I
	for grub-devel@gnu.org; Mon, 13 Apr 2009 16:21:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LtSfA-0005p9-II
	for grub-devel@gnu.org; Mon, 13 Apr 2009 16:21:52 -0400
Received: from [199.232.76.173] (port=58748 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LtSfA-0005p2-Bw
	for grub-devel@gnu.org; Mon, 13 Apr 2009 16:21:52 -0400
Received: from [74.93.104.97] (port=52880 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1LtSfA-0003l2-1I
	for grub-devel@gnu.org; Mon, 13 Apr 2009 16:21:52 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 28F6535C4AE;
	Mon, 13 Apr 2009 13:21:42 -0700 (PDT)
Date: Mon, 13 Apr 2009 13:21:42 -0700 (PDT)
Message-Id: <20090413.132142.10870337.davem@davemloft.net>
To: grub-devel@gnu.org, phcoder@gmail.com
From: David Miller <davem@davemloft.net>
In-Reply-To: <49E2FEA5.5070501@gmail.com>
References: <20090413.000804.228953610.davem@davemloft.net>
	<49E2FEA5.5070501@gmail.com>
X-Mailer: Mew version 6.2.51 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: 
Subject: Re: [PATCH]: grub: Add sparc64 Linux kernel loader support.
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
X-List-Received-Date: Mon, 13 Apr 2009 20:21:53 -0000

From: phcoder <phcoder@gmail.com>
Date: Mon, 13 Apr 2009 10:58:13 +0200

> Really nice. I have no way of testing it but if it works it means that
> sparc64 port now has real life. We could even proclaim April, the 13th
> the annual GRUB2 SPARC64 day

Not really.

None of the openfirmware path handling changes are in,
as well as the sparc64 ieee1275 installation tools.

The port is only halfway there, at best.


