Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LxT4Y-0005ep-9r
	for mharc-grub-devel@gnu.org; Fri, 24 Apr 2009 17:36:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LxT4W-0005ed-Ej
	for grub-devel@gnu.org; Fri, 24 Apr 2009 17:36:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LxT4R-0005cu-Sw
	for grub-devel@gnu.org; Fri, 24 Apr 2009 17:36:36 -0400
Received: from [199.232.76.173] (port=49006 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LxT4R-0005cr-L9
	for grub-devel@gnu.org; Fri, 24 Apr 2009 17:36:31 -0400
Received: from elasmtp-masked.atl.sa.earthlink.net ([209.86.89.68]:47818)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <magicpage91@earthlink.net>) id 1LxT4R-00008f-C3
	for grub-devel@gnu.org; Fri, 24 Apr 2009 17:36:31 -0400
Received: from [24.148.247.152] (helo=[192.168.0.199])
	by elasmtp-masked.atl.sa.earthlink.net with esmtpa (Exim 4.67)
	(envelope-from <magicpage91@earthlink.net>) id 1LxT4Q-0000IC-OE
	for grub-devel@gnu.org; Fri, 24 Apr 2009 17:36:30 -0400
Message-ID: <49F2312C.4060009@earthlink.net>
Date: Fri, 24 Apr 2009 17:37:48 -0400
From: BandiPat <magicpage91@earthlink.net>
Organization: Magic Page Products
User-Agent: Thunderbird 2.0.0.21 (X11/20090302)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <49F1B95C.2070706@earthlink.net> <49F1FDC7.90104@earthlink.net>
	<1240599155.26226.14.camel@mj>
In-Reply-To: <1240599155.26226.14.camel@mj>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ELNK-Trace: c85a64c14a050764b95206241ab561599ef193a6bfc3dd488540ff53fa628c17c0e9e7305b8920973ca473d225a0f487350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 24.148.247.152
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.4-2.6
Subject: Re: Warnings when building svn2137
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
X-List-Received-Date: Fri, 24 Apr 2009 21:36:37 -0000

Pavel Roskin wrote:

> The manuals are generated from the output of the corresponding commands.
> I believe your version of help2man is not working.  I'm going to fix the
> makefile to prevent generation of empty manuals in that case.
> -----------
Thanks Pavel.  Turns out I didn't know about help2man, so did not have 
it installed.  Also turns out that the Zenwalk mirrors did not have it 
available either, so I built a package for that.  After installing it, 
then recompiling the package, all is well.  Wish I had known about that 
little program before!  I'm guessing there are other programs that use 
it when building.


>> The only real warning at this point is the datetime.h, as it shouldn't 
>> be showing up at all.
> 
> Zero length datetime.h and datetime.c were left in the tree erroneously.
> They were supposed to be moved to different locations.  I have removed
> the empty files.
> 
-------
This one has never been a big problem, but I'll be glad to see the 
warning go away at the end of the package build & check.  Thanks for 
your help with this.

Regards,
Pat


-- 
        ---Zenwalk v6.0--Linux 2.6.28---
         Registered Linux User #225206
"Ever tried Zen computing?"  http://www.zenwalk.org




