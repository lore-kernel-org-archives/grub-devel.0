Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BcjYA-0005ZD-S6
	for mharc-grub-devel@gnu.org; Tue, 22 Jun 2004 07:34:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BcjY9-0005Yw-Nr
	for grub-devel@gnu.org; Tue, 22 Jun 2004 07:34:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BcjY8-0005YV-Lb
	for grub-devel@gnu.org; Tue, 22 Jun 2004 07:34:49 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BcjY8-0005YS-Hq
	for grub-devel@gnu.org; Tue, 22 Jun 2004 07:34:48 -0400
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BcjWl-0001yu-IV
	for grub-devel@gnu.org; Tue, 22 Jun 2004 07:33:23 -0400
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id 8AC1B439E; Tue, 22 Jun 2004 13:33:22 +0200 (CEST)
Date: Tue, 22 Jun 2004 13:33:22 +0200
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20040622113322.GA21527@artax.karlin.mff.cuni.cz>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20040621180005.GA11079@artax.karlin.mff.cuni.cz>
	<87u0x4c6hq.fsf@marco.marco-g.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87u0x4c6hq.fsf@marco.marco-g.com>
User-Agent: Mutt/1.5.6i
From: ebik@artax.karlin.mff.cuni.cz (Tomas Ebenlendr)
Subject: Re: normal mode chainloader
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
X-List-Received-Date: Tue, 22 Jun 2004 11:34:49 -0000

> Why is the dependency of the on boot.mod required?

Because users will be confused if they can do some loader cmd and can't
boot cmd. No other reason.

> > P.P.S. I saw somewhere (in archive) that I should probably subscribe
> > 	something for FSF. ...
> 
> That is right.  We need copyright assignments for GRUB.  It is
> required so the FSF can defend copyright violations and prevent other
> legal problems (remember SCO? ;)).
> 
O.k. how?

> Can you please read the GCS?  I don' like commenting much on a patch
> that looks quite good. ;)

I have read it, but I'm used on another coding style, which we used for
our school project. (There are some things in GCS which we disagree.)
I will write better code after about 500 lines with GCS.


> grub_chainloader_cmd (args[0], flags);

Oh, sorry. That is the higlighting of operators. It seems readable

> 
> Please don't use such long lines.  Many people use 80 character wide
> terminals.
> 

I know, I'm used on automatic wrapping, but it works not in c source.
(I must create syntax higlighing which will show 78. char as error.)

-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.47417431947



