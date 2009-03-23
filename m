Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LlbhS-0005ke-Pf
	for mharc-grub-devel@gnu.org; Mon, 23 Mar 2009 00:23:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LlbhQ-0005kQ-OD
	for grub-devel@gnu.org; Mon, 23 Mar 2009 00:23:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LlbhQ-0005kE-3l
	for grub-devel@gnu.org; Mon, 23 Mar 2009 00:23:44 -0400
Received: from [199.232.76.173] (port=37573 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LlbhP-0005kB-V8
	for grub-devel@gnu.org; Mon, 23 Mar 2009 00:23:43 -0400
Received: from [74.93.104.97] (port=53435 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1LlbhP-0003fe-GM
	for grub-devel@gnu.org; Mon, 23 Mar 2009 00:23:43 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id B411735C12E;
	Sun, 22 Mar 2009 21:23:30 -0700 (PDT)
Date: Sun, 22 Mar 2009 21:23:30 -0700 (PDT)
Message-Id: <20090322.212330.245610711.davem@davemloft.net>
To: grub-devel@gnu.org, rmh@aybabtu.com
From: David Miller <davem@davemloft.net>
In-Reply-To: <20090322122234.GA31466@thorin>
References: <20090318.140153.206376672.davem@davemloft.net>
	<49C58950.90104@gmail.com> <20090322122234.GA31466@thorin>
X-Mailer: Mew version 6.1 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: 
Subject: Re: GRUB device names wrt. ieee1275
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
X-List-Received-Date: Mon, 23 Mar 2009 04:23:45 -0000

From: Robert Millan <rmh@aybabtu.com>
Date: Sun, 22 Mar 2009 13:22:34 +0100

> On Sun, Mar 22, 2009 at 01:41:52AM +0100, phcoder wrote:
> > I don't see why  
> > sth like
> > (/pci@1e\,600000/pci@0/pci@9/pci@0/scsi@1/disk@0,1)
> > is a problem.
> 
> FWIW, I like this much better than replacing our comma separator with
> something else, thereby making GRUB inconsistent among platforms.

I'm fine with this kind of scheme too.


