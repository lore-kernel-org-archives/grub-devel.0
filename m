Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BVrgW-0002Qx-Ak
	for mharc-grub-devel@gnu.org; Thu, 03 Jun 2004 08:51:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BVrgU-0002QO-57
	for grub-devel@gnu.org; Thu, 03 Jun 2004 08:51:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BVrgT-0002Q5-Bf
	for grub-devel@gnu.org; Thu, 03 Jun 2004 08:51:01 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BVrgT-0002Q2-88
	for grub-devel@gnu.org; Thu, 03 Jun 2004 08:51:01 -0400
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BVrfb-0002Uc-Os
	for grub-devel@gnu.org; Thu, 03 Jun 2004 08:50:07 -0400
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id 9B0594077; Thu,  3 Jun 2004 14:50:06 +0200 (CEST)
Date: Thu, 3 Jun 2004 14:50:06 +0200
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20040603125006.GA7927@artax.karlin.mff.cuni.cz>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20040601121704.GA4680@artax.karlin.mff.cuni.cz>
	<20040602151116.GA6309@artax.karlin.mff.cuni.cz>
	<871xky2b69.fsf@marco.marco-g.com>
	<200406031312.39832.okuji@enbug.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200406031312.39832.okuji@enbug.org>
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
X-List-Received-Date: Thu, 03 Jun 2004 12:51:02 -0000

> On Wednesday 02 June 2004 18:10, Marco Gerards wrote:
> > Okuji, you told me a while ago that you wanted to think about this.
> > What is your opinion?
> 
> I'm not sure if I understand your quesion correctly. But if it is about 
> sharing commands between rescue mode and normal mode, I don't want to 
> share them at all. Because I want to make normal mode more fancy than 
> now, and rescue mode cannot be fancy due to the size limitation (on 
> i386-pc).
> 
> Okuji

I think that loaders will have common code for both modes. And so there
can be wrapper (which will be in normal mode) to provide this commands
to normal mode. And the loaders themself need not to have normal mode
commands if the rescue commands (including their descriptions) will be
accessible from normal mode.

What I want is to not write "normal mode code" to module which can be
used without normal mode.

Yes there are some restrictions, for example those commands will not be
such fancy as normal mode commands. But should be commands as 'initrd'
fancy?

What I propose is provide all rescue commands to normal mode (except
command normal) if they hasn't same name as some normal mode command.

-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.4224409912



