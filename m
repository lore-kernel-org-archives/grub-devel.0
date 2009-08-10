Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MaTsu-0005EU-1t
	for mharc-grub-devel@gnu.org; Mon, 10 Aug 2009 08:21:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MaTss-0005EP-MQ
	for grub-devel@gnu.org; Mon, 10 Aug 2009 08:21:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MaTso-0005DP-2b
	for grub-devel@gnu.org; Mon, 10 Aug 2009 08:21:50 -0400
Received: from [199.232.76.173] (port=60241 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MaTsn-0005DG-T1
	for grub-devel@gnu.org; Mon, 10 Aug 2009 08:21:45 -0400
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:42593)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1MaTsn-0005dv-BV
	for grub-devel@gnu.org; Mon, 10 Aug 2009 08:21:45 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1MaTsn-0005p5-VC
	for grub-devel@gnu.org; Mon, 10 Aug 2009 12:21:46 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1MaTsj-00034G-00; Mon, 10 Aug 2009 13:21:41 +0100
Date: Mon, 10 Aug 2009 13:21:41 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090810122141.GV11691@riva.ucam.org>
References: <20090810110102.GP11691@riva.ucam.org>
	<d7ead6de0908100505w2e3f38b9o151db8fbc0c5870d@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d7ead6de0908100505w2e3f38b9o151db8fbc0c5870d@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Improve handling of "keep" in gfxpayload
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
X-List-Received-Date: Mon, 10 Aug 2009 12:21:50 -0000

On Mon, Aug 10, 2009 at 02:05:15PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> Colin Watson wrote:
> > This doesn't quite work perfectly yet. It's better than before - I've
> > tested this, and if everything works properly then the result is a
> > smooth zero-flicker transition, which is wonderful. However, if
> > something goes wrong before the kernel starts a framebuffer then it has
> > no way to display any text at all, and it doesn't seem to start one
> > until relatively late for me. It may be that the next step here is to
> > try to explicitly tell the kernel to set the correct VESA mode rather
> > than using 0x0F04, but I thought I'd send this patch anyway in the
> > meantime ...
> 
> What is the linux behaviour with 0x0F04? Does it just keep the mode?

Yes, it completely skips modesetting.

> What if the same mode is passed as a value? Does linux redoes the
> modesetting?

Yes, which permits it to display text since now it's set up a linear
framebuffer.

> If 0x0F04 works ok I would prefer to always pass it when kernel is
> booted in graphical mode. VESA mode numbers are an artifact and when
> grub2 has its own graphical drivers it won't correspond to anything.

It's not the best solution; it's just closer than what's there right
now. The problem with 0x0F04 is that the kernel doesn't know how to
display text until it brings up its own framebuffer, and we need to
figure out how to tell vesafb to come up early so that the kernel can
display text if necessary. At the moment it seems that (a) either 0x0F04
or a VESA mode number is appropriate if GRUB is booting in graphical
mode; (b) kernel work is needed to do better; (c) as such it is probably
not appropriate for GRUB to boot Linux in graphical mode by default just
yet.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


