Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BVXPG-000631-3p
	for mharc-grub-devel@gnu.org; Wed, 02 Jun 2004 11:11:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BVXPE-00060y-Nr
	for grub-devel@gnu.org; Wed, 02 Jun 2004 11:11:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BVXPD-000601-UD
	for grub-devel@gnu.org; Wed, 02 Jun 2004 11:11:52 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BVXPD-0005zv-Qg
	for grub-devel@gnu.org; Wed, 02 Jun 2004 11:11:51 -0400
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BVXOf-0006rC-Uw
	for grub-devel@gnu.org; Wed, 02 Jun 2004 11:11:18 -0400
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id E9BB93F3F; Wed,  2 Jun 2004 17:11:16 +0200 (CEST)
Date: Wed, 2 Jun 2004 17:11:16 +0200
To: grub-devel@gnu.org
Message-ID: <20040602151116.GA6309@artax.karlin.mff.cuni.cz>
Mail-Followup-To: grub-devel@gnu.org
References: <20040601121704.GA4680@artax.karlin.mff.cuni.cz>
	<20040601201320.GA10705@artax.karlin.mff.cuni.cz>
	<87oeo3t38x.fsf@marco.marco-g.com>
	<20040602100915.GA1629@artax.karlin.mff.cuni.cz>
	<1086176188.40bdbbbc4d86d@webmail.han.nl>
	<20040602144303.GA2376@artax.karlin.mff.cuni.cz>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20040602144303.GA2376@artax.karlin.mff.cuni.cz>
User-Agent: Mutt/1.5.6i
From: ebik@artax.karlin.mff.cuni.cz (Tomas Ebenlendr)
Subject: Re: normal vs. rescue mode commands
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
X-List-Received-Date: Wed, 02 Jun 2004 15:11:52 -0000

> And what about enabling rescue mode commands in normal mode? (Of course
> the command 'normal' should be hidden). I cannot imagine rescue command
> that should be not accessible from normal mode. Now there are two
> IDENTICAL functions for commands like 'unset'. (they differ only by
> prototype).

There can be then two types of modules:
    1.) do not require 'normal' - implement only rescue mode commands
    2.) require 'normal' - implement normal mode commands (no need for
    rescue mode when we have normal mode)

This looks simpler than loading 'normal' and 'loaders' in arbitrary
order.

It can be done two ways:
    - lazy - patch normal mode searching and executing command
	(I prefer this way)
    - busy - init of normal will generate command entries,
	and hook registering command in rescue mode.
	(I dislike this way because of the 'hook')
-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.41997694672



