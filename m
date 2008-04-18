Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JmgE5-0003jp-KI
	for mharc-grub-devel@gnu.org; Thu, 17 Apr 2008 22:21:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JmgE3-0003ji-N1
	for grub-devel@gnu.org; Thu, 17 Apr 2008 22:21:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JmgE1-0003jW-9i
	for grub-devel@gnu.org; Thu, 17 Apr 2008 22:21:18 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JmgE1-0003jT-4J
	for grub-devel@gnu.org; Thu, 17 Apr 2008 22:21:17 -0400
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1JmgE1-0002Q1-4d
	for grub-devel@gnu.org; Thu, 17 Apr 2008 22:21:17 -0400
Received: from unknown (HELO epsilon2) ([192.168.1.60])
	by c60.cesmail.net with ESMTP; 17 Apr 2008 22:21:13 -0400
Received: from pool-71-175-122-63.phlapa.east.verizon.net
	(pool-71-175-122-63.phlapa.east.verizon.net [71.175.122.63]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Thu, 17 Apr 2008
	22:21:14 -0400
Message-ID: <20080417222114.reel0vq6f40gsskc@webmail.spamcop.net>
Date: Thu, 17 Apr 2008 22:21:14 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <1208212240.3971.48.camel@localhost.localdomain>
	<20080415133805.GG21548@thorin>
	<1208433201.770.43.camel@localhost.localdomain>
	<20080417201107.GB13794@thorin>
In-Reply-To: <20080417201107.GB13794@thorin>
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
Subject: Re: [PATCH] Make gdb debugging a bit less painful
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
X-List-Received-Date: Fri, 18 Apr 2008 02:21:20 -0000

Quoting Robert Millan <rmh@aybabtu.com>:

> Now that I think of it, is there any reason for doing all the cmain()
> cruft before grub_main() ?  Getting to grub_main() only requires a working
> stack, which we have, and grub_main() inmediately returns control back to
> architecture-specific code in grub_machine_init().
>
> So why not move from:
>
>   _start -> cmain -> grub_main
>
> to:
>
>   _start -> grub_main -> grub_machine_init -> cmain
>
> ?

I think it would be great.  We should try to make the code for  
different architectures more uniform to simplify maintenance.

-- 
Regards,
Pavel Roskin


