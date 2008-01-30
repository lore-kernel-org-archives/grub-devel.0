Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JKDM6-0000uV-Mb
	for mharc-grub-devel@gnu.org; Wed, 30 Jan 2008 08:51:58 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JKDM4-0000tM-97
	for grub-devel@gnu.org; Wed, 30 Jan 2008 08:51:56 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JKDM3-0000su-HA
	for grub-devel@gnu.org; Wed, 30 Jan 2008 08:51:55 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JKDM3-0000sr-Am
	for grub-devel@gnu.org; Wed, 30 Jan 2008 08:51:55 -0500
Received: from main.gmane.org ([80.91.229.2] helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1JKDM2-0002tz-QY
	for grub-devel@gnu.org; Wed, 30 Jan 2008 08:51:55 -0500
Received: from list by ciao.gmane.org with local (Exim 4.43)
	id 1JKDLw-0001cP-Ap
	for grub-devel@gnu.org; Wed, 30 Jan 2008 13:51:48 +0000
Received: from adsl-69-234-200-201.dsl.irvnca.pacbell.net ([69.234.200.201])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Wed, 30 Jan 2008 13:51:48 +0000
Received: from wa1ter by adsl-69-234-200-201.dsl.irvnca.pacbell.net with local
	(Gmexim 0.1 (Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Wed, 30 Jan 2008 13:51:48 +0000
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: walt <wa1ter@myrealbox.com>
Date: Wed, 30 Jan 2008 05:51:43 -0800
Organization: gmane
Message-ID: <1201701103.17791.9.camel@k9.localnet>
References: <fnfpeb$pdh$1@ger.gmane.org> <20080126172120.GA4119@thorin>
	<1201378308.10461.10.camel@k9.localnet> <20080127085650.GB11381@thorin>
	<20080129053051.GY1341@kirkkit.kollasch.net>
	<20080129134707.GF27435@thorin>
	<20080130003750.GB1341@kirkkit.kollasch.net>
	<20080130132314.GA15277@thorin>
Mime-Version: 1.0
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@ger.gmane.org
X-Gmane-NNTP-Posting-Host: adsl-69-234-200-201.dsl.irvnca.pacbell.net
In-Reply-To: <20080130132314.GA15277@thorin>
X-Mailer: Evolution 2.12.3 
Sender: news <news@ger.gmane.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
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
X-List-Received-Date: Wed, 30 Jan 2008 13:51:56 -0000


On Wed, 2008-01-30 at 14:23 +0100, Robert Millan wrote:
> On Tue, Jan 29, 2008 at 06:37:50PM -0600, jakllsch@kollasch.net wrote:
> > > > > > /usr/lib/libgcc.a(_enable_execute_stack.o): In function
> > > > > > `__enable_execute_stack':
> > > > > > _enable_execute_stack.c:(.text+0x40): undefined reference to `__sysctl'
> > > > > > _enable_execute_stack.c:(.text+0x6f): undefined reference to `mprotect'
> > > > > > 
> > > > > > Both of those symbols are defined in libc.a, so I included that, too.
> > > > > > Any ideas?
> > > > > 
> > > > > Do you see this line in ./configure ?
> > > > > 
> > > > >   checking whether `gcc' accepts `-fstack-protector'... yes
> > > > 
> > > > Yes.
> > > > 
> > > > Apparently -fno-stack-protector doesn't actually work the way
> > > > I/we would expect.
> > > > 
> > > > But, I'm surprised that this doesn't affect the building
> > > > of NetBSD's own 'stand' code.
> > > 
> > > Maybe we need another flag?  Could you check the link command in NetBSD's
> > > kernel ?
> > 
> > I couldn't find anything that looked like it would fix this.
> > 
> > I believe the reason that NetBSD's own code isn't affected by this is
> > because they (apparently) do not use nested functions in
> > their stand-alone code.
> 
> Ok, so we need __enable_execute_stack then, I guess.  I find it strange that
> some parts of libgcc can not be used in freestanding code.  Does this happen
> with the unpatched version of GCC too?
> 
> Maybe we'll have add some dummy symbols to make it happy.  I don't think
> any of this will be actually needed when kernel isn't present.

I don't understand much of the above, but I did find this comment in the
NetBSD manpage for gcc:

In traditional UNIX systems, the signal trampoline, also referred to as
the ``sigcode'', is provided by the kernel and copied to the top of the
user's stack when a new process is created or a new program image is
exec'd.

Starting in NetBSD 2.0, the signal trampoline is provided by the system
C library.  This allows for more flexibility when the signal facility 
is extended, makes dealing with signals easier in debuggers, such as 
gdb(1), and may also enhance system security by allowing the kernel to 
disallow execution of code on the stack.

The signal trampoline is specified on a per-signal basis.  The correct
trampoline is selected automatically by the C library when a signal
handler is registered by a process.





