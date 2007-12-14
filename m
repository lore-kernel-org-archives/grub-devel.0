Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J32FK-0001jH-0p
	for mharc-grub-devel@gnu.org; Thu, 13 Dec 2007 23:33:58 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J32FI-0001j2-32
	for grub-devel@gnu.org; Thu, 13 Dec 2007 23:33:56 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J32FF-0001gX-5e
	for grub-devel@gnu.org; Thu, 13 Dec 2007 23:33:55 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J32FE-0001gG-U4
	for grub-devel@gnu.org; Thu, 13 Dec 2007 23:33:52 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1J32FE-0004XM-Sm
	for grub-devel@gnu.org; Thu, 13 Dec 2007 23:33:53 -0500
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 13 Dec 2007 23:33:51 -0500
Received: from pool-71-175-123-81.phlapa.east.verizon.net
	(pool-71-175-123-81.phlapa.east.verizon.net [71.175.123.81]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Thu, 13 Dec 2007
	23:33:51 -0500
Message-ID: <20071213233351.pl8no46nr440kowo@webmail.spamcop.net>
Date: Thu, 13 Dec 2007 23:33:51 -0500
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>, Robert Millan
	<rmh@aybabtu.com>
References: <1195873630.7449.8.camel@dv>
	<1196029564.26555.9.camel@localhost.localdomain>
	<1196072924.26555.13.camel@localhost.localdomain>
	<1196080540.13422.7.camel@dv>
	<1196081685.26555.25.camel@localhost.localdomain>
	<1196082387.14380.6.camel@dv> <20071212154534.GB8783@thorin>
In-Reply-To: <20071212154534.GB8783@thorin>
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
Cc: Lubomir Kundrak <lkundrak@redhat.com>
Subject: Re: [PATCH] Fix for linker build ID in Fedora 8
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
X-List-Received-Date: Fri, 14 Dec 2007 04:33:56 -0000

Quoting Robert Millan <rmh@aybabtu.com>:

> Is this fixed now?

Yes, it's fixed now.  Binaries for the target have build ID stripped.   
Native binaries have build ID, as it was asked by Lubomir.  Everything  
compiles out-of-box with no extra options.

Sorry if it was unclear.

-- 
Regards,
Pavel Roskin


