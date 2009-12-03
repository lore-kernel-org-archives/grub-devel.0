Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NGGwY-0002lj-9i
	for mharc-grub-devel@gnu.org; Thu, 03 Dec 2009 14:02:22 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NGGwW-0002lD-WC
	for grub-devel@gnu.org; Thu, 03 Dec 2009 14:02:21 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NGGwW-0002kc-D4
	for grub-devel@gnu.org; Thu, 03 Dec 2009 14:02:20 -0500
Received: from [199.232.76.173] (port=36309 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NGGwW-0002kX-90
	for grub-devel@gnu.org; Thu, 03 Dec 2009 14:02:20 -0500
Received: from 74-93-104-97-washington.hfc.comcastbusiness.net
	([74.93.104.97]:32939 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1NGGwV-000818-U1
	for grub-devel@gnu.org; Thu, 03 Dec 2009 14:02:20 -0500
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id B06E524C5DC;
	Thu,  3 Dec 2009 11:02:18 -0800 (PST)
Date: Thu, 03 Dec 2009 11:02:18 -0800 (PST)
Message-Id: <20091203.110218.244112962.davem@davemloft.net>
To: grub-devel@gnu.org, phcoder@gmail.com
From: David Miller <davem@davemloft.net>
In-Reply-To: <4B17A04D.20505@gmail.com>
References: <20091203.021729.127643119.davem@davemloft.net>
	<4B17A04D.20505@gmail.com>
X-Mailer: Mew version 6.2 on Emacs 23.1 / Mule 6.0 (HANACHIRUSATO)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=iso-2022-jp-2
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: 
Subject: Re: [PATCH]: Fix sparc64 build...
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 03 Dec 2009 19:02:21 -0000

From: Vladimir 'φ-coder/phcoder' Serbinenko <phcoder@gmail.com>
Date: Thu, 03 Dec 2009 12:26:05 +0100

> Hello, nice to see you again.
> David Miller wrote:
>> So I finally am about to have enough time to start looking into
>> sparc64 support again.
>>
>>   
> 
>> And, surprise!  The trunk doesn't even build. :-)
>>   
> Committed.

Thanks.

> BTW in experimental we merged sparc64's and i386's grub-install. Do
> you think it would make sense to merge some other tools as well?

Maybe.  I made a lot of changes when I cribbed the i386 versions,
and made some cleanups as well, but some portions should be sharable.


