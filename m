Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DVjQt-0001Yi-4q
	for mharc-grub-devel@gnu.org; Wed, 11 May 2005 01:06:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DVjQq-0001XA-Hj
	for grub-devel@gnu.org; Wed, 11 May 2005 01:06:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DVjPu-00016c-NK
	for grub-devel@gnu.org; Wed, 11 May 2005 01:05:58 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DVjPt-0000tQ-6K
	for grub-devel@gnu.org; Wed, 11 May 2005 01:05:53 -0400
Received: from [68.164.221.210] (helo=mailgate.ka8zrt.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DVj6h-0008Bb-UV
	for grub-devel@gnu.org; Wed, 11 May 2005 00:46:04 -0400
Received: from pell.home.ka8zrt.com (pell.home.ka8zrt.com [192.168.0.2])
	by mailgate.ka8zrt.com (8.13.3/8.12.10) with ESMTP id j4B4dF0C008985
	for <grub-devel@gnu.org>; Wed, 11 May 2005 00:39:15 -0400 (EDT)
Received: from pell.home.ka8zrt.com (localhost [127.0.0.1])
	by pell.home.ka8zrt.com (8.12.10/8.12.10) with ESMTP id j4B4dEvx029129
	for <grub-devel@gnu.org>; Wed, 11 May 2005 00:39:14 -0400 (EDT)
Received: (from cinnion@localhost)
	by pell.home.ka8zrt.com (8.12.10/8.12.10/Submit) id j4B4dEbs029128
	for grub-devel@gnu.org; Wed, 11 May 2005 00:39:14 -0400 (EDT)
Date: Wed, 11 May 2005 00:39:14 -0400
From: Douglas Wade Needham <site.grub@ka8zrt.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20050511043914.GA29115@pell.home.ka8zrt.com>
References: <20050510085058.DEF762FAC4@smtp.263.net>
	<87y8an4emu.fsf@student.han.nl>
	<29f91651050510032358cc2370@mail.gmail.com>
	<20050510121347.GA13949@openbios.org>
	<29f916510505101911649ac1b7@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <29f916510505101911649ac1b7@mail.gmail.com>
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
X-List-Received-Date: Wed, 11 May 2005 05:06:53 -0000

First the northbridge/southbridge.  Here is a pic..


                                    +--------+  +----------+
                                    |  CPU   |--| L2 CACHE |
                                    +--------+  +----------+
                                        |
                                        |  CPU Bus
                                        |
                                 +-------------+    +-----+
                                 | Northbridge |----| RAM |
                                 +-------------+    +-----+
                                        |
                                        | Local Bus (typ. PCI)
                                        |
                                 +-------------+
                                 | Southbridge |
                                 +-------------+
                                        |
                                        |
                                        | Periph Bus (PCI, ISA.)
                                        |

The northbridge is primarily responsible for memory control, as well
as providing a common bus for other controllers and bridge chips.
Most of the time, this is a PCI bus.  The southbridge, OTOH is the one
which is more versatile, typically acting as a bridge between the
intermediate bus and other busses used for peripherals (ISA, PCI,
etc.).  Since fewer chips is often a major design goal, the
southbridge also tends to include things like an IDE controller,
floppy controller, COM ports, etc.  In some cases, the north and south
bridges may be combined into a single chip.  In other cases (such as
on the MCP-750), the northbridge is actually split in two, and the
local bus functionallity is separated from the memory controller
function, and both talk directly to the CPU.

As for details on your bridge chips, you will probably need to do a
NDA with some vendor to get the spec sheets which tell you the
details.  The chip which has responsibility for the memory, which is
generally your northbridge (such as a Intel 440BX), will during
initialization do reads of special info on your memory modules using
I2C cycles.  As a result, this chip can determine parameters such as
RAM speed, size, etc.  Some bridge chips will do this as a result of a
reset, while others may require a command to be issued to do this.
Now from what I have seen, more will do it automatically when the reset
signal is asserted, instead of requiring for a command to be issued.

BTW...reading this sort of information is generally done by the boot
firmware (e.g. "BIOS"), as it is often needed so that it knows where
the bootstrap can be loaded.  It is also sometimes the case that the
bootstrap will not read this information itself, but will instead
either be passed the info, or will load the main program (kernel,
etc.) based upon a set of assumptions.

- Doug

Quoting alfred hitch (alfred.hitch@gmail.com):
> Hi Stefan,
> 
> thanks for your reply, 
> but I am still not very clear on how this is done by say bios on x86
> plattforms, ?
> can u please expain in more detail abt this north bridge , south
> bridge thing .. ?
> 
> I would like to try and recreate the same way of probing for our set
> up, may be its not that portable , but atleast works on our series of
> products ..
> 
> What registers are these ? 
> 
> Cheers,
> Alfred
> 
> On 5/10/05, Stefan Reinauer <stepan@openbios.org> wrote:
> > * alfred hitch <alfred.hitch@gmail.com> [050510 12:23]:
> > > anyways, how can u get this from processor also ?
> > 
> > The processor has little to nothing to do with this.. it's dependent on
> > the northbridge and southbridge.
> > 
> > > I vaguely remember see'ing some code where someone on a i386 based
> > > plattform but WITHOUT bios, used smbus protocol to talk to a device
> > > across PIIX4 to get the info.
> > 
> > Which might work on one motherboard and fail on another. Even if they
> > both have a PIIX4.
> > 
> > > I am not familiar with PC architecture, so can someone tell me if
> > > there is some standard chip  (memory controller? ?) where one can read
> > > this on PC type arch. atleast ?
> > 
> > No. Not in a portable way. That's why BIOS provides the e820 table.
> > 
> > > I am on  a IXDP425 plattform, and so far I cannot see any such
> > > register on the data sheets ..
> > 
> > They are usually not disclosed in publically available datasheets.
> > 
> >   Stefan
> > 
> > 
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
> >
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel

-- 
Douglas Wade Needham - KA8ZRT        UN*X Consultant & UW/BSD kernel programmer
Email:  cinnion @ ka8zrt . com       http://cinnion.ka8zrt.com
Disclaimer: My opinions are my own.  Since I don't want them, why
            should my employer, or anybody else for that matter! 


