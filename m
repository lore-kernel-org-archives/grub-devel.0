Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BWvKn-0004fV-5d
	for mharc-grub-devel@gnu.org; Sun, 06 Jun 2004 06:57:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BWvKl-0004f8-IC
	for grub-devel@gnu.org; Sun, 06 Jun 2004 06:56:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BWvKk-0004ej-6k
	for grub-devel@gnu.org; Sun, 06 Jun 2004 06:56:58 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BWvKk-0004eL-43
	for grub-devel@gnu.org; Sun, 06 Jun 2004 06:56:58 -0400
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BWvJA-0005er-5T
	for grub-devel@gnu.org; Sun, 06 Jun 2004 06:55:21 -0400
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id 07CB84380; Sun,  6 Jun 2004 12:55:16 +0200 (CEST)
Date: Sun, 6 Jun 2004 12:55:16 +0200
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20040606105515.GA25078@artax.karlin.mff.cuni.cz>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20040601121704.GA4680@artax.karlin.mff.cuni.cz>
	<200406031312.39832.okuji@enbug.org>
	<20040603125006.GA7927@artax.karlin.mff.cuni.cz>
	<200406041324.42057.okuji@enbug.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200406041324.42057.okuji@enbug.org>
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
X-List-Received-Date: Sun, 06 Jun 2004 10:57:00 -0000

>...

> Indeed, there is an unofficial patch for initrd, which makes an initrd 
> image dynamically by adding arbitrary kernel modules at run time. This 
> makes me afraid that anything possible will happen.

Wow, that is very nice feature :-).

>...

> 1. Generate two versions for each loader from the same source code.
> 
> This case compiles the same source code twice to generate two different 
> loaders for rescue mode and normal mode. Basically, the version for 
> rescue mode would be a subset of the version for normal mode. This 
> makes redundant binary code, but the maintainability is not very bad.

This looks like best solution for me, also the 'normal' mode loader may
depend on 'rescue' mode loader and use some of its functions. This looks
like most 'clean' way. If we want that users won't be confused by 2
modules doing the same, we can add 'automatic module load support' which
will load modules-normal_mode_extensions of loaded loaders to normal mode.

> 2. Share the same loaders if possible, and make different soure code if 
> not possible.
> 
> If a loader can be shared between rescue mode and normal mode, we make 
> it as a rescue mode loader and use it from normal mode as well. If this 
> is not possible, we make a different loader specific for normal mode. 
> My intuition is that this is quite unmaintainable, because things are 
> not consistent.

May be. I think that 'normal mode extensions' are somwhere in between
1. and 2.

> 3. Use only a chainloader in rescue mode. The others require normal 
> mode.
> 
> This is what I thought at the beginning of this project. Because 
> chainloader can be quite compact and so convenient if you have any 
> other boot loader installed in your system, chainload might suffice for 
> rescue purpose. In this case, we just forget sharing loaders. Only 
> chainloader must be implemented for rescue mode and normal mode.

Hmm, I like to boot 'rescue' kernel with 'rescue' initrd and not using
floppy or CD.


I include here the previously dicussed solution only for completness
of the list of solutions how loaders can be implemented:

4. There is also the solution wich I dislike, that is normal mode
extensions compiled in loaders. I designed interface wich implements
client/server module cooperation when modules should be loaded
independently. My opinion is that this interface does the same work,
which can do module loader, when client module depends on server module,
but more complicated way. (I don't understand binutils and module loader,
so it is done by tables of functions and indirect calls :-(. )
Also normal mode code is redundant in rescue mode, which should be as
small as possible.
-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.43038501189



