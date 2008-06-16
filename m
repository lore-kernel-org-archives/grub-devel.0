Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K8FmK-0000Eo-3y
	for mharc-grub-devel@gnu.org; Mon, 16 Jun 2008 10:33:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K8FmI-0000ES-Ir
	for grub-devel@gnu.org; Mon, 16 Jun 2008 10:33:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K8FmG-0000EG-F1
	for grub-devel@gnu.org; Mon, 16 Jun 2008 10:33:49 -0400
Received: from [199.232.76.173] (port=49910 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K8FmG-0000ED-8G
	for grub-devel@gnu.org; Mon, 16 Jun 2008 10:33:48 -0400
Received: from c60.cesmail.net ([216.154.195.49]:61366)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1K8FmF-0007Xn-2R
	for grub-devel@gnu.org; Mon, 16 Jun 2008 10:33:47 -0400
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 16 Jun 2008 10:33:45 -0400
Received: from static-72-92-88-10.phlapa.fios.verizon.net
	(static-72-92-88-10.phlapa.fios.verizon.net [72.92.88.10]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Mon, 16 Jun 2008
	10:33:45 -0400
Message-ID: <20080616103345.z8afx71pssscs4oo-cebfxv@webmail.spamcop.net>
Date: Mon, 16 Jun 2008 10:33:45 -0400
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>, Bean <bean123ch@gmail.com>
References: <ca0f59980806020841u348a74b7h2455c8af4cc29e75@mail.gmail.com>
	<ca0f59980806130008j1e64b42em2d383f3b827aabc0@mail.gmail.com>
	<20080614113703.GA5636@thorin>
	<ca0f59980806140931wbfa825fw39c1e396d0ca5e8d@mail.gmail.com>
	<1213594807.5323.8.camel@dv>
	<ca0f59980806160725w641afa7cpecd1f428ef1840dc@mail.gmail.com>
In-Reply-To: <ca0f59980806160725w641afa7cpecd1f428ef1840dc@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: 
Subject: Re: [PATCH] Move ELF program header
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
X-List-Received-Date: Mon, 16 Jun 2008 14:33:50 -0000

Quoting Bean <bean123ch@gmail.com>:

> I see, you're using qemu to test ppc, maybe I can try it some time. Is
> the emulation good, how close to the real hardware ?

qemu uses so called Open Hack'Ware, which doesn't have proper terminal  
support for the menu and doesn't report available memory in the way  
GRUB expects.  The later causes "out of memory" messages, but it can  
be worked around in GRUB by hardcoding memory size.

> btw, do you remember which version works ? We can track down the
> problem from there.

It was working when grub-mkrescue was added for PowerPC.  According to  
the logs, that's January 31, 2008.

It looks like my G3 PowerMac died yesterday and won't turn on anymore.  
  The same thing happened to my G4 PowerMac several months ago.  So, I  
guess qemu remains the only option for me.

-- 
Regards,
Pavel Roskin


