Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M0e3B-0007de-5I
	for mharc-grub-devel@gnu.org; Sun, 03 May 2009 11:56:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M0e39-0007dW-U9
	for grub-devel@gnu.org; Sun, 03 May 2009 11:56:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M0e33-0007ad-NV
	for grub-devel@gnu.org; Sun, 03 May 2009 11:56:18 -0400
Received: from [199.232.76.173] (port=54396 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M0e33-0007aN-IO
	for grub-devel@gnu.org; Sun, 03 May 2009 11:56:13 -0400
Received: from aybabtu.com ([69.60.117.155]:59999)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1M0e33-0007fq-4P
	for grub-devel@gnu.org; Sun, 03 May 2009 11:56:13 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1M0dpe-0003SE-TJ
	for grub-devel@gnu.org; Sun, 03 May 2009 17:42:23 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1M0e2y-0005f0-Ly
	for grub-devel@gnu.org; Sun, 03 May 2009 17:56:08 +0200
Date: Sun, 3 May 2009 17:56:08 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090503155608.GD21659@thorin>
References: <1240890910.29799.104.camel@mj> <20090502113928.GC28362@thorin>
	<1241324731.8745.36.camel@ct>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1241324731.8745.36.camel@ct>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Crash in usb_keyboard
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
X-List-Received-Date: Sun, 03 May 2009 15:56:20 -0000

On Sun, May 03, 2009 at 12:25:31AM -0400, Pavel Roskin wrote:
> On Sat, 2009-05-02 at 13:39 +0200, Robert Millan wrote:
> > On Mon, Apr 27, 2009 at 11:55:10PM -0400, Pavel Roskin wrote:
> > > Hello!
> > > 
> > > Running "terminal_input.usb_keyboard" crashed GRUB (or qemu it's running
> > > in).  It turns out we never check if usbdev in term/usb_keyboard.c is
> > > not NULL.  It is NULL if no USB host controllers have been detected.
> > > 
> > > I'm not sure if we even want to call grub_term_register_input() if no
> > > USB keyboard is present.
> > 
> > What if a keyboard is not present, but plugged in later?
> 
> If we add support for USB hotplug, then we'll take care of it.  I don't
> think GRUB will support interrupts, but it may get support for timers
> that would rescan the USB tree periodically.

Our alternative to interrupts has so far been polling.  Is it viable to
poll for USB keyboards every time a read is attempted?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


