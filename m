Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NGIlV-00050T-Ey
	for mharc-grub-devel@gnu.org; Thu, 03 Dec 2009 15:59:05 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NGIlT-0004yb-KI
	for grub-devel@gnu.org; Thu, 03 Dec 2009 15:59:03 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NGIlS-0004wu-3X
	for grub-devel@gnu.org; Thu, 03 Dec 2009 15:59:03 -0500
Received: from [199.232.76.173] (port=51274 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NGIlR-0004wf-Ss
	for grub-devel@gnu.org; Thu, 03 Dec 2009 15:59:01 -0500
Received: from 74-93-104-97-washington.hfc.comcastbusiness.net
	([74.93.104.97]:49302 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1NGIlR-0002hS-CV
	for grub-devel@gnu.org; Thu, 03 Dec 2009 15:59:01 -0500
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 8F3D524C5DC;
	Thu,  3 Dec 2009 12:59:00 -0800 (PST)
Date: Thu, 03 Dec 2009 12:59:00 -0800 (PST)
Message-Id: <20091203.125900.90813059.davem@davemloft.net>
To: grub-devel@gnu.org, phcoder@gmail.com
From: David Miller <davem@davemloft.net>
In-Reply-To: <4B181E03.4080600@gmail.com>
References: <4B17A04D.20505@gmail.com>
	<20091203.110218.244112962.davem@davemloft.net>
	<4B181E03.4080600@gmail.com>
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
X-List-Received-Date: Thu, 03 Dec 2009 20:59:03 -0000

From: Vladimir 'φ-coder/phcoder' Serbinenko <phcoder@gmail.com>
Date: Thu, 03 Dec 2009 21:22:27 +0100

> For me the main reason for or against it is break probability. Merging
> will avoid stupid breakages like ones you fixed but may introduce more
> subtle ones

You lack a cross-build environment?

I test build the Linux kernel for about 4 or 5 platforms, all on the
same computer.

And also as we've seen, keeping the build working doesn't keep bugs
from creeping in.  Someone just needs to actively build and install
test the tree on the given platform if you really want to avoid
problems.

I have about half a year of potential regressions I'm about to
discover on sparc64.  That's not an acceptable situation, long term.

I might get hit by a bus or whatever, so it would be nice if someone
other than me were at least testing the code base out on sparc64.

That way problems get spotted when they get added, or soon afterwards,
not 6 months later like some things are about to. :-)


