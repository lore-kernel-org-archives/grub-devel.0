Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mk3UO-0006QS-A6
	for mharc-grub-devel@gnu.org; Sat, 05 Sep 2009 18:12:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mk3UM-0006OJ-AA
	for grub-devel@gnu.org; Sat, 05 Sep 2009 18:12:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mk3UK-0006Mo-L6
	for grub-devel@gnu.org; Sat, 05 Sep 2009 18:12:05 -0400
Received: from [199.232.76.173] (port=47529 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mk3UK-0006Ml-Fs
	for grub-devel@gnu.org; Sat, 05 Sep 2009 18:12:04 -0400
Received: from 74-93-104-97-washington.hfc.comcastbusiness.net
	([74.93.104.97]:42100 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1Mk3UK-0006aX-4E
	for grub-devel@gnu.org; Sat, 05 Sep 2009 18:12:04 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id A7158C8C411;
	Sat,  5 Sep 2009 15:12:14 -0700 (PDT)
Date: Sat, 05 Sep 2009 15:12:14 -0700 (PDT)
Message-Id: <20090905.151214.206539418.davem@davemloft.net>
To: grub-devel@gnu.org, rmh@aybabtu.com
From: David Miller <davem@davemloft.net>
In-Reply-To: <20090905212611.GA15045@thorin>
References: <20090903145854.GL6656@thorin>
	<d7ead6de0909051401g45e01b9bwac94b7e3fa2de420@mail.gmail.com>
	<20090905212611.GA15045@thorin>
X-Mailer: Mew version 6.2.51 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: 
Subject: Re: Require at least gcc 4.2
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
X-List-Received-Date: Sat, 05 Sep 2009 22:12:06 -0000

From: Robert Millan <rmh@aybabtu.com>
Date: Sat, 5 Sep 2009 23:26:11 +0200

> David et al, can we agree on a minimal version of GCC that we should
> recommend?
> 
> For mentioning in the INSTALL file only.  I assume nobody's interested in
> gcc 2.95.

I think gcc-4.1.x, maybe specifically gcc-4.1.3 is a reasonable
base point.

If we want to go back as far as gcc-3.4.x, probably gcc-3.4.6


