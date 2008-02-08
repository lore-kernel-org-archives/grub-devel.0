Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JNcKC-0002yY-FI
	for mharc-grub-devel@gnu.org; Fri, 08 Feb 2008 18:08:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JNcKA-0002yC-1j
	for grub-devel@gnu.org; Fri, 08 Feb 2008 18:08:02 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JNcK8-0002y0-PF
	for grub-devel@gnu.org; Fri, 08 Feb 2008 18:08:01 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JNcK8-0002xx-JA
	for grub-devel@gnu.org; Fri, 08 Feb 2008 18:08:00 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1JNcK8-0001iq-3H
	for grub-devel@gnu.org; Fri, 08 Feb 2008 18:08:00 -0500
Received: from unknown (HELO epsilon2) ([192.168.1.60])
	by c60.cesmail.net with ESMTP; 08 Feb 2008 18:07:59 -0500
Received: from static-72-92-88-10.phlapa.fios.verizon.net
	(static-72-92-88-10.phlapa.fios.verizon.net [72.92.88.10]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Fri, 08 Feb 2008
	18:07:59 -0500
Message-ID: <20080208180759.5klo317gg0s0skkg@webmail.spamcop.net>
Date: Fri, 08 Feb 2008 18:07:59 -0500
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>, Robert Millan
	<rmh@aybabtu.com>
References: <47ACA35C.6080803@t-online.de> <20080208191743.GB24599@thorin>
	<47ACD19B.8040702@t-online.de> <20080208224510.GB12839@thorin>
In-Reply-To: <20080208224510.GB12839@thorin>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=UTF-8;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: 
Subject: Re: [PATCH] Create floppy emulation boot CD with grub-mkimage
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
X-List-Received-Date: Fri, 08 Feb 2008 23:08:02 -0000

Quoting Robert Millan <rmh@aybabtu.com>:

> You could ask Marco or Okuji and see what they think about it.  If they
> agree with you, I'll have to shut up ;-)

I'm neither of both, but here are my two cents:

I think it's a good idea.  Many old BIOSes are buggy when it comes to  
CD-ROM boot support.  Having an extra option doesn't hurt, especially  
for rescuing the system.    The change doesn't bloat the bootloader,  
it only enlarges an extra script slightly.  Having a bootable floppy  
image on a CD could be handy in some circumstances.  Maintenance is  
easy, since both CD images can be checked in qemu.

-- 
Regards,
Pavel Roskin


