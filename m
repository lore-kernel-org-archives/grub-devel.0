Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BY2Cv-0000b1-Me
	for mharc-grub-devel@gnu.org; Wed, 09 Jun 2004 08:29:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BY2Cu-0000aN-8h
	for grub-devel@gnu.org; Wed, 09 Jun 2004 08:29:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BY2Cs-0000Zh-8e
	for grub-devel@gnu.org; Wed, 09 Jun 2004 08:29:28 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BY2Cs-0000ZX-3n
	for grub-devel@gnu.org; Wed, 09 Jun 2004 08:29:26 -0400
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BY2Bu-0002UZ-Ha
	for grub-devel@gnu.org; Wed, 09 Jun 2004 08:28:26 -0400
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id 3CBB0408A; Wed,  9 Jun 2004 14:28:24 +0200 (CEST)
Date: Wed, 9 Jun 2004 14:28:24 +0200
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20040609122824.GA5800@artax.karlin.mff.cuni.cz>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20040601121704.GA4680@artax.karlin.mff.cuni.cz>
	<200406041324.42057.okuji@enbug.org>
	<20040606105515.GA25078@artax.karlin.mff.cuni.cz>
	<200406091319.34017.okuji@enbug.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200406091319.34017.okuji@enbug.org>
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
X-List-Received-Date: Wed, 09 Jun 2004 12:29:28 -0000

> 
> Ok. As others seem to have no opinion, let's go in this way.
> 
> Then, how about the naming convention? We need to have a standard way to 
> distinguish between normal mode loaders and rescue mode loaders by file 
> names. That is why I prefixed loaders with '_'. But I don't think an 
> underscore is so good.
> 
> And, at the same time, I'd like to make all filenames fit into the 
> DOS-style (8.3 filenames), so that we don't need to use VFAT on FAT 
> filesystems. I think this is better, because Microsoft claims that they 
> have a software patent about the long filename extension... *sigh*
> 
> What do you think?
> 
> Okuji
> 

Moreover we can use iso9660 level 1 naming standard (8.3, restricted alphabet).
This will let us boot from CD's without Rockridge/Joilet (Once I tried
to burn grub in Win and I failed because there was no rr).

here are some proposals

loader_r.mod for rescue mode 
loader_n.mod for normal mode

or

loader.mod for rescue mode
loader_n.mod for normal mode
and normal.mod will try to load '_n' variant of each loaded module (and
  normal mode insmod will do the same)

I like '_x' because it looks like 'x' variant of module.

PS.: Somebody told me, that M$ has patent about double click.
-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.43877453957



