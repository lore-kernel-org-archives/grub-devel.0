Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CJGIu-00056v-3L
	for mharc-grub-devel@gnu.org; Sun, 17 Oct 2004 15:02:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CJGIq-00052V-5T
	for grub-devel@gnu.org; Sun, 17 Oct 2004 15:02:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CJGIn-0004yk-KD
	for grub-devel@gnu.org; Sun, 17 Oct 2004 15:02:46 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CJGIn-0004we-7A
	for grub-devel@gnu.org; Sun, 17 Oct 2004 15:02:45 -0400
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CJGAQ-0001YK-78
	for grub-devel@gnu.org; Sun, 17 Oct 2004 14:54:06 -0400
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id CCC9CFFC5; Sun, 17 Oct 2004 20:49:53 +0200 (CEST)
Date: Sun, 17 Oct 2004 20:49:53 +0200
From: Tomas Ebenlendr <ebik@artax.karlin.mff.cuni.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20041017184953.GA24688@artax.karlin.mff.cuni.cz>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87pt3kj56d.fsf@marco.marco-g.com>
	<20041015002042.GB1434@artax.karlin.mff.cuni.cz>
	<877jpsaiho.fsf@night.trouble.net>
	<200410151040.13611.okuji@enbug.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200410151040.13611.okuji@enbug.org>
User-Agent: Mutt/1.5.6i
Subject: Re: NESTED_FUNC_ATTR (was: Re: iso9660 support)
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
X-List-Received-Date: Sun, 17 Oct 2004 19:02:50 -0000

> On Friday 15 October 2004 03:16, Johan Rydberg wrote:
> > So why not just stop using -mregparm=3?  I'm pretty sure it isn't
> > needed in GRUB, since a boot loader doesn't have very high
> > performance constrains.
> 
> It is necessary for the size constraint. Note that we don't need to use 
> the same binary between the real GRUB and the emulated one. And, the 
> emulation is only useful for debugging. So if grub-emu is difficult to 
> maintain, I vote for just dropping it.
> 
> Okuji

No, it isn't. I think grub-emu is important for example for saving
default menu entry mechanism or so. I also thought that grub-setup will
be replaced by install mechanism which will be in grub (and grub-emu).
And I think, that in such case will be less confusing, when there will
be one binary (module) for both grub-emu and grub (boottime).

So, what is the size constraint? Is it for machines with small stack?
If so, do we recurse so deep somewhere?
-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.7946652373



