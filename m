Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IqsvN-0006JW-Rs
	for mharc-grub-devel@gnu.org; Sat, 10 Nov 2007 11:11:09 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IqsvL-0006Ib-Nh
	for grub-devel@gnu.org; Sat, 10 Nov 2007 11:11:07 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IqsvG-0006HB-N9
	for grub-devel@gnu.org; Sat, 10 Nov 2007 11:11:06 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IqsvG-0006H8-I6
	for grub-devel@gnu.org; Sat, 10 Nov 2007 11:11:02 -0500
Received: from smtp-vbr3.xs4all.nl ([194.109.24.23])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1IqsvG-0002d7-9C
	for grub-devel@gnu.org; Sat, 10 Nov 2007 11:11:02 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr3.xs4all.nl (8.13.8/8.13.8) with ESMTP id lAAGB0Z8019881
	for <grub-devel@gnu.org>; Sat, 10 Nov 2007 17:11:01 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <889302.84369.qm@web56902.mail.re3.yahoo.com>
Mail-Copies-To: mgerards@xs4all.nl
Date: Sat, 10 Nov 2007 17:11:34 +0100
In-Reply-To: <889302.84369.qm@web56902.mail.re3.yahoo.com> (Scott A. Tovey's
	message of "Wed, 31 Oct 2007 13:43:19 -0700 (PDT)")
Message-ID: <87ir4agjwp.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: Grub 2 functionality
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
X-List-Received-Date: Sat, 10 Nov 2007 16:11:08 -0000

Scott A Tovey <satovey@yahoo.com> writes:

Hi,

> I have two questions.
>
> 1. Will grub2 be taking over the hard drive
> recognition from the BIOS?

It can be done, but it is not preferred.  We are working on this.

> I believe that the Max OS X boots without using
> the BIOS hard drive IO. This allows the OS to
> boot on any hardware regardless of whether the
> BIOS can recognize the entire drive or not.

It uses EFI.  It's still using firmware, just a different kind of
firmware.  GRUB 2 is capable of running on EFI.

> If GRUB had this functionality and provided the
> hard drive parameters to the OS instead of the
> BIOS, it would enable many older systems that do
> not have a flashable BIOS to be upgraded with
> newer hard drives and utilized as low grade
> servers or backup storage devices.

We should all switch to LinuxBIOS someday. ;-)

If you are using GNU/Linux, GRUB2+ATA can be used on a PC BIOS.

> Besides the benefit to older hardware, it would
> be good for Linux and other OS' that chose to use
> GRUB as the boot loader.

Not if that older OS uses the BIOS.  Because GRUB can access the
harddisk and load the OS, but if the OS can't access the hardware it
will not work.

> 2. Is there an installer that would allow me to
> install GRUB on my system without having to
> install Linux?

You could use a floppy/CDROM.  From which OS do you want to install?

--
Marco




