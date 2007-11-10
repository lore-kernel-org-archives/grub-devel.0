Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Iqu7F-0003NI-Av
	for mharc-grub-devel@gnu.org; Sat, 10 Nov 2007 12:27:29 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Iqu7E-0003Mr-9N
	for grub-devel@gnu.org; Sat, 10 Nov 2007 12:27:28 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Iqu78-0003LZ-Gm
	for grub-devel@gnu.org; Sat, 10 Nov 2007 12:27:27 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Iqu78-0003LU-ER
	for grub-devel@gnu.org; Sat, 10 Nov 2007 12:27:22 -0500
Received: from smtp-vbr2.xs4all.nl ([194.109.24.22])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1Iqu76-0006Xl-1t
	for grub-devel@gnu.org; Sat, 10 Nov 2007 12:27:22 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr2.xs4all.nl (8.13.8/8.13.8) with ESMTP id lAAHRBfk044054
	for <grub-devel@gnu.org>; Sat, 10 Nov 2007 18:27:11 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20070907082834619024.250426d7@optonline.net>
	<20070908100925822183.0ef2b076@optonline.net>
	<20070910141908538291.7eae9060@optonline.net>
Mail-Copies-To: mgerards@xs4all.nl
Date: Sat, 10 Nov 2007 18:27:45 +0100
In-Reply-To: <20070910141908538291.7eae9060@optonline.net> (Charles Turner's
	message of "Mon, 10 Sep 2007 14:19:08 -0400")
Message-ID: <87ve8adn8u.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: error: "no free pages available"?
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
X-List-Received-Date: Sat, 10 Nov 2007 17:27:28 -0000

Charles Turner <vze26m98@optonline.net> writes:

> Wow, tough crowd on this list...

It seemed we all picked the same time to be very busy :-/

> Pursuant to my previous email, I placed grub_printf() statements at 
> approximately line #351 and #606 in the file loader/i386/efi/linux.c. 
> That would be where grub_rescue_cmd_linux() and 
> grub_rescue_cmd_initrd() get their ideas about what initrd_addr_max 
> should be.
>
> In both cases, 0x1fffffff is returned, which is a value carved into the 
> kernel header of my vmlinuz file. So Grub2 is doing its job, and it 
> seems there's some conflict between where initrd memory is on my Core 2 
> Duo MacMini (@ around 1gb), and where the Debian AMD64 
> vmlinuz-2.6.21-2-686 kernel is saying it can't be found above.
>
> I don't have any experience compiling the kernel as I've not so far had 
> a reason to. :-)
>
> Is initrd_addr_max a configurable piece of the kernel? Again, not 
> really sure right now where to take this info...

Recently, some patches for EFI were sent in.  Did these fix your
problem?  If not, please keep poking us... We might wake up ;)

--
Marco



