Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EToWY-0003Rr-Bc
	for mharc-grub-devel@gnu.org; Sun, 23 Oct 2005 18:41:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EToWW-0003Ri-Eb
	for grub-devel@gnu.org; Sun, 23 Oct 2005 18:41:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EToWU-0003RW-Sj
	for grub-devel@gnu.org; Sun, 23 Oct 2005 18:41:04 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EToWU-0003RT-Pf
	for grub-devel@gnu.org; Sun, 23 Oct 2005 18:41:02 -0400
Received: from [209.86.89.67] (helo=smtpauth07.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EToWU-0000Tq-Vf
	for grub-devel@gnu.org; Sun, 23 Oct 2005 18:41:03 -0400
Received: from [63.246.184.80] (helo=[192.168.0.101])
	by smtpauth07.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1EToWU-0006hZ-89
	for grub-devel@gnu.org; Sun, 23 Oct 2005 18:41:02 -0400
Mime-Version: 1.0 (Apple Message framework v623)
In-Reply-To: <435C0DCE.8010603@bartgrantham.com>
References: <435C0DCE.8010603@bartgrantham.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <6a372f69db5504aa0e87659d51cddf81@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Sun, 23 Oct 2005 17:41:01 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.623)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec796acb39040d739af55097fdad46794de8350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: stdint.h & non-GNU portability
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
X-List-Received-Date: Sun, 23 Oct 2005 22:41:04 -0000

On Oct 23, 2005, at 5:25 PM, Bart Grantham wrote:

> I'm now at the point where I need to build grub to start integrating 
> the OF work I've been doing, but I can't get the most recent CVS to 
> make.  I am using OpenBSD 3.5 on an Ultra5, and it needs stdint.h, 
> which is not installed on my system.  My understanding is that 
> stdint.h is part of libc6 and I wanted to confirm this.

Actually, stdint.h is part of ISO C99.

> I'm not sure if it's a deficiency of OpenBSD in general, of OpenBSD 
> 3.5, or of the Sparc port but I wanted to point it out in case 
> maintaining non-GNU build portability is something that is important 
> to the project.
>
> And if someone could provide me with some pointers off-list on how I 
> can get my toolchain up to speed (short of installing a different OS 
> ;)), it'd be much appreciated.

What toolchain are you using? Maybe you should look in OpenBSD places 
for a more recent one?

-Hollis



