Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I6vuf-0007qs-9F
	for mharc-grub-devel@gnu.org; Fri, 06 Jul 2007 18:04:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I6vud-0007qB-TY
	for grub-devel@gnu.org; Fri, 06 Jul 2007 18:04:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I6vuc-0007pX-DI
	for grub-devel@gnu.org; Fri, 06 Jul 2007 18:04:27 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I6vuc-0007pU-AW
	for grub-devel@gnu.org; Fri, 06 Jul 2007 18:04:26 -0400
Received: from mta-a2.tc.umn.edu ([134.84.119.206])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <kaze0010@umn.edu>) id 1I6vub-0007I8-Qv
	for grub-devel@gnu.org; Fri, 06 Jul 2007 18:04:26 -0400
Received: from wm2.tc.umn.edu (wm2.tc.umn.edu [134.84.119.4])
	by mta-a2.tc.umn.edu (UMN smtpd) with ESMTP
	for <grub-devel@gnu.org>; Fri, 6 Jul 2007 17:04:20 -0500 (CDT)
X-Umn-Remote-Mta: [N] wm2.tc.umn.edu [134.84.119.4] #+LO+NM+TR
Received: (from prayer@localhost)
	by wm2.tc.umn.edu (8.10.0/8.10.0) id l66M4Jp07109
	for grub-devel@gnu.org; Fri, 6 Jul 2007 17:04:19 -0500 (CDT)
From: Haudy Kazemi <kaze0010@umn.edu>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: 06 Jul 2007 17:04:19 -0500
X-Mailer: Prayer v1.0.16
X-Originating-IP: [160.94.17.169]
In-Reply-To: <8c0c43de0707061457g5da7175cjf7720722f0547cd0@mail.gmail.com>
Message-ID: <Prayer.1.0.16.0707061704190.9184@wm2.tc.umn.edu>
References: <8c0c43de0707061457g5da7175cjf7720722f0547cd0@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; format=flowed; charset=ISO-8859-1
X-detected-kernel: Solaris 9
Subject: Re: Timed wait/sleep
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
X-List-Received-Date: Fri, 06 Jul 2007 22:04:28 -0000

On Jul 6 2007, Alex Roman wrote:

>Hello,
>
>Is there any mechanism to wait/sleep for a specified time in GRUB?
>
>The reason I need something like this is that, for the ATA driver I am
>working on, I need to be able to wait for a memory mapped register to
>change, but I don't want to wait indefinitely. I'd like to be able to
>have some sort of loop that will read the register, say, 10 times,
>with 10 ms pause in between the reads...
>
> I've searched for this and wasn't able to find anything in the source 
> code...
>
>If there isn't one, what would be the best way to implement something
>like this? Perhaps using the RTC, or straight loops? Would there be
>any use, besides my driver, in developing an RTC interface?

I'd avoid straight loops...with those you run into processor speed 
issues...runs too fast on new CPUs, runs too slow on old hardware. Of 
course I guess you could calibrate some straight loops to the RTC, and then 
use the loops rather than polling the RTC periodically, but I don't think 
the extra level of complication would provide any real benefit.

>Thanks!
>
>


