Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LUpB2-0007ZI-P3
	for mharc-grub-devel@gnu.org; Wed, 04 Feb 2009 16:20:56 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LUp55-0005Yh-9z
	for grub-devel@gnu.org; Wed, 04 Feb 2009 16:14:47 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LUp51-0005YV-JO
	for grub-devel@gnu.org; Wed, 04 Feb 2009 16:14:46 -0500
Received: from [199.232.76.173] (port=55589 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LUp51-0005YS-FO
	for grub-devel@gnu.org; Wed, 04 Feb 2009 16:14:43 -0500
Received: from elasmtp-spurfowl.atl.sa.earthlink.net ([209.86.89.66]:38226)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <magicpage91@earthlink.net>) id 1LUp51-0002T7-2x
	for grub-devel@gnu.org; Wed, 04 Feb 2009 16:14:43 -0500
Received: from [24.148.247.139] (helo=[192.168.0.199])
	by elasmtp-spurfowl.atl.sa.earthlink.net with esmtpa (Exim 4.67)
	(envelope-from <magicpage91@earthlink.net>) id 1LUp50-0004mA-D0
	for grub-devel@gnu.org; Wed, 04 Feb 2009 16:14:42 -0500
Message-ID: <498A05F3.9080605@earthlink.net>
Date: Wed, 04 Feb 2009 16:17:39 -0500
From: BandiPat <magicpage91@earthlink.net>
Organization: Magic Page Products
User-Agent: Thunderbird 2.0.0.19 (X11/20081209)
MIME-Version: 1.0
To: Grub2 Development <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ELNK-Trace: c85a64c14a050764b95206241ab561599ef193a6bfc3dd4811c32d7f7f1d1b2f16d36f5e0553b791bca2f000fc72cd8d350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 24.148.247.139
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.4-2.6
Subject: Keyboards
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
X-List-Received-Date: Wed, 04 Feb 2009 21:14:48 -0000

I am already getting good response from my Grub2 package for Zenwalk! 
Some questions are coming in I'm not sure about, so I will ask you guys. 
  Here is the text from his email:
1. Is it possible to set the keyboard layout for grub? It's always hard 
to find the right characters at lilo prompt.

2. The only real advantage is, that I don't have to run lilo after 
kernel updates? I still have to edit the config file for my self 
compiled kernel updates? Example: Original Zenwalk kernel is always 
symlinked as /boot/vmlinuz. But my own kernels have names like: 
/boot/vmlinuz-2.6.28.3 and should be booted as default. So after copying 
a new kernel to but I'll have to update my grub.cfg, too. Or is it 
posible to specify some "default settings" in that way:

set root=(hd0,2)
         linux   (hd0,2)/boot/vmlinuz-2.6.*.* root=/dev/sda2 ro 
splash=silent vga=794
}
Which would list all vmlinuz-2.6.*.* kernels as menuentry and 
automatically set the highest version number as default. This would be 
cool :-D
---------------

I think the second is possible and requested he give it a try, but the 
keyboard thing, I just wasn't sure about.

Thanks,
Pat


-- 
        ---Zenwalk v6.0--Linux 2.6.28---
         Registered Linux User #225206
"Ever tried Zen computing?"  http://www.zenwalk.org




