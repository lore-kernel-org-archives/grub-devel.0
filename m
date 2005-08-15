Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E4Vkm-0002dM-Od
	for mharc-grub-devel@gnu.org; Sun, 14 Aug 2005 23:35:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E4Vkj-0002c9-DW
	for grub-devel@gnu.org; Sun, 14 Aug 2005 23:35:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E4Vkd-0002aF-Lm
	for grub-devel@gnu.org; Sun, 14 Aug 2005 23:35:07 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E4Vkc-0002Xl-VK
	for grub-devel@gnu.org; Sun, 14 Aug 2005 23:35:03 -0400
Received: from [209.86.89.64] (helo=smtpauth04.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E4VuU-0007xu-1U
	for grub-devel@gnu.org; Sun, 14 Aug 2005 23:45:14 -0400
Received: from [63.246.184.80] (helo=[192.168.0.103])
	by smtpauth04.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1E4VfI-00071S-KH
	for grub-devel@gnu.org; Sun, 14 Aug 2005 23:29:32 -0400
Mime-Version: 1.0 (Apple Message framework v622)
In-Reply-To: <42FB1DF1.5030400@inma.ucl.ac.be>
References: <42FB1DF1.5030400@inma.ucl.ac.be>
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
Message-Id: <d83f949a8d6aa2ca3a0b89be42c73a1e@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Sun, 14 Aug 2005 22:29:41 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.622)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec7983ca712c674547003feed26092973606350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: [PATCH] set correct gcc version in INSTALL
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
X-List-Received-Date: Mon, 15 Aug 2005 03:35:10 -0000

On Aug 11, 2005, at 4:44 AM, Vincent Guffens wrote:

> The first reference I could find in the gcc doc about unnamed union  
> was in 3.1.1,
>
> http://gcc.gnu.org/onlinedocs/gcc-3.1.1/gcc/Unnamed- 
> Fields.html#Unnamed%20Fields
>
> If someone is however interrested, I have a version of grub (at least  
> 6 months old) which compiles with 2.95.

I can check this in, but it seems like it would be even better to avoid  
unnamed unions. How big was the patch? I guess it was mostly filesystem  
code?

-Hollis



