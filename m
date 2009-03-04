Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Leyip-0001c6-Gh
	for mharc-grub-devel@gnu.org; Wed, 04 Mar 2009 16:33:47 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Leyin-0001b8-Ai
	for grub-devel@gnu.org; Wed, 04 Mar 2009 16:33:45 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Leyim-0001ag-Da
	for grub-devel@gnu.org; Wed, 04 Mar 2009 16:33:44 -0500
Received: from [199.232.76.173] (port=34511 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Leyim-0001ad-7D
	for grub-devel@gnu.org; Wed, 04 Mar 2009 16:33:44 -0500
Received: from [74.93.104.97] (port=38521 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1Leyil-00013w-PX
	for grub-devel@gnu.org; Wed, 04 Mar 2009 16:33:44 -0500
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 2423AC8D940;
	Wed,  4 Mar 2009 13:33:29 -0800 (PST)
Date: Wed, 04 Mar 2009 13:33:29 -0800 (PST)
Message-Id: <20090304.133329.122153326.davem@davemloft.net>
To: grub-devel@gnu.org, rmh@aybabtu.com
From: David Miller <davem@davemloft.net>
In-Reply-To: <20090304212651.GM31201@thorin>
References: <20090303.181508.53165554.davem@davemloft.net>
	<20090304212651.GM31201@thorin>
X-Mailer: Mew version 6.1 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: 
Subject: Re: [PATCH 0/7]: Get sparc building again.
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
X-List-Received-Date: Wed, 04 Mar 2009 21:33:46 -0000

From: Robert Millan <rmh@aybabtu.com>
Date: Wed, 4 Mar 2009 22:26:51 +0100

> On Tue, Mar 03, 2009 at 06:15:08PM -0800, David Miller wrote:
> > 
> > Here is a series of patches that fix the most obvious sparc bugs and
> > get the grub2 tree building again.
> > 
> > I have code for boot/ that will implement the sparc boot blocks and
> > things of that nature, but that will come later.
> > 
> > First things first, let's get it to actually build. :)
> 
> Hi,
> 
> I suggest you get rid of sparc64-ieee1275.rmk and use powerpc-ieee1275.rmk
> as a basis.  The sparc one has gone completely bitrot, and it'll be more
> work to try to fix that than making a few adjustments to the powerpc one.

I did!  Look at the final sparc64-ieee1275.rmk I end up with
in my patches, it's essentially the powerpc one with
s/powerpc/sparc64/



