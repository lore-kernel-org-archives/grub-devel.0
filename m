Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HyYKM-00076F-Jq
	for mharc-grub-devel@gnu.org; Wed, 13 Jun 2007 15:16:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HyYKK-00073O-0x
	for grub-devel@gnu.org; Wed, 13 Jun 2007 15:16:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HyYKJ-00072f-Ek
	for grub-devel@gnu.org; Wed, 13 Jun 2007 15:16:19 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HyYKJ-00072B-0w
	for grub-devel@gnu.org; Wed, 13 Jun 2007 15:16:19 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1HyYKI-0002S4-Nt
	for grub-devel@gnu.org; Wed, 13 Jun 2007 15:16:18 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1HyYKH-000315-FQ
	for grub-devel@gnu.org; Wed, 13 Jun 2007 21:16:17 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1HyYLF-00008w-HY
	for grub-devel@gnu.org; Wed, 13 Jun 2007 21:17:17 +0200
Date: Wed, 13 Jun 2007 21:17:17 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070613191717.GA484@aragorn>
References: <8c0c43de0706130533y1dbec4b6ka302af5f8960b2ea@mail.gmail.com>
	<20070613142842.GB13859@aragorn> <87lken91t1.wl@dekkers.cx>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87lken91t1.wl@dekkers.cx>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Subject: Re: QEMU and ElTorito and EDD 3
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
X-List-Received-Date: Wed, 13 Jun 2007 19:16:20 -0000

On Wed, Jun 13, 2007 at 07:55:38PM +0200, Jeroen Dekkers wrote:
> > > "FATAL: Int13 eltorito call with AX=4D00. Please report" (see screenshot)
> > > 
> > > ... which I will (report, that is) :)
> > > 
> > > But I thought I'd share the find first.. Looks like I'm going to have
> > > to use either a different emulator (vmware&co.) or a real PC... What
> > > do you folks suggest?
> > 
> > I was about to suggest bochs, but then found:
> > 
> >   ./bochs-2.3/bios/rombios.c:      BX_PANIC("Int13 eltorito call with AX=%04x. Please report\n",AX);
> > 
> > You could also try with virtualbox, which is (non-copyleft) free software.  It
> > doesn't work on x86_64 hosts though.
> 
> Aren't they also using the bochs BIOS?

That was the point :-)

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


