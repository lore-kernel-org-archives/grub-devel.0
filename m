Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BdPro-0004WI-My
	for mharc-grub-devel@gnu.org; Thu, 24 Jun 2004 04:45:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BdPrl-0004W0-W8
	for grub-devel@gnu.org; Thu, 24 Jun 2004 04:45:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BdPri-0004VT-Gu
	for grub-devel@gnu.org; Thu, 24 Jun 2004 04:45:51 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BdPri-0004V4-CS
	for grub-devel@gnu.org; Thu, 24 Jun 2004 04:45:50 -0400
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BdPq0-0006FU-Cd
	for grub-devel@gnu.org; Thu, 24 Jun 2004 04:44:04 -0400
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id 2BABE41F6; Thu, 24 Jun 2004 10:44:02 +0200 (CEST)
Date: Thu, 24 Jun 2004 10:44:02 +0200
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20040624084402.GA31040@artax.karlin.mff.cuni.cz>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20040621180005.GA11079@artax.karlin.mff.cuni.cz>
	<87u0x4c6hq.fsf@marco.marco-g.com>
	<20040622114156.GB21527@artax.karlin.mff.cuni.cz>
	<874qp3wda0.fsf@marco.marco-g.com>
	<20040623115827.GA13787@artax.karlin.mff.cuni.cz>
	<87hdt2cj8y.fsf@marco.marco-g.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87hdt2cj8y.fsf@marco.marco-g.com>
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
X-List-Received-Date: Thu, 24 Jun 2004 08:45:54 -0000

> I have still some questions about the patch.  How do both loaders
> (that is both in normal mode and rescue mode) find the generic
> chainloader?  If I understand it correctly, the chain.mod depends on
> _chain.mod, but how does this work?


The chain.mod (normal mode chainloader) contains only the code for
parsing arguments (static chainloader_command()).
This function calls symbol (grub_chainloader_cmd() that is in _chain.mod
(rescue mode chainloader), which does all the work.
In _chain.mod the function that impements rescue command chainloader
(grub_rescue_cmd_chainloader()) was splitted to function that does
argument paring, and the already mentioned function
(grub_chainloader_cmd()) that does the work.

_chain.mod is chainloader.c
chain.mod is chainloader_normal.c (and it containts omly argument
parsing)
-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.47933932908



