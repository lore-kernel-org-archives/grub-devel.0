Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LpvKK-0004xh-Qr
	for mharc-grub-devel@gnu.org; Fri, 03 Apr 2009 22:09:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LpvKJ-0004vc-0Y
	for grub-devel@gnu.org; Fri, 03 Apr 2009 22:09:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LpvKE-0004pn-Cq
	for grub-devel@gnu.org; Fri, 03 Apr 2009 22:09:42 -0400
Received: from [199.232.76.173] (port=33451 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LpvKE-0004pb-8z
	for grub-devel@gnu.org; Fri, 03 Apr 2009 22:09:38 -0400
Received: from elasmtp-dupuy.atl.sa.earthlink.net ([209.86.89.62]:59821)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <magicpage91@earthlink.net>) id 1LpvKE-00042S-0b
	for grub-devel@gnu.org; Fri, 03 Apr 2009 22:09:38 -0400
Received: from [24.148.247.152] (helo=[192.168.0.199])
	by elasmtp-dupuy.atl.sa.earthlink.net with esmtpa (Exim 4.67)
	(envelope-from <magicpage91@earthlink.net>) id 1LpvKB-0007cy-CY
	for grub-devel@gnu.org; Fri, 03 Apr 2009 22:09:35 -0400
Message-ID: <49D6C15E.1010000@earthlink.net>
Date: Fri, 03 Apr 2009 22:09:34 -0400
From: BandiPat <magicpage91@earthlink.net>
Organization: Magic Page Products
User-Agent: Thunderbird 2.0.0.21 (X11/20090302)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <49D52767.4050603@earthlink.net>	<200904040344.52848.okuji@enbug.org>	<49D65D3A.6040805@earthlink.net>
	<200904040412.43072.okuji@enbug.org>
In-Reply-To: <200904040412.43072.okuji@enbug.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ELNK-Trace: c85a64c14a050764b95206241ab561599ef193a6bfc3dd4826cd58efc591c531a71c757e364e5d7f07c87288fcf778e7350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 24.148.247.152
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.4-2.6
Subject: Re: Grub2 svn2059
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
X-List-Received-Date: Sat, 04 Apr 2009 02:09:43 -0000

Yoshinori K. Okuji wrote:
> On Saturday 04 April 2009 04:02:18 BandiPat wrote:
>> Yoshinori K. Okuji wrote:
>>> On Friday 03 April 2009 14:17:04 step21 wrote:
>>>> Hey, just a wild guess, but I think boot.mod got dropped and the boot
>>>> command is now included in minicmd.mod
>>> Yes, it seems so. And, it is a mistake that boot and some other commands
>>> are not built into the kernel. We must reduce modules, and let them back
>>> to the kernel.
>>>
>>> Regards,
>>> Okuji
>> -----------
>> In the meantime, how do we get the new svn to work then?  Is there some
>> trick or something in the compile we need to do?  Presently I'm using
>> svn2031 successfully.
> 
> I guess you just have some outdated files. As "make" depends on timestamps, 
> checking out from any kind of version control system can confuse "make". 
> Try "make clean all".
> 
> Regards,
> Okuji
-------------
No, no outdated files.  I download svn fresh and build from the fresh 
download.  I build a package for Zenwalk, so it's easily installed or 
removed.  There is never any need to "make clean all" due to the fact 
I'm not using the same unarchived directory.

I normally remove grub from the system before installing the new, so 
that no old files are left behind.  From what I can see from testing, 
there is a bug in 2059.  What that is, I'm afraid I don't know, but am 
hoping you guys will clear it up soon.

thanks,
Pat

-- 
        ---Zenwalk v6.0--Linux 2.6.28---
         Registered Linux User #225206
"Ever tried Zen computing?"  http://www.zenwalk.org




