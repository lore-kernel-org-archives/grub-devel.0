Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MMTkU-0000j2-Lp
	for mharc-grub-devel@gnu.org; Thu, 02 Jul 2009 17:23:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MMTkS-0000gK-Tm
	for grub-devel@gnu.org; Thu, 02 Jul 2009 17:23:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MMTkO-0000cB-7f
	for grub-devel@gnu.org; Thu, 02 Jul 2009 17:23:16 -0400
Received: from [199.232.76.173] (port=33268 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MMTkO-0000bx-31
	for grub-devel@gnu.org; Thu, 02 Jul 2009 17:23:12 -0400
Received: from mx20.gnu.org ([199.232.41.8]:11641)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MMTkN-000054-Kk
	for grub-devel@gnu.org; Thu, 02 Jul 2009 17:23:11 -0400
Received: from c60.cesmail.net ([216.154.195.49])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <proski@gnu.org>) id 1MMTkN-0006lO-3o
	for grub-devel@gnu.org; Thu, 02 Jul 2009 17:23:11 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 02 Jul 2009 17:23:09 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id 6AFD634C6D
	for <grub-devel@gnu.org>; Thu,  2 Jul 2009 17:30:47 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <d7ead6de0907021238j487be835wba581fbb2bc626f5@mail.gmail.com>
References: <ca0f59980907020148l2028fb3fl706fecc7d8d00f4d@mail.gmail.com>
	<1246557074.30158.20.camel@mj>
	<d7ead6de0907021238j487be835wba581fbb2bc626f5@mail.gmail.com>
Content-Type: text/plain
Date: Thu, 02 Jul 2009 17:23:07 -0400
Message-Id: <1246569787.20370.46.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.2 (2.26.2-1.fc11) 
Content-Transfer-Encoding: 7bit
X-Detected-Operating-System: by mx20.gnu.org: Genre and OS details not
	recognized.
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: Some ideas about new features of grub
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
X-List-Received-Date: Thu, 02 Jul 2009 21:23:17 -0000

On Thu, 2009-07-02 at 21:38 +0200, Vladimir 'phcoder' Serbinenko wrote:

> > I don't care about MS DOS.  Other OSes should not need GRUB.  If you
> > want GRUB to be a supervisor or a microkernel, it's better that GRUB
> > loads them instead of incorporating their functionality.
> >
> This isn't about just msdos. Disk emulation may need this design
> change. It may be used in future for booting proprietary OSes from
> disk images.But it shouldn't matter for free OSes which either support
> initrd in some form or such feature can be added to them. I wouldn't
> spend a lot of effort to implement something which is useful only for
> proprietary OSes. Leaving entire grub is perhaps a bit of overkill. I
> would prefer another approach: compile kernel twice: once as normal
> kernel and another time as kernel for persistent grub. Modules can be
> the same. This approach has an advantage of not increasing core.img
> size (we already not too far from the wall) while implementing kernel
> feature. We should take more care about core.img size
> But another reason

OK, whoever wants to implement that will need to provide a use case.

> >> LUA integration.
> >> LUA is quite powerful, it's more suitable to do complicated task than
> >> sh script. For example, we can use it to detect os at runtime,
> >> implement simple commands, or draw the graphic menu.
> >
> > Yes, I think LUA improvements should continue.  We may switch to a LUA
> > implementation of grub.cfg at some point.
> >
> Even if LUA is great I don't agree with its usage as default. LUA is
> under a bit different copyright license. While it's ok for it to be
> incorporated and used you should be able to use grub even without LUA.
> Additionally at least some feature aren't too hard to implement in sh
> and I find sh more appropriate for menu generation.

I really like the idea of looking for the kernels on the fly.  If we can
do it in sh, let's do it.

> > Hard drives and CD-ROMs are usually large and would take a lot of space
> > in memory that would need to remain allocated.  I think we need a strong
> > case to start that effort.
> >
> Todays RAM is usually big enough. This feature would mainly be used to
> boot install images and not normal OSes and install image + memory
> needed for installer usually fits 1GiB. On the other hand small
> laptops and netbook usualy have no CD. It would also be possible not
> to store the image in RAM and read it directly from disk if grub's
> drivers are left in memory one way or another.

I think keeping the whole GRUB in memory for that purpose would be a
major overkill.  I would probably create a file map on the disk (like,
sectors 0-10 of the file are in sectors 1000-1010 of the disk etc) and
leave a simple interrupt handler that would emulate a BIOS disk by using
that map.

But I don't see it as priority.

> > I'd rather see an effort to support CD-ROM and other ATAPI devices
> > without disrupting BIOS access to the hard drives and floppies.
> You can't have 2 disk drivers operation on same device without taking
> some risk.

Floppies are not the same device.  Yes, there is some risk accessing a
CD-ROM while BIOS accesses a hard drive on the same controller.  But I
think GRUB would never do it in parallel.

>  I would prefer ehci driver and floppy driver if someone
> still needs them

USB needs work, that's for sure.

Floppies can be supported via int 13 even if the ATA module is in use.
Or we can use int 40 to be extra safe.

> >  We also
> > need AHCI support.
> >
> Isn't it already the case?

I don't see it.

-- 
Regards,
Pavel Roskin


