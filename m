Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JFYZM-0000hh-FZ
	for mharc-grub-devel@gnu.org; Thu, 17 Jan 2008 12:30:24 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JFYZK-0000gs-6f
	for grub-devel@gnu.org; Thu, 17 Jan 2008 12:30:22 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JFYZJ-0000gW-I6
	for grub-devel@gnu.org; Thu, 17 Jan 2008 12:30:21 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JFYZJ-0000gS-FB
	for grub-devel@gnu.org; Thu, 17 Jan 2008 12:30:21 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1JFYZJ-00020D-2w
	for grub-devel@gnu.org; Thu, 17 Jan 2008 12:30:21 -0500
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 17 Jan 2008 12:30:20 -0500
Received: from [192.168.1.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id E43AB618FE3
	for <grub-devel@gnu.org>; Thu, 17 Jan 2008 12:30:19 -0500 (EST)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080117121758.GA2399@thorin>
References: <20080113191251.GA9050@thorin> <20080115200824.GA2881@thorin>
	<20080117025433.ez1grtxjdcc4ckgk@webmail.spamcop.net>
	<20080117121758.GA2399@thorin>
Content-Type: text/plain
Date: Thu, 17 Jan 2008 12:30:19 -0500
Message-Id: <1200591019.6845.28.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.2 (2.12.2-3.fc8) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: help with powerpc asm (moving grub_ieee1275_entry_fn
	initialization to crt0.S)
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
X-List-Received-Date: Thu, 17 Jan 2008 17:30:22 -0000


On Thu, 2008-01-17 at 13:17 +0100, Robert Millan wrote:
> On Thu, Jan 17, 2008 at 02:54:33AM -0500, Pavel Roskin wrote:
> > Quoting Robert Millan <rmh@aybabtu.com>:
> > 
> > >Here's an incomplete (missing powerpc & sparc) version of the patch that
> > >would sanitize this function call.
> > 
> > I don't see why it needs to be done across the board.  Maybe you have  
> > further simplifications in mind?
> 
> What do you mean?  The problem I find is that forcing this to be the third
> parameter of cmain makes it look like cmain has been adapted to accomodate
> for this particular cpu.

Oh, I didn't realize that kern/powerpc/ieee1275/cmain.c is actually used
by the i386-ieee1275 build.  That's misleading!  Perhaps it should be
moved to kern/ieee1275/

Anyway, Sparc code doesn't use cmain() in any way.  It starts
immediately with the function _start() written in C.  So you shouldn't
worry about breaking Sparc.

Please feel free to integrate the PowerPC part of my patch into your
patch, as it indeed needs to be committed at once.

> Another option would be to have just one param.  This would be the cleanest
> on i386, since the call from OFW already uses -mregparm=1 for the callback
> address, but I don't know about powerpc.

I would prefer that we don't choose global CFLAGS to adjust one
function.  There is a "regparm" attribute that can be used on cmain() on
i386 architecture.

But if you want to keep cmain() shared between architectures, then the
cleanest approach would be to take care of grub_ieee1275_entry_fn before
cmain() is called.  It doesn't have to be in assembly.  Sparc can still
use its _start function to set grub_ieee1275_entry_fn and then call
cmain().

> > --- a/kern/powerpc/ieee1275/crt0.S
> > +++ b/kern/powerpc/ieee1275/crt0.S
> > @@ -38,5 +38,9 @@ _start:
> >  2:	stwu	2, 4(6) /* We know r2 is already 0 from above.  */
> >  	bdnz	2b
> > 
> > +	/* Store r5 in grub_ieee1275_entry_fn */
> > +	lis	9, grub_ieee1275_entry_fn@ha
> > +	stw	5, grub_ieee1275_entry_fn@l(9)
> 
> I thought you'd also need to remove stuff.  Isn't there code above this that
> pushes the 3 parameters onto the stack?

Arguments are transmitted in registers r3, r4 and r5.  Nothing is passed
on the stack.  r5 has the data we want to be in grub_ieee1275_entry_fn.

The first instruction takes the high 16 bits of the
grub_ieee1275_entry_fn address and put is to register 9.  Register 9 is
the favorite choice for memory operations, as it has no special purpose
and doesn't need to be preserved.

The second instruction places the contents of register 5 into an address
pointed to by the register 9 plus the lower 16 bits of the 
grub_ieee1275_entry_fn address.

A 32-bit constant cannot be loaded in one operation, since all PowerPC
commands are 32-bit, and it simply won't fit one command.

-- 
Regards,
Pavel Roskin


