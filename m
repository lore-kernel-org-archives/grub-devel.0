Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C9IGN-0001Rr-7D
	for mharc-grub-devel@gnu.org; Mon, 20 Sep 2004 03:07:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C9IGL-0001RK-1f
	for grub-devel@gnu.org; Mon, 20 Sep 2004 03:07:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C9IGJ-0001R5-7j
	for grub-devel@gnu.org; Mon, 20 Sep 2004 03:07:00 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C9IGJ-0001R2-5l
	for grub-devel@gnu.org; Mon, 20 Sep 2004 03:06:59 -0400
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C9IAA-0002PS-Rm
	for grub-devel@gnu.org; Mon, 20 Sep 2004 03:00:40 -0400
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id 6576443BF; Mon, 20 Sep 2004 08:58:46 +0200 (CEST)
Date: Mon, 20 Sep 2004 08:58:46 +0200
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20040920065846.GA12554@artax.karlin.mff.cuni.cz>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20040621180005.GA11079@artax.karlin.mff.cuni.cz>
	<87u0x4c6hq.fsf@marco.marco-g.com>
	<20040622114156.GB21527@artax.karlin.mff.cuni.cz>
	<874qp3wda0.fsf@marco.marco-g.com>
	<20040623115827.GA13787@artax.karlin.mff.cuni.cz>
	<87hdq3zmbn.fsf@marco.marco-g.com>
	<20040917184829.GA9846@artax.karlin.mff.cuni.cz>
	<1095447184.414b32903000e@webmail.han.nl>
	<20040917193255.GB9846@artax.karlin.mff.cuni.cz>
	<1095449926.414b3d46a8916@webmail.han.nl>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1095449926.414b3d46a8916@webmail.han.nl>
User-Agent: Mutt/1.5.6i
From: ebik@artax.karlin.mff.cuni.cz (Tomas Ebenlendr)
Subject: Re: normal mode chainloader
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
X-List-Received-Date: Mon, 20 Sep 2004 07:07:01 -0000


My current status is following: I can _load_ module (with same grub_arch_dl_relocate_symbols()),
and with something similar to symlist.c). But I cannot execute it,
because of i386 specific CFLAGS: -mregparm=3 -mrtd. (calling convetions)
Posible solutions:  1) use another set of modules
		    2) don't use -mregparm=3 -mrtd
		    3) use __atribute__ ((regparm(3), stdcall)) for all
		    functions that may be in modules.

More detail on the third solution:
int EXPORT_FUNC(foo) (int HOOK(*hook) (int))
EXPORT_FUNC(x) will expand on HOOK(x), and HOOK(x) will expand on
    __atribute__ ((regparm(3), stdcall)) x
when on i386.
the hook should be also defined as follows:
int HOOK(my_hook) (int argument) { body; }
There can be special macros HOOK_A (and EXPORT_FUNC_A) for functions,
that already have some __attribute__ (e.g., grub_fatal or grub_printf).


I tried to do a wrapper (fourth solution), but that is impossible
because of hooks. (They may originate in grub_emu as well as in module).

PS.: We can distinguish between modules loadable in grub-emu, and
boottime modules (and modules wich can be used both ways). I propose to
have some flags (as variable or somewhere in elf header).

> As far as I know you could use normal GRUB modules, no?  so you can use 
> the same normal.mod as is used boottime.
> 
> Would you have a problem with me trying to implement this or do you have too 
> much already?
> 
> I have some problems with the implementation of the relocator for the PPC
> and I think it is easier to debug if I can use grub-emu for this.
> 
> Thanks,
> Marco

-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.71955727586


