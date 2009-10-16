Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MymAZ-0007Mi-RR
	for mharc-grub-devel@gnu.org; Fri, 16 Oct 2009 08:44:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MymAX-0007Le-Ln
	for grub-devel@gnu.org; Fri, 16 Oct 2009 08:44:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MymAW-0007L1-SG
	for grub-devel@gnu.org; Fri, 16 Oct 2009 08:44:29 -0400
Received: from [199.232.76.173] (port=60377 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MymAW-0007Kw-LB
	for grub-devel@gnu.org; Fri, 16 Oct 2009 08:44:28 -0400
Received: from 74-93-104-97-washington.hfc.comcastbusiness.net
	([74.93.104.97]:49329 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>)
	id 1MymAT-0006XN-8Q; Fri, 16 Oct 2009 08:44:25 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 9BA3DC8C2A6;
	Fri, 16 Oct 2009 05:44:40 -0700 (PDT)
Date: Fri, 16 Oct 2009 05:44:40 -0700 (PDT)
Message-Id: <20091016.054440.193711272.davem@davemloft.net>
To: proski@gnu.org
From: David Miller <davem@davemloft.net>
In-Reply-To: <1255646501.13480.32.camel@mj>
References: <20091012.032838.82254107.davem@davemloft.net>
	<4AD70E53.80004@gmail.com> <1255646501.13480.32.camel@mj>
X-Mailer: Mew version 6.2.51 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: phcoder@gmail.com, bean123ch@gmail.com, grub-devel@gnu.org
Subject: Re: powerpc/sparc problems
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
X-List-Received-Date: Fri, 16 Oct 2009 12:44:30 -0000

From: Pavel Roskin <proski@gnu.org>
Date: Thu, 15 Oct 2009 18:41:41 -0400

> This makes me think that checks for __bswapsi2 and  __bswapdi2 will fail
> on Sparc64, even if those functions are present and even if
> --disable-werror is used.

They worked perfectly fine for me on a real system with
a real compiler and glibc.

If you're going to use cross compilation to test, use
a full cross toolset and glibc build not some hacked
up uclibc thing.

I also believe that even if it still fails for you,
native building is more important to work than cross
building situations.


