Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EVVCE-0001kz-TA
	for mharc-grub-devel@gnu.org; Fri, 28 Oct 2005 10:27:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EVVCC-0001iF-Hm
	for grub-devel@gnu.org; Fri, 28 Oct 2005 10:27:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EVVCA-0001g5-8B
	for grub-devel@gnu.org; Fri, 28 Oct 2005 10:27:02 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EVVC7-0001fj-WF
	for grub-devel@gnu.org; Fri, 28 Oct 2005 10:27:01 -0400
Received: from [209.86.89.61] (helo=smtpauth01.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EVVC8-0002At-0p
	for grub-devel@gnu.org; Fri, 28 Oct 2005 10:27:00 -0400
Received: from [32.97.110.142] (helo=[192.168.0.101])
	by smtpauth01.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1EVVC7-0005Z2-9J; Fri, 28 Oct 2005 10:26:59 -0400
In-Reply-To: <a6265da20510280350k4a3455e5u6c0718e5a5b50f8a@mail.gmail.com>
References: <a6265da20510271145y222e7860w19799b005febe8a7@mail.gmail.com>
	<0f6e9294450ea9abccfb7534ed47b94a@penguinppc.org>
	<a6265da20510280350k4a3455e5u6c0718e5a5b50f8a@mail.gmail.com>
Mime-Version: 1.0 (Apple Message framework v623)
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <bfca32e6210bbd6c4ad729eacdc8133e@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Fri, 28 Oct 2005 09:27:01 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.623)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79637b2e056c0bb7d3c8d4ffd6aa7f00a6350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 32.97.110.142
Cc: Sven Luther <sl@bplan-gmbh.de>
Subject: Re: GRUB 1.91 on PowerPC ( FC4 ) does not find its conf file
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
X-List-Received-Date: Fri, 28 Oct 2005 14:27:05 -0000

On Oct 28, 2005, at 5:50 AM, Dennis Clarke wrote:
>
> ok boot hd:1 /grub/grubof.modules
>
> That works and gets me to GRUB
>
> then I type your commands above ...
>
> grub> suspend
> Run 'go' to resume GRUB.
> ok dev /chosen
> ok .properties
> name          "chosen"
> stdin         0xFDA01A0 (265945504)
> stdout        0xFD9FEF8 (265944824)
> bootpath      "/pci@80000000/ide@C,1/disk@0,0"
> bootargs      ""
> memory        0xFC54D40 (264588608)
> mmu           0xFC55D48 (264592712)
> ok

Ah, right. Pegasos firmware does not pass the boot arguments, so GRUB 
cannot determine where to load its config file from. In fact, both the 
filesystem path and the partition number are missing, so there's really 
no way to guess the location correctly.

If you are using the latest firmware, you will need to remind the 
Genesi folks about this problem (I have CCed Sven). I have not heard 
when they intend to release fixed firmware, or maybe they have already 
and you just need to install the update.

I can't see any workarounds, since you can't pass any options to grub. 
I suppose you could hardcode "(hd,0)" as the default prefix in GRUB 
source... either that, or be happy you can use the "configfile" command 
(a feature yaboot lacks :).

> I then type "go" ( without the quotes ) and the screen goes black with
> the exception of this single line at the top :
>
> Failed to claim heap at 0x4000, len 0x1fb000

This is another Pegasos firmware bug. suspend works, but resume 
doesn't. Luckily, in this case suspend is all we needed for debug 
information. :)

-Hollis



