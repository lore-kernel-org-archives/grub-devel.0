Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJqpU-0002tY-VG
	for mharc-grub-devel@gnu.org; Tue, 29 Jan 2008 08:48:49 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJqpS-0002qx-FF
	for grub-devel@gnu.org; Tue, 29 Jan 2008 08:48:46 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJqpQ-0002pP-R6
	for grub-devel@gnu.org; Tue, 29 Jan 2008 08:48:46 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJqpQ-0002pI-MW
	for grub-devel@gnu.org; Tue, 29 Jan 2008 08:48:44 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JJqpQ-0008Ob-C7
	for grub-devel@gnu.org; Tue, 29 Jan 2008 08:48:44 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JJqpO-0001Tk-Pj
	for grub-devel@gnu.org; Tue, 29 Jan 2008 14:48:43 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JJqnr-0000VO-Bu
	for grub-devel@gnu.org; Tue, 29 Jan 2008 14:47:07 +0100
Date: Tue, 29 Jan 2008 14:47:07 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080129134707.GF27435@thorin>
References: <fnfpeb$pdh$1@ger.gmane.org> <20080126172120.GA4119@thorin>
	<1201378308.10461.10.camel@k9.localnet>
	<20080127085650.GB11381@thorin>
	<20080129053051.GY1341@kirkkit.kollasch.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20080129053051.GY1341@kirkkit.kollasch.net>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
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
X-List-Received-Date: Tue, 29 Jan 2008 13:48:46 -0000

On Mon, Jan 28, 2008 at 11:30:51PM -0600, jakllsch@kollasch.net wrote:
> On Sun, Jan 27, 2008 at 09:56:50AM +0100, Robert Millan wrote:
> > On Sat, Jan 26, 2008 at 12:11:48PM -0800, walt wrote:
> > > > What is the problem initially?
> > > 
> > > kernel_img-kern_device.o: In function `grub_device_iterate':
> > > ../kern/device.c:84: undefined reference to `__enable_execute_stack'
> > > 
> > > That's defined in libgcc so I add -lgcc to the link flags:
> > > 
> > > /usr/lib/libgcc.a(_enable_execute_stack.o): In function
> > > `__enable_execute_stack':
> > > _enable_execute_stack.c:(.text+0x40): undefined reference to `__sysctl'
> > > _enable_execute_stack.c:(.text+0x6f): undefined reference to `mprotect'
> > > 
> > > Both of those symbols are defined in libc.a, so I included that, too.
> > > Any ideas?
> > 
> > Do you see this line in ./configure ?
> > 
> >   checking whether `gcc' accepts `-fstack-protector'... yes
> 
> Yes.
> 
> Apparently -fno-stack-protector doesn't actually work the way
> I/we would expect.
> 
> But, I'm surprised that this doesn't affect the building
> of NetBSD's own 'stand' code.

Maybe we need another flag?  Could you check the link command in NetBSD's
kernel ?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


