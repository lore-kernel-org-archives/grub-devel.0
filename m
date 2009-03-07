Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LfxUJ-0005lU-2q
	for mharc-grub-devel@gnu.org; Sat, 07 Mar 2009 09:26:51 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LfxUH-0005lH-Pl
	for grub-devel@gnu.org; Sat, 07 Mar 2009 09:26:49 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LfxUH-0005l5-8y
	for grub-devel@gnu.org; Sat, 07 Mar 2009 09:26:49 -0500
Received: from [199.232.76.173] (port=52354 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LfxUH-0005l2-48
	for grub-devel@gnu.org; Sat, 07 Mar 2009 09:26:49 -0500
Received: from [74.93.104.97] (port=55751 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1LfxUG-0007jW-NR
	for grub-devel@gnu.org; Sat, 07 Mar 2009 09:26:48 -0500
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 2B466C8D940;
	Sat,  7 Mar 2009 06:26:35 -0800 (PST)
Date: Sat, 07 Mar 2009 06:26:35 -0800 (PST)
Message-Id: <20090307.062635.108579719.davem@davemloft.net>
To: rmh@aybabtu.com
From: David Miller <davem@davemloft.net>
In-Reply-To: <20090307103736.GC20540@thorin>
References: <20090306190110.GC28703@thorin>
	<20090306.163847.69930483.davem@davemloft.net>
	<20090307103736.GC20540@thorin>
X-Mailer: Mew version 6.1 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 0/10]: Respin of sparc patches.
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
X-List-Received-Date: Sat, 07 Mar 2009 14:26:50 -0000

From: Robert Millan <rmh@aybabtu.com>
Date: Sat, 7 Mar 2009 11:37:36 +0100

> On Fri, Mar 06, 2009 at 04:38:47PM -0800, David Miller wrote:
> > I am able to boot into the GRUB kernel prompt on my test system,
> > I have a lot of new code written, I'm _EXTREMELY_ motivated
> > and want to get this all working fully in the next week or so.
> 
> I'm very interested to see proper sparc support completed/merged.  Your effort
> is much appreciated.

FWIW, everything other than actually booting a Linux kernel
is functional in my local tree.

This includes normal mode, bouncing between that and rescue mode,
loading modules, listing devices and files on ext2 filesystems, etc.

It all works.


