Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lw0Tg-0005a4-ED
	for mharc-grub-devel@gnu.org; Mon, 20 Apr 2009 16:52:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lw0Tf-0005Zp-8y
	for grub-devel@gnu.org; Mon, 20 Apr 2009 16:52:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lw0Ta-0005Yi-O6
	for grub-devel@gnu.org; Mon, 20 Apr 2009 16:52:31 -0400
Received: from [199.232.76.173] (port=53201 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lw0Ta-0005Yf-LK
	for grub-devel@gnu.org; Mon, 20 Apr 2009 16:52:26 -0400
Received: from elasmtp-masked.atl.sa.earthlink.net ([209.86.89.68]:35466)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <magicpage91@earthlink.net>) id 1Lw0TZ-00017l-JN
	for grub-devel@gnu.org; Mon, 20 Apr 2009 16:52:25 -0400
Received: from [24.148.247.152] (helo=[192.168.0.199])
	by elasmtp-masked.atl.sa.earthlink.net with esmtpa (Exim 4.67)
	(envelope-from <magicpage91@earthlink.net>) id 1Lw0TY-0006g7-L5
	for grub-devel@gnu.org; Mon, 20 Apr 2009 16:52:24 -0400
Message-ID: <49ECE0BA.9080306@earthlink.net>
Date: Mon, 20 Apr 2009 16:53:14 -0400
From: BandiPat <magicpage91@earthlink.net>
Organization: Magic Page Products
User-Agent: Thunderbird 2.0.0.21 (X11/20090302)
MIME-Version: 1.0
To: Grub2 Development <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ELNK-Trace: c85a64c14a050764b95206241ab561599ef193a6bfc3dd48a58b9a28464059f46699d2116eb3ad625bff31af8927e75a350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 24.148.247.152
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.4-2.6
Subject: Getting the silent=splash to work?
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
X-List-Received-Date: Mon, 20 Apr 2009 20:52:31 -0000

Ok, grub2 devs, I can't figure this out.  The splash screen that covers 
the scrolling text when booting up, no longer works!  I've tried several 
different things, but have not run across a solution yet.  What's the 
trick?  Another user mentioned I should use linux16 rather than linux, 
but that gives me an error when I try it.  Grub2 tells me I need to load 
a kernel first.  I am running a 32-bit Linux on a 64-bit machine.  When 
I tried to run the memory test, it gave me an error that I had to use 
linux16 for it, which indeed did work!

Here is a section from my grub.cfg:
### BEGIN /etc/grub.d/10_linux ###
menuentry "Zenwalk 6.0 GNU/Linux" {
	set root=(hd0,1)
	search --fs-uuid --set 82d81803-e0a2-487d-9c83-ec6d8d35cf2a
	linux	/boot/vmlinuz root=/dev/sda1 ro resume=/dev/sda4 splash=silent 
vga=794 (this is all one line, the email wrapped it)
	initrd	/boot/initrd.splash
}

The vga=794 seems to be working to give me the correct resolution, but 
with the scrolling text, not the silent splash.  Any help with this 
small anomaly would be greatly appreciated.  I am using svn2130, but 
this problem started after svn2031.

Thanks,
Pat


-- 
        ---Zenwalk v6.0--Linux 2.6.28---
         Registered Linux User #225206
"Ever tried Zen computing?"  http://www.zenwalk.org




