Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BVWzU-000670-08
	for mharc-grub-devel@gnu.org; Wed, 02 Jun 2004 10:45:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BVWzR-00066J-WB
	for grub-devel@gnu.org; Wed, 02 Jun 2004 10:45:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BVWzP-00065J-MA
	for grub-devel@gnu.org; Wed, 02 Jun 2004 10:45:13 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BVWzP-000652-Fh
	for grub-devel@gnu.org; Wed, 02 Jun 2004 10:45:11 -0400
Received: from [199.232.41.8] (helo=mx20.gnu.org)
	by monty-python.gnu.org with esmtp (TLSv1:DES-CBC3-SHA:168)
	(Exim 4.34) id 1BVWyw-0007OH-Vi
	for grub-devel@gnu.org; Wed, 02 Jun 2004 10:44:43 -0400
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by mx20.gnu.org with esmtp (Exim 4.34) id 1BVWxO-0005TJ-8u
	for grub-devel@gnu.org; Wed, 02 Jun 2004 10:43:06 -0400
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id 84E593F18; Wed,  2 Jun 2004 16:43:03 +0200 (CEST)
Date: Wed, 2 Jun 2004 16:43:03 +0200
To: grub-devel@gnu.org
Message-ID: <20040602144303.GA2376@artax.karlin.mff.cuni.cz>
References: <20040601121704.GA4680@artax.karlin.mff.cuni.cz>
	<20040601201320.GA10705@artax.karlin.mff.cuni.cz>
	<87oeo3t38x.fsf@marco.marco-g.com>
	<20040602100915.GA1629@artax.karlin.mff.cuni.cz>
	<1086176188.40bdbbbc4d86d@webmail.han.nl>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1086176188.40bdbbbc4d86d@webmail.han.nl>
User-Agent: Mutt/1.5.6i
From: ebik@artax.karlin.mff.cuni.cz (Tomas Ebenlendr)
Subject: normal vs. rescue mode commands
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
Precedence: list
Reply-To: ebik@ucw.cz, The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 02 Jun 2004 14:45:14 -0000

...
> - Making loaders work in normal mode.
> 
> Currently loaders only work in rescue mode.  The main thing that needs to be done 
> is that the loaders will be registered with normal mode as well.  If you want to
> do that all loaders need to register itself with normal mode and normal mode
> should scan for not yet registered normal mode modules (I think...).  As you
> might notice, I am not sure about how it needs to be done.  Hopefully Okuji
> has some ideas.

And what about enabling rescue mode commands in normal mode? (Of course
the command 'normal' should be hidden). I cannot imagine rescue command
that should be not accessible from normal mode. Now there are two
IDENTICAL functions for commands like 'unset'. (they differ only by
prototype).

If it is not good idea, what about command 'rescuecmd' which will
execute one command of rescue mode?
-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.41992053102



