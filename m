Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1Bvvzj-0000cD-I8
	for mharc-grub-devel@gnu.org; Sat, 14 Aug 2004 06:42:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1Bvvzh-0000bv-Vk
	for grub-devel@gnu.org; Sat, 14 Aug 2004 06:42:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1Bvvzh-0000bc-7C
	for grub-devel@gnu.org; Sat, 14 Aug 2004 06:42:37 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1Bvvzh-0000bZ-5F
	for grub-devel@gnu.org; Sat, 14 Aug 2004 06:42:37 -0400
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BvvvJ-0006cG-OP
	for grub-devel@gnu.org; Sat, 14 Aug 2004 06:38:06 -0400
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id A10A84CD4; Sat, 14 Aug 2004 12:38:04 +0200 (CEST)
Date: Sat, 14 Aug 2004 12:38:04 +0200
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20040814103804.GA15507@artax.karlin.mff.cuni.cz>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20040808173040.GA11531@artax.karlin.mff.cuni.cz>
	<87smaxldbe.fsf@marco.marco-g.com>
	<20040808181720.GA14939@artax.karlin.mff.cuni.cz>
	<200408082117.56911.okuji@enbug.org>
	<20040812222119.GA25312@artax.karlin.mff.cuni.cz>
	<87r7qbmibh.fsf@marco.marco-g.com>
	<20040814083737.GA7533@artax.karlin.mff.cuni.cz>
	<87ekmam39f.fsf@marco.marco-g.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87ekmam39f.fsf@marco.marco-g.com>
User-Agent: Mutt/1.5.6i
From: ebik@artax.karlin.mff.cuni.cz (Tomas Ebenlendr)
Subject: Re: bugfix, hostfs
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
X-List-Received-Date: Sat, 14 Aug 2004 10:42:38 -0000

> ebik@artax.karlin.mff.cuni.cz (Tomas Ebenlendr) writes:
> 
> > As worse problem I see utf8 from grub side and 8-bit encoding from libc side
> > (pathnames). This can be solved with some translation, but I'm not
> > decided how to tell grub the encoding.
> > One way is to have device.map entry style:
> > host	iso8859-2
> 
> And you will use iconv for conversion?

Probably. I'm not decided yet, because if there will be some conversion
tool in grub itself, (for 8-bit encoding filesystems) it should be used
rather than external library. I want to commit hostfs without
internationalisation and solve this 'same way' as in other filesystems.

> > This will also specify that 'host' device will be accessible only if
> > defined in device.map.
> 
> Is that really required?
> 

No. It was just an idea.

I fixed all that you commented in previous mail but the disk detection
(mounting). The disk detection is in fakedisk.h and can be easily
changed.

-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.61889347425



