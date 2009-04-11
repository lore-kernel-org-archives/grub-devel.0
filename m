Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lsbhn-0000aT-1o
	for mharc-grub-devel@gnu.org; Sat, 11 Apr 2009 07:49:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lsbhk-0000Zk-AB
	for grub-devel@gnu.org; Sat, 11 Apr 2009 07:49:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lsbhj-0000ZJ-Je
	for grub-devel@gnu.org; Sat, 11 Apr 2009 07:48:59 -0400
Received: from [199.232.76.173] (port=39312 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lsbhi-0000Yz-E7
	for grub-devel@gnu.org; Sat, 11 Apr 2009 07:48:59 -0400
Received: from [74.93.104.97] (port=37218 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1Lsbhh-0003cY-U0
	for grub-devel@gnu.org; Sat, 11 Apr 2009 07:48:58 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id A4DC235C12A;
	Sat, 11 Apr 2009 04:48:48 -0700 (PDT)
Date: Sat, 11 Apr 2009 04:48:48 -0700 (PDT)
Message-Id: <20090411.044848.183598331.davem@davemloft.net>
To: grub-devel@gnu.org, okuji@enbug.org
From: David Miller <davem@davemloft.net>
In-Reply-To: <200904111919.49761.okuji@enbug.org>
References: <20090411.010829.45951849.davem@davemloft.net>
	<200904111919.49761.okuji@enbug.org>
X-Mailer: Mew version 6.2.51 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: 
Subject: Re: [PATCH]: grub: Fix handling of long printf arguments on 64-bit.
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
X-List-Received-Date: Sat, 11 Apr 2009 11:49:00 -0000

From: "Yoshinori K. Okuji" <okuji@enbug.org>
Date: Sat, 11 Apr 2009 19:19:49 +0900

> On Saturday 11 April 2009 17:08:29 David Miller wrote:
>> The grub printf code tries to treat 'long' and 'int' the same,
>> that doesn't work on (most) 64-bit platforms.
> 
> Right. Good finding.

Committed.  Thanks for reviewing.


