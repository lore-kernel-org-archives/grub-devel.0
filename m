Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C9g1D-0002nn-8E
	for mharc-grub-devel@gnu.org; Tue, 21 Sep 2004 04:28:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C9g1A-0002mR-Di
	for grub-devel@gnu.org; Tue, 21 Sep 2004 04:28:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C9g15-0002jw-A7
	for grub-devel@gnu.org; Tue, 21 Sep 2004 04:28:54 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C9g15-0002jr-1W
	for grub-devel@gnu.org; Tue, 21 Sep 2004 04:28:51 -0400
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C9fur-0001pe-NZ
	for grub-devel@gnu.org; Tue, 21 Sep 2004 04:22:26 -0400
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id D17A240CA; Tue, 21 Sep 2004 10:22:19 +0200 (CEST)
Date: Tue, 21 Sep 2004 10:22:19 +0200
From: Tomas Ebenlendr <ebik@artax.karlin.mff.cuni.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20040921082219.GA911@artax.karlin.mff.cuni.cz>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87u0x4c6hq.fsf@marco.marco-g.com>
	<20040622114156.GB21527@artax.karlin.mff.cuni.cz>
	<874qp3wda0.fsf@marco.marco-g.com>
	<20040623115827.GA13787@artax.karlin.mff.cuni.cz>
	<87hdq3zmbn.fsf@marco.marco-g.com>
	<20040917184829.GA9846@artax.karlin.mff.cuni.cz>
	<1095447184.414b32903000e@webmail.han.nl>
	<20040917193255.GB9846@artax.karlin.mff.cuni.cz>
	<1095449926.414b3d46a8916@webmail.han.nl>
	<20040920065846.GA12554@artax.karlin.mff.cuni.cz>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20040920065846.GA12554@artax.karlin.mff.cuni.cz>
User-Agent: Mutt/1.5.6i
Subject: Module loading - grub-emu, bug in kern/dl.c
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
X-List-Received-Date: Tue, 21 Sep 2004 08:28:56 -0000


So I started to use solution no. 2 just to see if it really works. And
it doesn't! At least for normal.mod (fs modules are working well).
The problem is following:

$ readelf normal.mod:
...
Symbol table '.symtab' contains 88 entries:
   Num:    Value  Size Type    Bind   Vis      Ndx Name
...
    26: 00000f13   370 FUNC    GLOBAL DEFAULT    1 grub_command_execute
    27: 00000000     0 NOTYPE  GLOBAL DEFAULT  UND grub_realloc
    28: 00000004    24 OBJECT  GLOBAL DEFAULT  COM grub_exit_env
...                                            ^^^
					       here is section index
COM == 65522, so it means some special section. (I don't understand elf
well), grub_dl_get_section_addr(mod, 65522) simply returns zero. Because
this is the only such symbol among all modules, this works at boottime,
where nothing wants the adress 0x4 (size 0x18). But this doesn't work in
grub_emu, because this address is unallocated.

If anyone have read and understands elf specification, please tell how
it should be fixed correctly. Otherwise I will learn how to fix it in
one month (maybe earlier).


> 
> My current status is following: I can _load_ module (with same grub_arch_dl_relocate_symbols()),
> and with something similar to symlist.c). But I cannot execute it,
> because of i386 specific CFLAGS: -mregparm=3 -mrtd. (calling convetions)
> Posible solutions:  1) use another set of modules
> 		    2) don't use -mregparm=3 -mrtd
> 		    3) use __atribute__ ((regparm(3), stdcall)) for all
> 		    functions that may be in modules.
> 
> More detail on the third solution:
> int EXPORT_FUNC(foo) (int HOOK(*hook) (int))
> EXPORT_FUNC(x) will expand on HOOK(x), and HOOK(x) will expand on
>     __atribute__ ((regparm(3), stdcall)) x
> when on i386.
> the hook should be also defined as follows:
> int HOOK(my_hook) (int argument) { body; }
> There can be special macros HOOK_A (and EXPORT_FUNC_A) for functions,
> that already have some __attribute__ (e.g., grub_fatal or grub_printf).
> 
> 
> I tried to do a wrapper (fourth solution), but that is impossible
> because of hooks. (They may originate in grub_emu as well as in module).
> 
> PS.: We can distinguish between modules loadable in grub-emu, and
> boottime modules (and modules wich can be used both ways). I propose to
> have some flags (as variable or somewhere in elf header).
> 

-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.72244639876



