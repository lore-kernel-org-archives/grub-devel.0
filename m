Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1Bg0AV-0007kO-83
	for mharc-grub-devel@gnu.org; Thu, 01 Jul 2004 07:55:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1Bg0AT-0007k8-VN
	for grub-devel@gnu.org; Thu, 01 Jul 2004 07:55:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1Bg0AS-0007jp-2d
	for grub-devel@gnu.org; Thu, 01 Jul 2004 07:55:53 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1Bg0AS-0007jm-08
	for grub-devel@gnu.org; Thu, 01 Jul 2004 07:55:52 -0400
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Bg083-0008Fa-QR
	for grub-devel@gnu.org; Thu, 01 Jul 2004 07:53:24 -0400
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id 84EE341BC; Thu,  1 Jul 2004 13:53:21 +0200 (CEST)
Date: Thu, 1 Jul 2004 13:53:21 +0200
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20040701115321.GA21964@artax.karlin.mff.cuni.cz>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20040621180005.GA11079@artax.karlin.mff.cuni.cz>
	<20040624165104.GA19623@artax.karlin.mff.cuni.cz>
	<87lli49ewg.fsf@marco.marco-g.com>
	<200407011317.58621.okuji@enbug.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200407011317.58621.okuji@enbug.org>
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
X-List-Received-Date: Thu, 01 Jul 2004 11:55:54 -0000

> 
> Using depmod.lst is the right way to resolve dependencies among modules. 
> But, before applying his patch, I'd like to wait until his copyright 
> assignment is finished.
> 
> Okuji
> 

ad copyright:
I will send the copyright snail-mail at this friday. Then I'm leaving to
Norway for one month.

ad modules:
In fact the dependencies are written somewhere in elf format and
depmod.lst is only for user to see what depends on what.

autoloading:
I wrote simple cmd-autoloading patch, but it triggers some mm-bug which I hunt
now. Moreover my network card in my laptop (where I hack for grub) is broken,
so I will post the patch when I return.

ad normal mode chainloader:
Consider moving loader/i386/pc/chainloader_normal.c to
commands/chainloader.c. I don't know which placement is better. (This
file will not contain any architecture dependent code as long as
arguments passed to command chainloader will be same for all
architectures.)
-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.49882529473



