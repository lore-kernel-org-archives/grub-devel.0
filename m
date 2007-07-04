Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I67R1-0004Fb-Fk
	for mharc-grub-devel@gnu.org; Wed, 04 Jul 2007 12:10:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I67Qz-0004FW-UD
	for grub-devel@gnu.org; Wed, 04 Jul 2007 12:10:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I67Qw-0004FJ-T6
	for grub-devel@gnu.org; Wed, 04 Jul 2007 12:10:29 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I67Qw-0004FG-O0
	for grub-devel@gnu.org; Wed, 04 Jul 2007 12:10:26 -0400
Received: from pop-canoe.atl.sa.earthlink.net ([207.69.195.66])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hollis@penguinppc.org>) id 1I67Qw-0004rE-DM
	for grub-devel@gnu.org; Wed, 04 Jul 2007 12:10:26 -0400
Received: from user-0vvdafg.cable.mindspring.com ([63.246.169.240]
	helo=[192.168.0.2])
	by pop-canoe.atl.sa.earthlink.net with esmtp (Exim 3.36 #1)
	id 1I67Qm-0000UZ-00; Wed, 04 Jul 2007 12:10:16 -0400
From: Hollis Blanchard <hollis@penguinppc.org>
To: Robert Millan <rmh@aybabtu.com>, Stefan Reinauer <stepan@coresystems.de>
In-Reply-To: <20070702124849.GA15786@coresystems.de>
References: <20070702081709.GA14970@aragorn>
	<20070702124849.GA15786@coresystems.de>
Content-Type: text/plain
Date: Wed, 04 Jul 2007 11:10:15 -0500
Message-Id: <1183565415.7721.31.camel@diesel>
Mime-Version: 1.0
X-Mailer: Evolution 2.8.3 (2.8.3-2.fc6) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: Solaris 8 (1)
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: PowerMac hack breaks Efika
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
X-List-Received-Date: Wed, 04 Jul 2007 16:10:30 -0000

On Mon, 2007-07-02 at 14:48 +0200, Stefan Reinauer wrote:
> * Robert Millan <rmh@aybabtu.com> [070702 10:17]:
> > The following lines in grub_ofconsole_init():
> > 
> >   /* The latest PowerMacs don't actually initialize the screen for us, so we
> >    * use this trick to re-open the output device.  */
> >   grub_ieee1275_interpret ("output-device output", 0);
> > 
> > break Efika (SmartFirmware) and possibly other implementations.  After this
> > command is run, all console output is supressed.
>  
> > I'm not sure why (found that via regression test), but on Efika the
> > output-device is screen (/pci@80000000/display@10).
>  
> Can you examine the output property of the /chosen node and see what its
> original vallue is?
> 
> > I suppose the right fix would be to check for PowerMacs before running this,
> > but I'm not sure how.  Any ideas?
>  
> There's some property in the / or /cpu or /openprom noe that can be
> used. Don't have a ppc machine from Apple here right now.
> 
> Why does Apple Powerbook need this? What's their default output device?

(Note: this is about PowerMacs too, not just PowerBooks.)

The default output device is a graphics card. However, console output
doesn't actually display to the default output device (presumably to
preserve Apple's logo splash screen). Yes, this violates section 7.4.5
of IEEE1275.

To get console output, we need to open the output device. However, we
can't hardcode a particular device (e.g. the "screen" device alias),
since that could break users with serial console.

'output-device' returns a string specifying the default output device.
'output' changes console output to the specified device. In other words,
this command opens the output device that should already be open.

I believe I tested this code on briQ, which shares a code lineage with
Efika, but Efika certainly could have broken something.

It's entirely possible that a particular firmware does not correctly
implement these commands. We already have a framework for such cases,
and we already work around SmartFirmware bugs with it.
     1. define a GRUB_IEEE1275_FLAG_BROKEN_OUTPUT flag in
        include/grub/ieee1275/ieee1275.h
     2. call grub_ieee1275_set_flag() in grub_ieee1275_find_options()
     3. use grub_ieee1275_test_flag() in grub_ofconsole_init()

-Hollis



