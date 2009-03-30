Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LoHb6-0002sK-UF
	for mharc-grub-devel@gnu.org; Mon, 30 Mar 2009 09:32:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LoHb4-0002rG-QT
	for grub-devel@gnu.org; Mon, 30 Mar 2009 09:32:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LoHb0-0002nl-AN
	for grub-devel@gnu.org; Mon, 30 Mar 2009 09:32:14 -0400
Received: from [199.232.76.173] (port=34011 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LoHb0-0002ng-7S
	for grub-devel@gnu.org; Mon, 30 Mar 2009 09:32:10 -0400
Received: from c60.cesmail.net ([216.154.195.49]:5066)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1LoHaz-0004qq-KJ
	for grub-devel@gnu.org; Mon, 30 Mar 2009 09:32:09 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 30 Mar 2009 09:32:05 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id 2702E34C6A
	for <grub-devel@gnu.org>; Mon, 30 Mar 2009 09:32:54 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20090328125317.GA8493@thorin>
References: <20090306195735.GA9992@thorin> <20090308130106.GC28707@thorin>
	<49B3C9A2.3050101@nic.fi> <20090313194447.GA17416@thorin>
	<20090318102539.GE20072@thorin> <49C0F277.2050004@gmail.com>
	<20090321175056.GC18284@thorin> <20090322160032.GA21948@thorin>
	<20090328125317.GA8493@thorin>
Content-Type: text/plain
Date: Mon, 30 Mar 2009 09:32:07 -0400
Message-Id: <1238419927.2868.6.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.24.5 (2.24.5-1.fc10) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] build 32-bit Linux loader as `linux', rename legacy
 loader to `linux16'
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
X-List-Received-Date: Mon, 30 Mar 2009 13:32:14 -0000

On Sat, 2009-03-28 at 13:53 +0100, Robert Millan wrote:

> > Here's a patch to rename `linux' to `linux16' and build the 32-bit loader as
> > simply `linux'.
> 
> Committed.

Just for your information.  With the old loader, booting an x86_64
kernel in qemu emulating i386 would result in a kernel message:

"This kernel requires an x86-64 CPU but only detected an i686 CPU
Unable to boot - please use a kernel appropriate for your CPU"

With the new loader, the kernel hands without showing any messages.  It
can be a kernel bug.  Linux 2.6.29, current GRUB.

-- 
Regards,
Pavel Roskin


