Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MbLRd-0005K2-G2
	for mharc-grub-devel@gnu.org; Wed, 12 Aug 2009 17:33:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MbLRa-0005HD-IG
	for grub-devel@gnu.org; Wed, 12 Aug 2009 17:33:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MbLRU-0005EP-Sf
	for grub-devel@gnu.org; Wed, 12 Aug 2009 17:33:13 -0400
Received: from [199.232.76.173] (port=35881 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MbLRU-0005EM-Fc
	for grub-devel@gnu.org; Wed, 12 Aug 2009 17:33:08 -0400
Received: from smtp2.cogeco.ca ([216.221.81.29]:16804 helo=fipsb02.cogeco.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <belfrancis2001@yahoo.ca>) id 1MbLRU-0005zp-5n
	for grub-devel@gnu.org; Wed, 12 Aug 2009 17:33:08 -0400
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-Anti-Spam-Result: AsABAGPSgkpDwSPD/2dsb2JhbAAIwS8KkhuEGQWBTIYs
X-IronPort-AV: E=Sophos;i="4.43,370,1246852800"; d="scan'208";a="13069526"
Received: from d67-193-35-195.home3.cgocable.net (HELO [192.168.1.208])
	([67.193.35.195])
	by fipsb02.cogeco.net with ESMTP; 12 Aug 2009 17:33:00 -0400
From: Francis Shim <belfrancis2001@yahoo.ca>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <d7ead6de0908121309r3dfa06f2y1d304a53ee208c48@mail.gmail.com>
References: <1250103314.3547.43.camel@localhost.localdomain>
	<d7ead6de0908121309r3dfa06f2y1d304a53ee208c48@mail.gmail.com>
Content-Type: text/plain
Date: Wed, 12 Aug 2009 17:33:00 -0400
Message-Id: <1250112780.6552.15.camel@localhost.localdomain>
Mime-Version: 1.0
X-Mailer: Evolution 2.24.5 (2.24.5-2.fc10) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Memory Map information: GRUB2 vs. Legacy GRUB (GRUB1)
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
X-List-Received-Date: Wed, 12 Aug 2009 21:33:15 -0000

Hi Vlad (phcoder),

On Wed, 2009-08-12 at 22:09 +0200, Vladimir 'phcoder' Serbinenko wrote:

> > However, when I boot using GRUB2, the Memory Map seems to have been
> > written over.
> >
> > Some observations:
> >  1) Legacy GRUB seems to use a combination of ELF and Multiboot header
> > information to boot the OS image; however, GRUB2 using the "multiboot"
> > kernel type will use strictly Multiboot protocol.
> Both booters behave the same way about this. Loading ELF is a part of multiboot

Understood.  I was not sure if there was some ELF/A.OUT/Multiboot file
format that I might be missing out; hence, my query.

> >  2) The Memory Map information under GRUB2 seems to be "zeroed" which
> > leads me to believe that there must be something different in the way
> > Legacy GRUB and GRUB2 handle Data and BSS segments (ie: initializing
> > data by zeroing out).
> The most common reason is the OS zeroing it out. Legacy put the memory
> map in lowmem. GRUB2 puts it just after the kernel image. Some kernels
> may overwrite it during an initialisation phase.

That will explain it.  If GRUB2 puts the memory map just after the
kernel image then it means that the OS cannot assume that the memory
range immediately after the kernel image is free.  In fact, the
multiboot OS "must" use the provided memory map to decide what ranges of
memory are available for "dynamic memory" and which of it is free.  I
mistakenly thought that the memory map will always be in low memory and
only assume that the first 1 MB of physical memory should be left alone
at boot time to preserve the information.

BTW, why the difference?  Was putting multiboot information (eg: memory
map) in low memory clobbering BIOS information or the VGA/EGA/CGA memory
mapped areas?  Just curious.

Thanks for clearing that up!

Peace,
Frank

> >
> > I am using GRUB2 version 1.96 from the Fedora RPM repository; hence, I
> > wanted to know if a later SVN version has a fix or is there a change in
> > the specifications.
> Specifications are the same but we fixed a lot of bugs.
> >
> > Peace,
> > Frank




