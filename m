Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1Bd2Dn-0001uA-HJ
	for mharc-grub-devel@gnu.org; Wed, 23 Jun 2004 03:31:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1Bd2Dl-0001t6-Kw
	for grub-devel@gnu.org; Wed, 23 Jun 2004 03:31:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1Bd2Dk-0001se-Qc
	for grub-devel@gnu.org; Wed, 23 Jun 2004 03:31:01 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1Bd2Dk-0001sH-IO
	for grub-devel@gnu.org; Wed, 23 Jun 2004 03:31:00 -0400
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Bd2Br-00081A-SJ
	for grub-devel@gnu.org; Wed, 23 Jun 2004 03:29:04 -0400
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id 2688544C5; Wed, 23 Jun 2004 09:29:03 +0200 (CEST)
Date: Wed, 23 Jun 2004 09:29:03 +0200
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20040623072903.GC18914@artax.karlin.mff.cuni.cz>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20040621180005.GA11079@artax.karlin.mff.cuni.cz>
	<87u0x4c6hq.fsf@marco.marco-g.com>
	<20040622114156.GB21527@artax.karlin.mff.cuni.cz>
	<874qp3wda0.fsf@marco.marco-g.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <874qp3wda0.fsf@marco.marco-g.com>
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
X-List-Received-Date: Wed, 23 Jun 2004 07:31:02 -0000

> 
> Please include (chain_mod_SOURCES) here, like you did with
> (GRUB_MODE_INIT).  Same for adding chain.mod to pkgdata_MODULES.  You
> should notice you renamed _chain.mod to chain.mod.

No, I didn't. I created new module chain.mod that depends on _chain.mod.
I will prefer naming chain_n.mod and chain_r.mod, but naming was not
decided so I use old one.

> copyright crap: You have to update the copyright years.  In this case
> add 2004.  AFAIK you should not use short notations or ranges, just
> list the years like:
> 
>  *  Copyright (C) 2002, 2004  Free Software Foundation, Inc.

Here should be probably only 2004, I copied another file, and deleted
all but copiright. I forgot to change the year. I will try to update
the modified files.

-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.47645776412



