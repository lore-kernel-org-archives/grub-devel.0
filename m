Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJj4B-0005Qr-W6
	for mharc-grub-devel@gnu.org; Tue, 29 Jan 2008 00:31:28 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJj49-0005Pu-LF
	for grub-devel@gnu.org; Tue, 29 Jan 2008 00:31:25 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJj48-0005PS-0g
	for grub-devel@gnu.org; Tue, 29 Jan 2008 00:31:24 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJj47-0005PP-QL
	for grub-devel@gnu.org; Tue, 29 Jan 2008 00:31:23 -0500
Received: from kollasch.net ([168.103.54.221] helo=mail.kollasch.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jakllsch@kollasch.net>) id 1JJj47-0006Wx-32
	for grub-devel@gnu.org; Tue, 29 Jan 2008 00:31:24 -0500
Received: from kirkkit.kollasch.net (unknown
	[IPv6:2002:a867:36dd:1:216:3eff:fed1:27c5])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(Client did not present a certificate)
	(Authenticated sender: jakllsch@KOLLASCH.NET)
	by mail.kollasch.net (Postfix) with ESMTP id CE0BF3C126
	for <grub-devel@gnu.org>; Tue, 29 Jan 2008 05:30:09 +0000 (UTC)
Date: Mon, 28 Jan 2008 23:30:51 -0600
From: jakllsch@kollasch.net
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080129053051.GY1341@kirkkit.kollasch.net>
References: <fnfpeb$pdh$1@ger.gmane.org> <20080126172120.GA4119@thorin>
	<1201378308.10461.10.camel@k9.localnet>
	<20080127085650.GB11381@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20080127085650.GB11381@thorin>
User-Agent: Mutt/1.5.16 (2007-06-09)
X-detected-kernel: by monty-python.gnu.org: NetBSD 3.0 (DF)
Subject: Re: Compiling grub2 on *BSD?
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
X-List-Received-Date: Tue, 29 Jan 2008 05:31:26 -0000

On Sun, Jan 27, 2008 at 09:56:50AM +0100, Robert Millan wrote:
> On Sat, Jan 26, 2008 at 12:11:48PM -0800, walt wrote:
> > > What is the problem initially?
> > 
> > kernel_img-kern_device.o: In function `grub_device_iterate':
> > ../kern/device.c:84: undefined reference to `__enable_execute_stack'
> > 
> > That's defined in libgcc so I add -lgcc to the link flags:
> > 
> > /usr/lib/libgcc.a(_enable_execute_stack.o): In function
> > `__enable_execute_stack':
> > _enable_execute_stack.c:(.text+0x40): undefined reference to `__sysctl'
> > _enable_execute_stack.c:(.text+0x6f): undefined reference to `mprotect'
> > 
> > Both of those symbols are defined in libc.a, so I included that, too.
> > Any ideas?
> 
> Do you see this line in ./configure ?
> 
>   checking whether `gcc' accepts `-fstack-protector'... yes

Yes.

Apparently -fno-stack-protector doesn't actually work the way
I/we would expect.

But, I'm surprised that this doesn't affect the building
of NetBSD's own 'stand' code.

FWIW, the pkgsrc-wip package just patches in a dummy
function.  patch-ag and patch-ah.

Aside from those patches it built pretty much
out-of-the-checkout for me.

	Jonathan Kollasch


