Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BdXTF-0006lW-5F
	for mharc-grub-devel@gnu.org; Thu, 24 Jun 2004 12:53:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BdXTD-0006lE-RK
	for grub-devel@gnu.org; Thu, 24 Jun 2004 12:53:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BdXTC-0006l1-UC
	for grub-devel@gnu.org; Thu, 24 Jun 2004 12:53:03 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BdXTC-0006kr-Si
	for grub-devel@gnu.org; Thu, 24 Jun 2004 12:53:02 -0400
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BdXRJ-0002np-Lj
	for grub-devel@gnu.org; Thu, 24 Jun 2004 12:51:05 -0400
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id 6033A411D; Thu, 24 Jun 2004 18:51:04 +0200 (CEST)
Date: Thu, 24 Jun 2004 18:51:04 +0200
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20040624165104.GA19623@artax.karlin.mff.cuni.cz>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20040621180005.GA11079@artax.karlin.mff.cuni.cz>
	<87u0x4c6hq.fsf@marco.marco-g.com>
	<20040622114156.GB21527@artax.karlin.mff.cuni.cz>
	<874qp3wda0.fsf@marco.marco-g.com>
	<20040623115827.GA13787@artax.karlin.mff.cuni.cz>
	<87hdt2cj8y.fsf@marco.marco-g.com>
	<20040624084402.GA31040@artax.karlin.mff.cuni.cz>
	<87r7s5dlki.fsf@marco.marco-g.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87r7s5dlki.fsf@marco.marco-g.com>
User-Agent: Mutt/1.5.6i
From: ebik@artax.karlin.mff.cuni.cz (Tomas Ebenlendr)
Subject: Re: normal mode chainloader
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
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
X-List-Received-Date: Thu, 24 Jun 2004 16:53:04 -0000

> 
> But how is _chain loaded?  If it is not in core you can not call those
> functions, right?
> 

Having a file depmod.lst which says chain depends on _chain, grub
automatically loads _chain. That works in cvs version. This file is
generated when compiling grub.

-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.48028296398



