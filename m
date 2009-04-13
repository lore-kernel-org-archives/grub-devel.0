Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LtAcT-0008M6-5y
	for mharc-grub-devel@gnu.org; Sun, 12 Apr 2009 21:05:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LtAcR-0008Jn-Fc
	for grub-devel@gnu.org; Sun, 12 Apr 2009 21:05:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LtAcQ-0008JG-2O
	for grub-devel@gnu.org; Sun, 12 Apr 2009 21:05:50 -0400
Received: from [199.232.76.173] (port=43065 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LtAcP-0008JD-Tv
	for grub-devel@gnu.org; Sun, 12 Apr 2009 21:05:49 -0400
Received: from [74.93.104.97] (port=41573 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>)
	id 1LtAcO-0002BT-Et; Sun, 12 Apr 2009 21:05:48 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 7D741C8C0DD;
	Sun, 12 Apr 2009 18:05:39 -0700 (PDT)
Date: Sun, 12 Apr 2009 18:05:39 -0700 (PDT)
Message-Id: <20090412.180539.96121757.davem@davemloft.net>
To: grub-devel@gnu.org, proski@gnu.org
From: David Miller <davem@davemloft.net>
In-Reply-To: <1239571182.14481.20.camel@ct>
References: <1239508413.6491.11.camel@mj>
	<20090412.005834.202946486.davem@davemloft.net>
	<1239571182.14481.20.camel@ct>
X-Mailer: Mew version 6.2.51 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: 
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
X-List-Received-Date: Mon, 13 Apr 2009 01:05:52 -0000

From: Pavel Roskin <proski@gnu.org>
Date: Sun, 12 Apr 2009 17:19:42 -0400

> On Sun, 2009-04-12 at 00:58 -0700, David Miller wrote:
> 
>> > Actually, changes to configure.ac affect other users as well.  Users of
>> > other architectures would have to run those checks.
>> 
>> And what kind of problems would that cause?  The symbols would
>> not be found, the test wouldn't pass, and other platforms don't
>> use the resulting config.h defines as well.  Only the sparc64
>> build uses this stuff.
> 
> The only problem that it will slow down the configure script.

This is not a serious issue.  The configure run is very compact
and efficient and my changes aren't going to materially change
this in any way whatsoever.

> By the way, the checks for those functions should be done with the
> target compiler, that is after the second occurrence of CC="$TARGET_CC"
> in configure.ac.

Sure, I can fix that.


