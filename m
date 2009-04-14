Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LtecQ-0000S6-SN
	for mharc-grub-devel@gnu.org; Tue, 14 Apr 2009 05:07:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LtecN-0000Rm-Mn
	for grub-devel@gnu.org; Tue, 14 Apr 2009 05:07:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LtecN-0000RZ-Bw
	for grub-devel@gnu.org; Tue, 14 Apr 2009 05:07:47 -0400
Received: from [199.232.76.173] (port=57767 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LtecN-0000RW-4x
	for grub-devel@gnu.org; Tue, 14 Apr 2009 05:07:47 -0400
Received: from [74.93.104.97] (port=41356 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1LtecM-0008O5-IU
	for grub-devel@gnu.org; Tue, 14 Apr 2009 05:07:46 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id A6937C8C1AC
	for <grub-devel@gnu.org>; Tue, 14 Apr 2009 02:07:37 -0700 (PDT)
Date: Tue, 14 Apr 2009 02:07:37 -0700 (PDT)
Message-Id: <20090414.020737.204205334.davem@davemloft.net>
To: grub-devel@gnu.org
From: David Miller <davem@davemloft.net>
In-Reply-To: <20090414.015300.182574272.davem@davemloft.net>
References: <1239674082.14603.6.camel@mj> <49E454B8.7060800@verizon.net>
	<20090414.015300.182574272.davem@davemloft.net>
X-Mailer: Mew version 6.2.51 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: grub-fstest build issue in grub2-r2071 +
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
X-List-Received-Date: Tue, 14 Apr 2009 09:07:48 -0000

From: David Miller <davem@davemloft.net>
Date: Tue, 14 Apr 2009 01:53:00 -0700 (PDT)

> From: John Stanley <jpsinthemix@verizon.net>
> Date: Tue, 14 Apr 2009 05:17:44 -0400
> 
>> An update: I looked at the change between r2077 and r2104 and it looks
>> like the relevant code is util/hostdisk.c; I've attached a patch that
>> appears to fix the problem.
> 
> Sorry about that bug.
> 
> I did test that patch, I wonder why it worked for me :-)

I commited your fix with some minor coding style fixes.

Thanks!


