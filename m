Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CUWbD-0007W9-Ef
	for mharc-grub-devel@gnu.org; Wed, 17 Nov 2004 15:40:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CUWbB-0007Vo-NC
	for grub-devel@gnu.org; Wed, 17 Nov 2004 15:40:17 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CUWbB-0007VP-0q
	for grub-devel@gnu.org; Wed, 17 Nov 2004 15:40:17 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CUWbA-0007V4-Pe
	for grub-devel@gnu.org; Wed, 17 Nov 2004 15:40:16 -0500
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CUWS5-0002op-QZ
	for grub-devel@gnu.org; Wed, 17 Nov 2004 15:30:54 -0500
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id BC3764021; Wed, 17 Nov 2004 21:30:51 +0100 (CET)
Date: Wed, 17 Nov 2004 21:30:51 +0100
From: Tomas Ebenlendr <ebik@artax.karlin.mff.cuni.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20041117203051.GA28626@artax.karlin.mff.cuni.cz>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>
References: <874qp3wda0.fsf@marco.marco-g.com>
	<20040623115827.GA13787@artax.karlin.mff.cuni.cz>
	<87hdq3zmbn.fsf@marco.marco-g.com>
	<20040917184829.GA9846@artax.karlin.mff.cuni.cz>
	<1095447184.414b32903000e@webmail.han.nl>
	<20040917193255.GB9846@artax.karlin.mff.cuni.cz>
	<1095449926.414b3d46a8916@webmail.han.nl>
	<20040920065846.GA12554@artax.karlin.mff.cuni.cz>
	<20040921082219.GA911@artax.karlin.mff.cuni.cz>
	<87ekis8os9.fsf@marco.marco-g.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87ekis8os9.fsf@marco.marco-g.com>
User-Agent: Mutt/1.5.6i
Subject: Re: Module loading - grub-emu, bug in kern/dl.c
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
X-List-Received-Date: Wed, 17 Nov 2004 20:40:18 -0000


I'm busy with school since my hd broke down (2 months ago?). I didn't
fully installed my system yet. I did not any work on the patch since
last version I posted here. I'l try to look at it, but I have only little
time now.

I think the only 'problem' is the mregparm stuff, so there must be
generated another set of modules for grub-emu.

> Tomas Ebenlendr <ebik@artax.karlin.mff.cuni.cz> writes:
> 
> > If anyone have read and understands elf specification, please tell how
> > it should be fixed correctly. Otherwise I will learn how to fix it in
> > one month (maybe earlier).
> 
> What is the status of this?  On the powerpc the missing module loader
> is becoming a big problem and this is something I'd like to solve
> ASAP.  Is it possible to make a clean patch of what you have so far or
> can I work on module loading for grub-emu?
> 
> Thanks,
> Marco

-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.87948628188



