Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ETWCJ-00088h-09
	for mharc-grub-devel@gnu.org; Sat, 22 Oct 2005 23:06:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ETWCH-00088c-GW
	for grub-devel@gnu.org; Sat, 22 Oct 2005 23:06:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ETWCG-00088Q-W5
	for grub-devel@gnu.org; Sat, 22 Oct 2005 23:06:57 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ETWCG-00088N-Sk
	for grub-devel@gnu.org; Sat, 22 Oct 2005 23:06:56 -0400
Received: from [209.86.89.68] (helo=smtpauth08.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1ETWCG-0000PM-QK
	for grub-devel@gnu.org; Sat, 22 Oct 2005 23:06:56 -0400
Received: from [63.246.184.80] (helo=[192.168.0.101])
	by smtpauth08.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1ETWCG-0004dp-EP
	for grub-devel@gnu.org; Sat, 22 Oct 2005 23:06:56 -0400
Mime-Version: 1.0 (Apple Message framework v623)
In-Reply-To: <20051021060948.A598A90006@www.strato-webmail.de>
References: <20051021060948.A598A90006@www.strato-webmail.de>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <c59ff33626d12398a25ed6f8158410ee@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Sat, 22 Oct 2005 22:06:54 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.623)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec7988aeb91c42af832c8603a35ce357118b350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: USB kernel driver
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
X-List-Received-Date: Sun, 23 Oct 2005 03:06:57 -0000

On Oct 21, 2005, at 1:09 AM, jochen@mades.net wrote:
>
> because of not knowing the GRUB 2 architecture very well so far, it 
> would
> be nice if you could give me some tipps about
> - what does the GRUB development enviroment looks like (means how does
> your test PCs look like, how to put updates on the test PC an so on)

There is some information in the wiki: 
http://grub.enbug.org/TestingOnX86 . If you have more specific 
questions, please ask on the list and then update the wiki with the 
answers. :)

> - ways to debug my code

grub_printf, pretty much exclusively. Also, please consider using 
grub_dprintf for generally useful debug messages. Consider when 
somebody runs your code on different hardware and it doesn't work: you 
can then "set debug=usb" and the debug messages you've left in will be 
displayed.

I've been thinking about a memory dumping and editing command, but 
haven't needed it enough to implement it so far.

If you have other suggestions, feel free to make them here...

> - where in source code should I place my test driver

There is a top-level "video" directory, so I guess you could make a new 
directory like "usb". Or we may want to move things into a "drivers" 
directory, but that should be a small matter compared to getting the 
code working. :)

-Hollis



