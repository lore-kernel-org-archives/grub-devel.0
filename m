Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NZLyG-0003Hk-Gk
	for mharc-grub-devel@gnu.org; Mon, 25 Jan 2010 05:15:00 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NZLyE-0003HV-3i
	for grub-devel@gnu.org; Mon, 25 Jan 2010 05:14:58 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NZLy8-0003HG-2s
	for grub-devel@gnu.org; Mon, 25 Jan 2010 05:14:56 -0500
Received: from [199.232.76.173] (port=55348 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NZLy7-0003HD-Qq
	for grub-devel@gnu.org; Mon, 25 Jan 2010 05:14:51 -0500
Received: from smarthost01.mail.zen.net.uk ([212.23.3.140]:41779)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1NZLy7-0001nz-E5
	for grub-devel@gnu.org; Mon, 25 Jan 2010 05:14:51 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost01.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1NZLy3-0007s7-NL
	for grub-devel@gnu.org; Mon, 25 Jan 2010 10:14:47 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1NZLy3-0006cA-00; Mon, 25 Jan 2010 10:14:47 +0000
Date: Mon, 25 Jan 2010 10:14:46 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20100125101446.GG6676@riva.ucam.org>
References: <201001182117.41329.szymon@janc.net.pl>
	<20100118205508.GX5847@riva.ucam.org>
	<201001202250.25774.szymon@janc.net.pl>
	<20100125075533.GG13584@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20100125075533.GG13584@thorin>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost01-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] make 'sleep --interruptible 0' interruptible
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 25 Jan 2010 10:14:58 -0000

On Mon, Jan 25, 2010 at 08:55:33AM +0100, Robert Millan wrote:
> On Wed, Jan 20, 2010 at 10:50:25PM +0100, Szymon Janc wrote:
> > Colin Watson wrote:
> > > On the PC architecture, you can't check for Escape without having some
> > > kind of delay.  Only modifier keys can be checked instantaneously.
> > > 
> > > http://bazaar.launchpad.net/~ubuntu-core-dev/ubuntu/lucid/grub2/lucid/annot
> > > ate/head%3A/debian/patches/951_sleep_shift.diff has an alternative patch
> > >  which may be helpful, and links to previous discussions.
> > 
> > Hmm now I see that this trivial case is no so trivial at all. Yet it would be 
> > nice to have unified sollution for GRUB_HIDDEN_TIMEOUT.
> > 
> > Maybe extra command especially for user interactivity? It would combine 
> > functionality of sleep and keystatus without need to worry about restrictions 
> > mentioned in previous discussion.
> > I know that this is somewhat redundant but it looks like it would be very hard 
> > for 'clean' solution.
> 
> We're going to migrate to hardware drivers (at_keyboard / usb_keyboard) in the
> near future.  I guess this resolves the stated problem, so I wouldn't invest a
> lot of effort in finding other solutions to it.

If anything, at_keyboard currently makes the problem worse.

The reason we can tell instantaneously whether a modifier key is held
down is that the BIOS remembers that state and exposes it in a magic
memory location.  For other keys, we just get make and break keycodes
when those keys are pressed and released respectively.  at_keyboard
deals with modifiers by tracking make and break keycodes, but this does
not cope with the case where a modifier key was held down when GRUB
starts.  In the case of a very short timeout, it is much more common for
a modifier key to be already held down when GRUB starts (i.e. user
presses the power button and then leans on Shift until something
happens), rather than the user managing to press the modifier key in
just the right window of time.

I think that, on BIOS systems, at_keyboard should "import" the state of
modifier keys from the BIOS when it starts up, and then track make and
break keycodes from then on.  That would deal with the regression from
the BIOS-based driver, at the cost of reintroducing a small dependency
on the BIOS (but it would just be at startup time and would consist only
of checking a memory location).

Either way, it's still not possible to check for non-modifier keys
without having some kind of delay, since the BIOS hasn't tracked those
keys from system startup for us, so the stated problem still stands.  As
far as I know, this problem is simply insoluble in GRUB on BIOS-based
systems.  (The problem isn't unique to BIOS either.)

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


