Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1Bd1vk-0005wm-Qx
	for mharc-grub-devel@gnu.org; Wed, 23 Jun 2004 03:12:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1Bd1vj-0005wK-MV
	for grub-devel@gnu.org; Wed, 23 Jun 2004 03:12:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1Bd1vi-0005vH-GP
	for grub-devel@gnu.org; Wed, 23 Jun 2004 03:12:23 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1Bd1vi-0005vD-E8
	for grub-devel@gnu.org; Wed, 23 Jun 2004 03:12:22 -0400
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Bd1ta-0000Ug-9O
	for grub-devel@gnu.org; Wed, 23 Jun 2004 03:10:10 -0400
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id 8D3CB4276; Wed, 23 Jun 2004 09:10:08 +0200 (CEST)
Date: Wed, 23 Jun 2004 09:10:08 +0200
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20040623071008.GB18914@artax.karlin.mff.cuni.cz>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20040621180005.GA11079@artax.karlin.mff.cuni.cz>
	<87u0x4c6hq.fsf@marco.marco-g.com>
	<20040622113322.GA21527@artax.karlin.mff.cuni.cz>
	<87eko7wetu.fsf@marco.marco-g.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87eko7wetu.fsf@marco.marco-g.com>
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
X-List-Received-Date: Wed, 23 Jun 2004 07:12:23 -0000

> >> Why is the dependency of the on boot.mod required?
> >
> > Because users will be confused if they can do some loader cmd and can't
> > boot cmd. No other reason.
> 
> This will be fixed by the autoloading that was proposed on the list.
> If someone uses the boot command, the boot.mod will be autoloaded.  So
> I think it is not a requirement.

That is not true in all cases. E.g. when there is corrupted or missing
boot.mod, or when autoloading is off. 

-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.47644321747



