Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CCmxj-0005Tv-Kt
	for mharc-grub-devel@gnu.org; Wed, 29 Sep 2004 18:30:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CCmxg-0005S8-VU
	for grub-devel@gnu.org; Wed, 29 Sep 2004 18:30:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CCmxZ-0005O6-Og
	for grub-devel@gnu.org; Wed, 29 Sep 2004 18:30:08 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CCmxW-0005LR-0f
	for grub-devel@gnu.org; Wed, 29 Sep 2004 18:30:02 -0400
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CCmqo-0003Bo-Mi
	for grub-devel@gnu.org; Wed, 29 Sep 2004 18:23:06 -0400
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id 16EBE5524; Thu, 30 Sep 2004 00:23:06 +0200 (CEST)
Date: Thu, 30 Sep 2004 00:23:06 +0200
From: Tomas Ebenlendr <ebik@artax.karlin.mff.cuni.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20040929222306.GE30478@artax.karlin.mff.cuni.cz>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20040928190544.GA24852@artax.karlin.mff.cuni.cz>
	<200409291702.16894.okuji@enbug.org>
	<20040929213801.GC30478@artax.karlin.mff.cuni.cz>
	<877jqcn3by.fsf@marco.marco-g.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <877jqcn3by.fsf@marco.marco-g.com>
User-Agent: Mutt/1.5.6i
Subject: Re: Automagic command loading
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
X-List-Received-Date: Wed, 29 Sep 2004 22:30:14 -0000

> Tomas Ebenlendr <ebik@artax.karlin.mff.cuni.cz> writes:
> 
> > Disadvantage: current solution slowly reads the contens of directory.
> > This is probably caused by opening files by /full/ path, where we
> > principially have opened directory (and resolved path to it.).
> 
> Isn't it that slow because the *entire* ELF is read into memory?
> 

No, this was my filrst idea too. So I rewrited yhis part to read exactly
what I need (that is in the patch), and no speedup occured.

> > Not so disadvanyage because:
> > 1.) this solution caches the contents of directory in $prefix. So it is
> > slow only when inserting autocmd or after $prefix is changed. (or user
> > executed cache_autocommands - now i think the caching at insert of module
> > is misfeature. User can use cache_autocommands manually).
> 
> So how should it work in your opinion?  I think it should not cache
> everything at startup.  It should look for "ls.mod" when you run
> "ls".  If it can not be found it should try all modules until "ls" was
> found.  The cache is filled automatically.
> 

Hmm, that is not bad idea. I'll try to implement lazy caching. The busy
caching has an advantage of not reading the directory if command does
not exist, because cache is authoritative. (Loaded modules are cached
too, for the case they get unloaded.) But as I said, I didn't figured
out the slowest part yet...

> > 2.) Latency was under bochs on slow (P300) machine.
> >
> > You can always turn it off by not inserting module autocmd.
> 
> Or use another autoloader if I understand things correctly.
> 

Yes.

-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.74592924636



