Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DVupl-0002FJ-43
	for mharc-grub-devel@gnu.org; Wed, 11 May 2005 13:17:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DVupN-00027Y-Ha
	for grub-devel@gnu.org; Wed, 11 May 2005 13:16:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DVupI-00025h-2B
	for grub-devel@gnu.org; Wed, 11 May 2005 13:16:52 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DVupG-00021I-Ps
	for grub-devel@gnu.org; Wed, 11 May 2005 13:16:51 -0400
Received: from [68.164.221.210] (helo=mailgate.ka8zrt.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DVupa-0000xk-Uq
	for grub-devel@gnu.org; Wed, 11 May 2005 13:17:11 -0400
Received: from pell.home.ka8zrt.com (pell.home.ka8zrt.com [192.168.0.2])
	by mailgate.ka8zrt.com (8.13.3/8.12.10) with ESMTP id j4BH9uoI004287
	for <grub-devel@gnu.org>; Wed, 11 May 2005 13:09:56 -0400 (EDT)
Received: from pell.home.ka8zrt.com (localhost [127.0.0.1])
	by pell.home.ka8zrt.com (8.12.10/8.12.10) with ESMTP id j4BH9uvx002812
	for <grub-devel@gnu.org>; Wed, 11 May 2005 13:09:56 -0400 (EDT)
Received: (from cinnion@localhost)
	by pell.home.ka8zrt.com (8.12.10/8.12.10/Submit) id j4BH9uZv002811
	for grub-devel@gnu.org; Wed, 11 May 2005 13:09:56 -0400 (EDT)
Date: Wed, 11 May 2005 13:09:56 -0400
From: Douglas Wade Needham <site.grub@ka8zrt.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20050511170956.GA2756@pell.home.ka8zrt.com>
References: <20050510085058.DEF762FAC4@smtp.263.net>
	<87y8an4emu.fsf@student.han.nl>
	<29f91651050510032358cc2370@mail.gmail.com>
	<20050510121347.GA13949@openbios.org>
	<29f916510505101911649ac1b7@mail.gmail.com>
	<20050511043914.GA29115@pell.home.ka8zrt.com>
	<29f91651050511004745b261aa@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <29f91651050511004745b261aa@mail.gmail.com>
User-Agent: Mutt/1.4.2i
X-Mailer-Info: http://www.math.fu-berlin.de/~guckes/mutt/
X-Editor: Emacs 20.7.1
X-Loop: cinnion@ka8zrt.com
Subject: Re: Fwd: memory probing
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
X-List-Received-Date: Wed, 11 May 2005 17:17:04 -0000

Quoting alfred hitch (alfred.hitch@gmail.com):
> Hi Doug,
> 
> thanks a lot for your explanation, it explains quite well now to me
> the x86 arch.

It is not just the x86, but the same is true of other architectures
such as the PPC (PREP/CHRP or not), 68K, VAX or any other CPU
architecture.  You have a CPU core, and connected to it via some
processor specific bus you have a memory controller and some form of
logic to convert from that processor specific bus to a more open bus
architecture such as PCI (or ISA/EISA, MCA, VME, etc.).  And indeed,
this is true even in cases where the CPU chip/module incorporates the
memory controller and perhaps even presents just a bus such as PCI.  I
have dealt with so many different CPU architectures over the years,
and have seen such a case.  This is because space on a board and
routing the signals costs money.  So just like the NB and SB chips are
sometimes combined, sometimes the process goes to the extreme and
everything is on a single chip.

BTW...if you want to learn more about computer architecture at this
level, you can find all sorts of stuff in books and in data sheets on
the web.

> Ok coming back to the discussion, sau bios reads this info from north
> bridge, north bridge gets this across reboots from memory module using
> i2c.
> 
> so, basically the info is coming from the memory chip ?
> We are using micron chips /banks and I just checked their data sheet,
> I dont see any such register there ..
> I see only memory init sequences etc .. 

This is correct.  If you see terms like serial presence-detect, SPD or
other names, this is what is being referred to.  Indeed, even the old
100-pin DIMMs had this functionallity.  Just take a look at this page,
and go to the data sheets...

    http://www.micron.com/products/modules/sdram/partlist.aspx

And in case you are wondering, the old 72 and 36 pin DIMMs had
dedicated pins which were either at voltage or ground, and through
pull-up or pull-down circuits were connected to the memory controller
logic to tell what size/speed a module was.  They had learned from not
knowing on the 30-pin DIMMs that they needed something, but they also
learned that 4-8 pins of "presence detect" and the associated logic
was too expensive, and so they went to the I2C bus solution.

Oh, I forgot to mention one trick which was done way back when and is
still occasionally done.  Bus transactions generally have the remote
end ACK or NACK the R/W transaction, and some memory controllers and
bus bridges were smart enough to have a timeout which would kick in
after so many ns.  So in the process of your POST, where the firmware
(BIOS) was doing writes to initialize for ECC/parity, this code would
do a trick.  It knew where the ROM was located, and would set a
timeout timer for some value (say 500ns), which was longer than any
memory should take to respond.  Then it would proceed to scan for RAM,
perhaps by doing reads every 64k.  Then having done this, it would
know how much RAM there was, and could go back and do the writes to
initialize for ECC/Parity, then start treating those errors as error
conditions.

> In IXP data sheet memory controller section mentions only one register
> saying size and that is being overwritten by value from bootloader
> (hard coded compile time #define)
> 2 other registes are to talk to / initiate state machine of dram init
> seq, etc ..

You might want to dig through the data sheets and see if that register
is pre-initialized and instead should be read.  Or perhaps you are
dealing with a register where it has a base address and length, and
the memory controller maps the memory bus where you tell it, and the
PCI (or other bus) into another area, etc.  If you want to see how
some of this works, I would suggest looking at the docs for the
MCP-750.  You can find info about it at:

    https://mcg.motorola.com/cfm/templates/product.cfm?PageID=895&ProductID=22&PageTypeID=1

The best doc here would be the MCP750A/PG6, where on page 1-4 (page 30
in the PDF), you will see how these bridges come together, and it will
talk about some of the register settings on the Falcon memory
controller and Raven PCI bridge later in that section.  BTW...on that
doc, the Falcon/Raven combo would essentially be the northbridge of a
x86 machine, and the peripheral bus controller and PCI-to-PCI bridge
would be the southbridge.

> Seem to me a dead wall ahead -;)

No.  Just some work getting the right person to talk to at the
vendors, getting management to get the NDA in place, and then lots of
reading.  I should know, as my group at my employer is doing the same
thing with some Intel HW for a network switch.

- Doug

-- 
Douglas Wade Needham - KA8ZRT        UN*X Consultant & UW/BSD kernel programmer
Email:  cinnion @ ka8zrt . com       http://cinnion.ka8zrt.com
Disclaimer: My opinions are my own.  Since I don't want them, why
            should my employer, or anybody else for that matter! 



