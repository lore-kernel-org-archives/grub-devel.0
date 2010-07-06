Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OVwf7-0003Yl-C6
	for mharc-grub-devel@gnu.org; Mon, 05 Jul 2010 21:09:25 -0400
Received: from [140.186.70.92] (port=59225 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OVwf4-0003Xh-Go
	for grub-devel@gnu.org; Mon, 05 Jul 2010 21:09:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OVwf3-00054t-3E
	for grub-devel@gnu.org; Mon, 05 Jul 2010 21:09:22 -0400
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:47135)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OVwf2-00054i-Qp
	for grub-devel@gnu.org; Mon, 05 Jul 2010 21:09:21 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1OVwf0-0005fW-GE; Tue, 06 Jul 2010 01:09:18 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) id 1OVwey-0002ou-00; Tue, 06 Jul 2010 02:09:16 +0100
Date: Tue, 6 Jul 2010 02:09:15 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>
Message-ID: <20100706010915.GJ21862@riva.ucam.org>
References: <20100705170023.GF21862@riva.ucam.org> <4C3275C7.1020209@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4C3275C7.1020209@gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Matthew Garrett <mjg@redhat.com>,
	Andy Whitcroft <andy.whitcroft@canonical.com>
Subject: Re: [PATCH] Rework vesafb/efifb handling in GRUB
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 06 Jul 2010 01:09:23 -0000

On Tue, Jul 06, 2010 at 02:16:07AM +0200, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> On 07/05/2010 07:00 PM, Colin Watson wrote:
> > Initially I was strongly advocating using efifb for this, since, hey,
> > GRUB already uses it by default and labels it as
> > GRUB_VIDEO_LINUX_TYPE_SIMPLE, so it must be the simplest option, right?
> > Matthew pointed out that GRUB's current behaviour is actually quite
> > wrong as far as Linux is concerned.  It happens to work with the kernel
> > as it is now, because once efifb has been programmed with the
> > framebuffer base address etc. it just acts as a simple linear
> > framebuffer.  However, in the future, the Linux developers might well
> > change efifb to support the EFI virtual machine and use EFI for
> > modesetting (and they'd be entitled to do so given its name!),
> 
> IMHO it's a plain overkill. efifb main use is to supply the transition
> until the real KMS driver is loaded or for recovery situations.
> Implementing anything more than framebuffer writing seems to be work for
> nothing for me.

Firstly, as far as booting Linux is concerned I think we should be
taking the word of the Linux developers when they tell us that setting a
particular video ID is inappropriate.  It's not our business to define
their interfaces for them.

Secondly, KMS still doesn't work everywhere and so there'll still be
cases where efifb ends up sticking around permanently for one reason or
another.

> >  and at
> > this point using efifb on non-EFI systems will break.  Matthew said
> > "It's really a bug that efifb doesn't check efi_enabled before binding",
> 
> AFAIK EFI doesn't have any useful functions when bootloader is terminated.

I'd have to check on this, but I think this is by analogy with the way
some BIOS-based drivers call into the video BIOS on resume in order to
reinitialise the card.

> > All we actually need is a simple linear framebuffer that we can program
> > using the boot screen_info structure and that can support displaying
> > text quite early in kernel startup (at least to the extent of being able
> > to show output if the initramfs fails to mount the root filesystem).
> > vesafb gives us this just as well as efifb does.
> 
> No it doesn't. Passing vesafb we claim that:
> a) vesa is working
> b) mode was set by vesa.
> Both assumptions are plainly wrong when GRUB uses native driver,
> especially in vbe-free environment. This leads to kernel crash.

Interesting.  How about we program vesafb when GRUB's vbe driver is
active, then?  That at least should be perfectly reasonable, and covers
the majority of cases on BIOS systems.

> > The following patch renames GRUB_VIDEO_LINUX_TYPE_SIMPLE back to
> > something less misleading, and programs vesafb rather than efifb on BIOS
> > systems.
> 
> I'm ok to use another ID if Linux standartises the ID when bootloader
> claims "at this fb address you have a simple framebuffer with following
> characteristics, don't even try to use firmware, unload in handover to
> real driver for the same card"

I think that regardless of this we need to stop using VIDEO_TYPE_EFI,
because, frankly, the Linux developers asked us to and it's only polite.
I'd like to have something else in place, which is why I'm looking at
when we can safely use VIDEO_TYPE_VLFB, but VIDEO_TYPE_EFI isn't
documented as a simple linear framebuffer and it's really interface
abuse for us to take it over for that purpose without the kernel saying
it's OK.

Thanks,

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

