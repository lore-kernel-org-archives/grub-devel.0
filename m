Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MLhWj-0008Lk-Qc
	for mharc-grub-devel@gnu.org; Tue, 30 Jun 2009 13:53:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MLhWi-0008J3-DS
	for grub-devel@gnu.org; Tue, 30 Jun 2009 13:53:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MLhWd-00087U-GC
	for grub-devel@gnu.org; Tue, 30 Jun 2009 13:53:51 -0400
Received: from [199.232.76.173] (port=54392 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MLhWd-00087H-CC
	for grub-devel@gnu.org; Tue, 30 Jun 2009 13:53:47 -0400
Received: from main.gmane.org ([80.91.229.2]:55120 helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1MLhWd-0008Lp-0G
	for grub-devel@gnu.org; Tue, 30 Jun 2009 13:53:47 -0400
Received: from list by ciao.gmane.org with local (Exim 4.43)
	id 1MLhWZ-0007p0-4q
	for grub-devel@gnu.org; Tue, 30 Jun 2009 17:53:43 +0000
Received: from ppp121-45-211-166.lns11.adl2.internode.on.net ([121.45.211.166])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Tue, 30 Jun 2009 17:53:43 +0000
Received: from arthur.marsh by ppp121-45-211-166.lns11.adl2.internode.on.net
	with local (Gmexim 0.1 (Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Tue, 30 Jun 2009 17:53:43 +0000
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: Arthur Marsh <arthur.marsh@internode.on.net>
Date: Wed, 01 Jul 2009 03:21:43 +0930
Message-ID: <fuvph6-me7.ln1@ppp121-45-136-118.lns11.adl6.internode.on.net>
References: <20090630144018.GA24555@thorin>
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@ger.gmane.org
X-Gmane-NNTP-Posting-Host: ppp121-45-211-166.lns11.adl2.internode.on.net
User-Agent: Mozilla-Thunderbird 2.0.0.19 (X11/20090103)
In-Reply-To: <20090630144018.GA24555@thorin>
Sender: news <news@ger.gmane.org>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: Linux instrumentation for new loader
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
X-List-Received-Date: Tue, 30 Jun 2009 17:53:52 -0000

Robert Millan wrote, on 01/07/09 00:10:
> These patches might be helpful in case someone runs in trouble with the
> new loader.  They instrument Linux to obtain a screen_info structure dump,
> which can be used to compare the output of "linux16" vs "linux".

This is with a Radeon 9200SE [RV280], which I think has 128 MiB of RAM.

I applied these to a kernel 2.6.30 and built and installed the kernel.

I set vga=0x311 on the linux command line

linux16 gave me a dump in green text and went no further:

all typos and omissions (usually because values were 0x0) are mine:

orig_x = 0x0 orig_y = 0x4

ext_mem_k = 0xffc0
video_mode = 0x3
cols = 0x50
egabx = 0x3
wnes ? = 0x19
points = 0x10
640x480x16
fb_base = 0xd8000000
fbsize = 0x100
fb_line_length = 0x500
red size 0x5 red pos 0xb
green size 0x6 green pos 0x5
blue size 0x5 blue pos 0x0
reserved size 0x0 pos 0x0
vesapm  0xc000:0x57aa
pages 0x18
vesa attr 0xbb

linux told me to set vgamode=640x480x16;640x480 then that it was booting 
anyway, no dump of screen_info

when I tried booting with:

set vgamode=640x480x16;640x480

I received the error message about 640x480 not being a recognised command.

Regards,

Arthur.



