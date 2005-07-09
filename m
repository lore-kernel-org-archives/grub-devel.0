Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DrOkl-0008L1-Ii
	for mharc-grub-devel@gnu.org; Sat, 09 Jul 2005 19:28:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DrOki-0008KK-Ks
	for grub-devel@gnu.org; Sat, 09 Jul 2005 19:28:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DrOkg-0008Id-KP
	for grub-devel@gnu.org; Sat, 09 Jul 2005 19:28:56 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DrOgE-0006f7-Ga
	for grub-devel@gnu.org; Sat, 09 Jul 2005 19:24:18 -0400
Received: from [194.251.242.241] (helo=fep16.inet.fi)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DrOUQ-0001c8-HV
	for grub-devel@gnu.org; Sat, 09 Jul 2005 19:12:06 -0400
Received: from [80.222.166.89] by fep16.inet.fi with ESMTP
	id <20050709230450.RMOQ27755.fep16.inet.fi@[80.222.166.89]>
	for <grub-devel@gnu.org>; Sun, 10 Jul 2005 02:04:50 +0300
Message-ID: <42D05818.6080908@nic.fi>
Date: Sun, 10 Jul 2005 02:04:56 +0300
From: =?ISO-8859-1?Q?Vesa_J=E4=E4skel=E4inen?= <chaac@nic.fi>
User-Agent: Mozilla Thunderbird  (Windows/20050412)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <42CBEB1C.4030609@nic.fi> <42CFB08A.2000800@nic.fi>
	<42CFC818.70505@nic.fi>
In-Reply-To: <42CFC818.70505@nic.fi>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 8bit
Subject: Re: Some issues with VBE support.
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
X-List-Received-Date: Sat, 09 Jul 2005 23:28:56 -0000

Vesa J‰‰skel‰inen wrote:

> Hmm... I switched from indexed color mode (0x101) to RGB mode (0x111) 
> and now I seem to get picture from vmware too. It could be that in 
> vmware, color index table is all black or something like that. I will 
> diagnose that problem more later on...

After a while, also 0x101 started to work, until I stopped virtual 
machine for a while and started it :|, need to diagnose why this 
happened... but not now.

> I'll probably publish a test version of it soon, but now I have to do 
> other tasks.

I have made simple modification from vga terminal to vesafb terminal. It 
is far from being good or complete implementation. It is only provided 
to receive some feedback how it works and for other comments. Formatting 
of source code is probably not following grub 2 coding conventions.

Complete source for grub2 and my modifications can found from here:
http://jumi.lut.fi/~vjaaskel/grub2/grub2-20050710-vesafb.tar.gz

I have modified (at least) following files:
grub2/conf/i386-pc.rmk
grub2/kern/i386/startup.S
grub2/include/grub/machine/vbe.h
grub2/term/i386/pc/vesafb.c

To test it, run normal process of compiling grub2 (configure ; make ; ...)

After booting up:
insmod terminal
insmod vesafb
vbe_list_modes
(pick one listed mode)
set vbe_mode=<picked mode>
terminal vesafb

On startup.S there are also some VBE calls that are not yet implemented, 
so if you are going to play with it, check those from there first.

After I have some time to implement those, I could see what needs to be 
done elsewhere to really start using graphical modes and then start 
discussion on it.

Thanks,
Vesa J‰‰skel‰inen


