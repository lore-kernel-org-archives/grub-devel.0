Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KPs9z-0006b9-Ts
	for mharc-grub-devel@gnu.org; Mon, 04 Aug 2008 00:59:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KPs9y-0006ZO-73
	for grub-devel@gnu.org; Mon, 04 Aug 2008 00:59:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KPs9w-0006Y6-FF
	for grub-devel@gnu.org; Mon, 04 Aug 2008 00:59:05 -0400
Received: from [199.232.76.173] (port=44725 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KPs9w-0006Xt-5x
	for grub-devel@gnu.org; Mon, 04 Aug 2008 00:59:04 -0400
Received: from c60.cesmail.net ([216.154.195.49]:28878)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1KPs9v-0000SB-Qy
	for grub-devel@gnu.org; Mon, 04 Aug 2008 00:59:04 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 04 Aug 2008 00:59:03 -0400
Received: from [192.168.0.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id 7E1FC618F22
	for <grub-devel@gnu.org>; Mon,  4 Aug 2008 00:59:02 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080803193027.GA12766@thorin>
References: <20080803192839.GA12627@thorin>  <20080803193027.GA12766@thorin>
Content-Type: text/plain
Date: Mon, 04 Aug 2008 00:59:01 -0400
Message-Id: <1217825941.10989.26.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 (2.22.3.1-1.fc9) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: RFC: conf/i386.rmk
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
X-List-Received-Date: Mon, 04 Aug 2008 04:59:06 -0000

On Sun, 2008-08-03 at 21:30 +0200, Robert Millan wrote:
> On Sun, Aug 03, 2008 at 09:28:39PM +0200, Robert Millan wrote:
> > 
> > Hi,
> > 
> > I'm thinking that we have quite a bit of duplicate stuff in each of the 4
> > i386 ports (cpuid, pci, serial, etc) that could well live in a
> > firmware-agnostic conf/i386.rmk file.
> > 
> > This would simplify things and make them easier to maintain.  What do you
> > think?
> 
> Btw, I think grub-emu could go there too.  The only arch-specific thing in
> it AFAICS is cpuid.mod.

I tried moving more stuff to common.rmk many times but gave up every
time.  One of the reasons is that the sparc64 support is very
out-of-date and doesn't use common.rmk at all.  I cannot even test it
(well, I haven't tries hard).

Limiting the scope to i386 could help, but I think there is very little
code specific to all i386 platforms but not to other architectures.

-- 
Regards,
Pavel Roskin


