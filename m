Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LV4Gj-0001Zp-Jq
	for mharc-grub-devel@gnu.org; Thu, 05 Feb 2009 08:27:49 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LV4Gg-0001Yj-LH
	for grub-devel@gnu.org; Thu, 05 Feb 2009 08:27:46 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LV4Ge-0001Xl-EH
	for grub-devel@gnu.org; Thu, 05 Feb 2009 08:27:45 -0500
Received: from [199.232.76.173] (port=47019 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LV4Gc-0001XX-Ui
	for grub-devel@gnu.org; Thu, 05 Feb 2009 08:27:43 -0500
Received: from elasmtp-masked.atl.sa.earthlink.net ([209.86.89.68]:46040)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <magicpage91@earthlink.net>) id 1LV4Gc-0006pl-LX
	for grub-devel@gnu.org; Thu, 05 Feb 2009 08:27:42 -0500
Received: from [24.148.247.139] (helo=[192.168.0.199])
	by elasmtp-masked.atl.sa.earthlink.net with esmtpa (Exim 4.67)
	(envelope-from <magicpage91@earthlink.net>) id 1LV4Gb-0006zU-V1
	for grub-devel@gnu.org; Thu, 05 Feb 2009 08:27:42 -0500
Message-ID: <498AEA06.7030602@earthlink.net>
Date: Thu, 05 Feb 2009 08:30:46 -0500
From: BandiPat <magicpage91@earthlink.net>
Organization: Magic Page Products
User-Agent: Thunderbird 2.0.0.19 (X11/20081209)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <498A05F3.9080605@earthlink.net> <1233833521.3424.7.camel@fz.local>
In-Reply-To: <1233833521.3424.7.camel@fz.local>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ELNK-Trace: c85a64c14a050764b95206241ab561599ef193a6bfc3dd481813c51e7dbdfb1aa14bb32fe17d883aac30c6e5e32ee181350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 24.148.247.139
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.4-2.6
Subject: Re: Keyboards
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
X-List-Received-Date: Thu, 05 Feb 2009 13:27:47 -0000

Felix Zielcke wrote:
> Am Mittwoch, den 04.02.2009, 16:17 -0500 schrieb BandiPat:
> 
>> 1. Is it possible to set the keyboard layout for grub? It's always hard 
>> to find the right characters at lilo prompt.
> 
> No.
> 
>> 2. The only real advantage is, that I don't have to run lilo after 
>> kernel updates? I still have to edit the config file for my self 
>> compiled kernel updates? 
> 
> Yes or rerun grub-mkconfig.
> On Debian/Ubuntu there is /etc/kernel-img.conf where you can specifiy a
> postinst_hook which calls update-grub (which is just a stub for
> grub-mkconfig)
> 
>> set root=(hd0,2)
>>          linux   (hd0,2)/boot/vmlinuz-2.6.*.* root=/dev/sda2 ro 
>> splash=silent vga=794
>> }
>> Which would list all vmlinuz-2.6.*.* kernels as menuentry and 
>> automatically set the highest version number as default. This would be 
>> cool :-D
> 
> Good idea but that isn't currently possible I think.
> 
============
Ok, thanks Felix, maybe these questions will be some good suggestions 
for you guys to think about adding.  I can see where the keyboard thing 
might be helpful, but the other just seems to be a matter of running 
grub-mkconfig, as it's pretty thorough in it's operation.

I have a suggestion, question or recommendation, also.  When Grub2 boots 
to the loader screen, could you guys change the heading?  From:
GNU GRUB versioni 1.96 to either GNU GRUB2 or GNU GRUB2 version 2.0? 
Since 1.96 is over one year old, it's kinda obsolete now compared to the 
latest svn, plus it seems appropriate to show this is GRUB2, not GRUB.

Just a thought,
Pat

-- 
        ---Zenwalk v6.0--Linux 2.6.28---
         Registered Linux User #225206
"Ever tried Zen computing?"  http://www.zenwalk.org




