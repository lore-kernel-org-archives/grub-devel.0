Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CIFkk-0006v4-4V
	for mharc-grub-devel@gnu.org; Thu, 14 Oct 2004 20:15:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CIFkh-0006uP-MV
	for grub-devel@gnu.org; Thu, 14 Oct 2004 20:15:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CIFkf-0006tV-Rv
	for grub-devel@gnu.org; Thu, 14 Oct 2004 20:15:22 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CIFkf-0006tS-L6
	for grub-devel@gnu.org; Thu, 14 Oct 2004 20:15:21 -0400
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CIFdG-0002FQ-0u
	for grub-devel@gnu.org; Thu, 14 Oct 2004 20:07:42 -0400
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id F22427C6E; Fri, 15 Oct 2004 02:07:37 +0200 (CEST)
Date: Fri, 15 Oct 2004 02:07:37 +0200
From: Tomas Ebenlendr <ebik@artax.karlin.mff.cuni.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20041015000737.GA1434@artax.karlin.mff.cuni.cz>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200410091742.27861.T.E.Baldwin99@members.leeds.ac.uk>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200410091742.27861.T.E.Baldwin99@members.leeds.ac.uk>
User-Agent: Mutt/1.5.6i
Subject: Re: [patch] Dynamic Loader Bugs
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
X-List-Received-Date: Fri, 15 Oct 2004 00:15:24 -0000

This patch is nice, after aplying this patch, and fixing the
mregparm=3 stuff, grub-emu can be changed to load the modules dynamically,
instead of statically linking.

I have just few questions, because I want to know how it works.

> 1. Gcc 3.4 will delete the module initialization and finalisation functions as 
> they appear to be unused.
> 

It is deleted before objcopy -K ... aplies ? Or -K is just ignored? 

> 2. grub_dl_load_file contains a null pointer dereference.
> 
> 3. The modules contain common symbols, which the dynamic loader can't handle.
> 

Yes I saw one variable somwhere in normal.mod that was not
preinitialized, and so gcc assumes, that dynamic loader will aloccate
appropriate space.(And it doesn't.) Is this what you mean?

> 4. The dynamic loader uses the size of common symbols as their address, 
> instead of returning an error.
> 

If I understand it well, it thinks that the symbol lives at address 0x4.
( I'm sorry that I'm not more specific, but I lost all my data about two
  weeks ago, and I didn't installed all my stuff yet. )

> Attached is a patch which fixes points 1 to 3.
> 
> 2004-10-09  Timothy Baldwin  <T.E.Baldwin99@members.leeds.ac.uk>
> 
>         * include/grub/dl.h (GRUB_MOD_INIT): Changed __attribute__ ((unused)) 
>         to __attribute__ ((used)).

This fixes 1.

>         (GRUB_MOD_FINI): Likewise.
>         * kern/dl.c (grub_dl_load_file): Fix null pointer dereference.

This fixes 2.

>         * genmk.rb (PModule): Assign space to common symbols when
>           linking modules. 

This fixes the 3. am I rigt? And so 4. need not to be fixed.

-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.78708475638



