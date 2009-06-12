Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MEvGc-0007I7-Bm
	for mharc-grub-devel@gnu.org; Thu, 11 Jun 2009 21:09:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MEvGZ-0007Fj-L3
	for grub-devel@gnu.org; Thu, 11 Jun 2009 21:09:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MEvGU-0007AX-FY
	for grub-devel@gnu.org; Thu, 11 Jun 2009 21:09:11 -0400
Received: from [199.232.76.173] (port=59074 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MEvGU-0007AU-8x
	for grub-devel@gnu.org; Thu, 11 Jun 2009 21:09:06 -0400
Received: from c60.cesmail.net ([216.154.195.49]:44281)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MEvGT-000117-Pl
	for grub-devel@gnu.org; Thu, 11 Jun 2009 21:09:06 -0400
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 11 Jun 2009 21:09:04 -0400
Received: from c-69-141-194-35.hsd1.pa.comcast.net
	(c-69-141-194-35.hsd1.pa.comcast.net [69.141.194.35]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Thu, 11 Jun 2009
	21:09:04 -0400
Message-ID: <20090611210904.xhw8ky4io0sck8cw-cebfxv@webmail.spamcop.net>
Date: Thu, 11 Jun 2009 21:09:04 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <1244022215.3429.17.camel@fz.local>
	<1244062540.20653.11.camel@mj> <1244067102.3407.51.camel@fz.local>
	<1244579094.3477.18.camel@fz.local>
In-Reply-To: <1244579094.3477.18.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=UTF-8;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub-mkconfig fails on every non i386-pc because of gfxterm/vbe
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
X-List-Received-Date: Fri, 12 Jun 2009 01:09:12 -0000

Quoting Felix Zielcke <fzielcke@z-51.de>:

>> So you would prefer something like the attached patch?
>> Though then we'll need to tell people to explicit enable gfxterm.
>
> Pavel? Seems like you missed my mail.

No, it's still in my INBOX.  The patch looks reasonable, but I didn't  
have a chance to test it yet.

-- 
Regards,
Pavel Roskin


