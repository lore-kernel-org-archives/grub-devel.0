Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CF910-0004N0-3A
	for mharc-grub-devel@gnu.org; Wed, 06 Oct 2004 06:27:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CF90y-0004Mk-Fm
	for grub-devel@gnu.org; Wed, 06 Oct 2004 06:27:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CF90y-0004MY-2X
	for grub-devel@gnu.org; Wed, 06 Oct 2004 06:27:20 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CF90y-0004MV-0D
	for grub-devel@gnu.org; Wed, 06 Oct 2004 06:27:20 -0400
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CF8uD-0000Ke-Q5
	for grub-devel@gnu.org; Wed, 06 Oct 2004 06:20:22 -0400
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id BECDE4D17; Wed,  6 Oct 2004 12:18:14 +0200 (CEST)
Date: Wed, 6 Oct 2004 12:18:14 +0200
From: Tomas Ebenlendr <ebik@artax.karlin.mff.cuni.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20041006101814.GA31270@artax.karlin.mff.cuni.cz>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>
References: <Pine.LNX.4.44.0410031833410.1068-100000@localhost.localdomain>
	<87wty6sp3e.fsf@marco.marco-g.com>
	<20041006071029.GA31024@openbios.org>
	<200410061057.18208.okuji@enbug.org>
	<87oejg88vx.fsf@marco.marco-g.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87oejg88vx.fsf@marco.marco-g.com>
User-Agent: Mutt/1.5.6i
Subject: Re: [ppc patch] soft-float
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
X-List-Received-Date: Wed, 06 Oct 2004 10:27:20 -0000

> "Yoshinori K. Okuji" <okuji@enbug.org> writes:
> 
> > On Wednesday 06 October 2004 09:10, Stefan Reinauer wrote:
> >> Are there _any_? I would expect that a bootloader gets along nicely
> >> without FP instructions at all.
> >
> > I agree. GRUB should not use floating point at all. Marco, can you 
> > describe why you need floating point?
> 
> There is grub_ftoa and in commands/ls.c it is used to print the size
> of files like "2.5k" or so.
> 
> --
> Marco
> 

This can be done with integers, if we define some 'human big number
format', or so. But I think that FP/FPE is more generic problem,
because of modularity of grub.

It seems to me that some combinations (like grub with FP emul, and
module with FP instructions) may not work. I think, there should be
left (compiletime) decision on user if she want to use FP emul. So
I'm voting for having possibility to use FP instructions, at least
on platforms where it is possible easily.
-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.76367672915



