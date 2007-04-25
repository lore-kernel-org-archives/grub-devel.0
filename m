Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HggcG-0001uD-DK
	for mharc-grub-devel@gnu.org; Wed, 25 Apr 2007 08:29:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HggcF-0001tr-0O
	for grub-devel@gnu.org; Wed, 25 Apr 2007 08:28:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HggcD-0001tF-2O
	for grub-devel@gnu.org; Wed, 25 Apr 2007 08:28:58 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HggcC-0001tC-VT
	for grub-devel@gnu.org; Wed, 25 Apr 2007 08:28:56 -0400
Received: from smtp-vbr5.xs4all.nl ([194.109.24.25])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1HggWZ-00060n-OP
	for grub-devel@gnu.org; Wed, 25 Apr 2007 08:23:08 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr5.xs4all.nl (8.13.8/8.13.8) with ESMTP id l3PCN6pp028968
	for <grub-devel@gnu.org>; Wed, 25 Apr 2007 14:23:06 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <8c0c43de0704210717q3e2cc21wfb2e4c4a23d049be@mail.gmail.com>
Mail-Copies-To: mgerards@xs4all.nl
Date: Wed, 25 Apr 2007 14:28:23 +0200
In-Reply-To: <8c0c43de0704210717q3e2cc21wfb2e4c4a23d049be@mail.gmail.com>
	(Alex Roman's message of "Sat, 21 Apr 2007 10:17:10 -0400")
Message-ID: <87ejm863ko.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: FreeBSD 4.6-4.9
Subject: Re: My Summer of Code Project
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
X-List-Received-Date: Wed, 25 Apr 2007 12:28:59 -0000

"Alex Roman" <alex.roman@gmail.com> writes:

Hi Alex,

> My name is Alex Roman and I have been selected as a Summer of Code
> student for the GRUB2 project. I thought I'd introduce myself and my
> project. I am a second year student at the University of Waterloo
> (just finished 2A, first term of second year). I have experience
> developing in low-level environments in C and assembly.

Welcome!  If you have any questions, don't be afraid to ask on the
list and I won't mind if you ask me things about GRUB 2,
etc. off-list.

There is also a GRUB 2 IRC channel (#grub on irc.freenode.net) where
GRUB 2 developers waste some of their time :-).

> Now about my project. I will be adding CD-ROM booting functionality to
> GRUB2. The first stage of the project will attempt to use BIOS calls
> to achieve this functionality (which is, of course, dependent on the
> BIOS's capabilities, standards compliance, etc.). The second stage
> will involve writing a complete ATA/ATAPI driver which would bypass
> the BIOS completely, thus allowing it to work on virtually any system
> out there.

That sounds great!

> Unfortunately I only have access to ATAPI CD-ROM drives, so I won't be
> able to work on SCSI and/or USB, however I will try to separate the
> system to load the boot image from the driver itself as much as
> possible so that future driver developments for SCSI and USB will just
> be sort of drop-in replacements.

There is an iso9660 fs implementation already, so you only need to
provide a block driver.  After that it is easy to test if it works.

If you want to know how to write a block driver for GRUB, have a look
at loopback.c.  Or have a look at the block driver for open firmware.
Both are quite easy to understand.  But don't be afraid to ask
questions about the design of GRUB 2.

> So, just thought I'd talk a bit about what I'll be doing...

Please keep talking :-).  Really, it is a waste of time if you are
heading in the wrong direction.  Share your ideas, send patches to the
list if you want us to review your code, etc.

Feedback is one of the things that makes it great to work on Free
Software projects.  You communicate with lots of people, you learn new
stuff, it improves the quality of your code, etc.

Don't be afraid to look stupid by asking stupid questions or by
sending in patches which don't look really nice.

> Thank you for your attention and time. I'm sure I'll have lots of
> questions in the months to come. :)

:-)

--
Marco



