Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LYykp-0006pZ-9n
	for mharc-grub-devel@gnu.org; Mon, 16 Feb 2009 03:23:03 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LYykn-0006nW-Jl
	for grub-devel@gnu.org; Mon, 16 Feb 2009 03:23:01 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LYykk-0006jz-SN
	for grub-devel@gnu.org; Mon, 16 Feb 2009 03:23:01 -0500
Received: from [199.232.76.173] (port=33363 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LYykk-0006jj-LE
	for grub-devel@gnu.org; Mon, 16 Feb 2009 03:22:58 -0500
Received: from mx20.gnu.org ([199.232.41.8]:27881)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <mgerards@xs4all.nl>) id 1LYykk-0006bW-8F
	for grub-devel@gnu.org; Mon, 16 Feb 2009 03:22:58 -0500
Received: from smtp-vbr15.xs4all.nl ([194.109.24.35])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1LYykg-0003s3-R7
	for grub-devel@gnu.org; Mon, 16 Feb 2009 03:22:55 -0500
Received: from marco (249-174.surfsnel.dsl.internl.net [145.99.174.249])
	by smtp-vbr15.xs4all.nl (8.13.8/8.13.8) with ESMTP id n1G8MI9V070160;
	Mon, 16 Feb 2009 09:22:29 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: Robert Millan <rmh@aybabtu.com>
References: <497376DE.1030302@t-online.de> <874ozvsisy.fsf@xs4all.nl>
	<20090208180953.GA22285@thorin>
Mail-Copies-To: mgerards@xs4all.nl
Date: Mon, 16 Feb 2009 09:26:33 +0100
In-Reply-To: <20090208180953.GA22285@thorin> (Robert Millan's message of "Sun, 
	8 Feb 2009 19:09:53 +0100")
Message-ID: <871vtyhjnq.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by mx20.gnu.org: FreeBSD 4.6-4.9
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Cc: The development of GRUB 2 <grub-devel@gnu.org>, coreboot@coreboot.org
Subject: Re: USB support merge (Re: [PATCH] (ata.mod) Fix ATAPI protocol)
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
X-List-Received-Date: Mon, 16 Feb 2009 08:23:01 -0000

Robert Millan <rmh@aybabtu.com> writes:

> On Mon, Jan 19, 2009 at 11:15:41AM +0100, Marco Gerards wrote:
>> Perhaps my USB code might help in some occasions
>> for scsi.c, I am not completely sure if they are in sync.  I sent in
>> the USB code earlier.  This code can be committed, although endianess
>> is not handled correctly at all places.
>
> Hi,
>
> Alright then.  I just checked in your last USB patch, after reviewing it:
>
>   http://lists.gnu.org/archive/html/grub-devel/2008-08/msg00604.html
>
> I agree it's best to commit it.  It has a few minor problems, but this is
> much better than leaving it to bitrot.  Then we can work on fixing them more
> easily.

Thanks, I am happy it is merged now.  It would help if people reported
success/failure with USB support.

> Let's enumerate them again:
>
>   - OHCI works on qemu but hasn't been tested on real hardware.
>
>   - --enable-grub-emu-usb isn't yet known to work.
>
>   - There might be endianess issues affecting powerpc (note: we aren't
>     building it there yet, we'd have to move PCI support to i386.rmk first)

It is even certain :-)

>   - A few parts of it are marked "XXX".
>
> I'll add one more to the list: keyboard support wasn't included in this
> patch.  I'll look into your other pieces of code and retrieve a working
> keyboard driver.

Right, this shouldn't be too hard as the code was there.  But I have
seen you submitted this already.

--
Marco



