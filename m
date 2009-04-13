Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LtFiA-0000ez-Uk
	for mharc-grub-devel@gnu.org; Mon, 13 Apr 2009 02:32:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LtFi9-0000dS-7O
	for grub-devel@gnu.org; Mon, 13 Apr 2009 02:32:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LtFi7-0000cv-Iz
	for grub-devel@gnu.org; Mon, 13 Apr 2009 02:32:04 -0400
Received: from [199.232.76.173] (port=44641 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LtFi7-0000cm-GI
	for grub-devel@gnu.org; Mon, 13 Apr 2009 02:32:03 -0400
Received: from [74.93.104.97] (port=51633 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1LtFi7-00008R-4g
	for grub-devel@gnu.org; Mon, 13 Apr 2009 02:32:03 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 1450635C4AC
	for <grub-devel@gnu.org>; Sun, 12 Apr 2009 23:31:54 -0700 (PDT)
Date: Sun, 12 Apr 2009 23:31:53 -0700 (PDT)
Message-Id: <20090412.233153.239743519.davem@davemloft.net>
To: grub-devel@gnu.org
From: David Miller <davem@davemloft.net>
In-Reply-To: <1239599209.4166.12.camel@ct>
References: <1239571182.14481.20.camel@ct>
	<20090412.180539.96121757.davem@davemloft.net>
	<1239599209.4166.12.camel@ct>
X-Mailer: Mew version 6.2.51 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH]: Fix fs modules on sparc64 build with newer gcc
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
X-List-Received-Date: Mon, 13 Apr 2009 06:32:05 -0000

From: Pavel Roskin <proski@gnu.org>
Date: Mon, 13 Apr 2009 01:06:49 -0400

> On Sun, 2009-04-12 at 18:05 -0700, David Miller wrote:
> 
>> > By the way, the checks for those functions should be done with the
>> > target compiler, that is after the second occurrence of CC="$TARGET_CC"
>> > in configure.ac.
>> 
>> Sure, I can fix that.
> 
> Thanks!

I've committed this fix.


