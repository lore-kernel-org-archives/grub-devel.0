Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BaYxK-0002Wh-II
	for mharc-grub-devel@gnu.org; Wed, 16 Jun 2004 07:51:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BaYxJ-0002WP-UU
	for grub-devel@gnu.org; Wed, 16 Jun 2004 07:51:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BaYxI-0002Vo-J1
	for grub-devel@gnu.org; Wed, 16 Jun 2004 07:51:49 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BaYxI-0002Vl-ES
	for grub-devel@gnu.org; Wed, 16 Jun 2004 07:51:48 -0400
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BaYw9-0001kb-98
	for grub-devel@gnu.org; Wed, 16 Jun 2004 07:50:37 -0400
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id B80DA4305; Wed, 16 Jun 2004 13:50:34 +0200 (CEST)
Date: Wed, 16 Jun 2004 13:50:34 +0200
To: grub-devel@gnu.org
Message-ID: <20040616115034.GA20649@artax.karlin.mff.cuni.cz>
Mail-Followup-To: grub-devel@gnu.org
References: <20040615113103.GA4639@artax.karlin.mff.cuni.cz>
	<20040615113923.GA5398@artax.karlin.mff.cuni.cz>
	<20040615134517.GA19541@artax.karlin.mff.cuni.cz>
	<87r7sgvrd1.fsf@marco.marco-g.com>
	<20040615162213.GA1760@artax.karlin.mff.cuni.cz>
	<87pt80hc8x.fsf@marco.marco-g.com>
	<20040615191931.GA18736@artax.karlin.mff.cuni.cz>
	<873c4wh6um.fsf@marco.marco-g.com>
	<20040616084333.GA17615@artax.karlin.mff.cuni.cz>
	<87pt7zag0e.fsf@marco.marco-g.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87pt7zag0e.fsf@marco.marco-g.com>
User-Agent: Mutt/1.5.6i
From: ebik@artax.karlin.mff.cuni.cz (Tomas Ebenlendr)
Subject: Re: normal/cmdline bug & patch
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
X-List-Received-Date: Wed, 16 Jun 2004 11:51:50 -0000

> ebik@artax.karlin.mff.cuni.cz (Tomas Ebenlendr) writes:
> 
> 
> > I also sugested that if we want users not confused by 2 versions of
> > modules ve may add automatic loading of 'normal mode module variants' of
> > each 'rescue mode module variant'. (e.g. _chain.mod is loaded, we load
> > normal.mod and it automatically loads chain.mod, we then use insmod
> > _linux.mod and normal.mod will also load linux.mod).
> 
> Will this work in a hard-coded way or a flexible way, comparable to
> module loading (and dependencies) on linux?
> 
> I should catch up with my email and read the discussion...
> 
> --
> Marco

This was not discussed. I prefer here (in this case) hardcoding. At
normal mode entrance (rescue cmd normal) and normal mode insmod 
will be checked if module is named in special way.
-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.45785221868



