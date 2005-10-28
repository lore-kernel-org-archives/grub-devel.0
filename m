Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EVKLD-0002Gx-Ja
	for mharc-grub-devel@gnu.org; Thu, 27 Oct 2005 22:51:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EVKLB-0002Gi-T8
	for grub-devel@gnu.org; Thu, 27 Oct 2005 22:51:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EVKLA-0002GW-Cq
	for grub-devel@gnu.org; Thu, 27 Oct 2005 22:51:37 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EVKLA-0002GT-5o
	for grub-devel@gnu.org; Thu, 27 Oct 2005 22:51:36 -0400
Received: from [209.86.89.61] (helo=smtpauth01.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EVKLA-0005IU-Eg
	for grub-devel@gnu.org; Thu, 27 Oct 2005 22:51:36 -0400
Received: from [63.246.184.80] (helo=[192.168.0.101])
	by smtpauth01.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1EVKL8-000461-Ok
	for grub-devel@gnu.org; Thu, 27 Oct 2005 22:51:34 -0400
Mime-Version: 1.0 (Apple Message framework v623)
In-Reply-To: <a6265da20510271145y222e7860w19799b005febe8a7@mail.gmail.com>
References: <a6265da20510271145y222e7860w19799b005febe8a7@mail.gmail.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <0f6e9294450ea9abccfb7534ed47b94a@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Thu, 27 Oct 2005 21:51:36 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.623)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79301b0f426708ea01c027170e09c07e4b350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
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
X-List-Received-Date: Fri, 28 Oct 2005 02:51:38 -0000

On Oct 27, 2005, at 1:45 PM, Dennis Clarke wrote:
>
> ok printenv boot-device
> boot-device           hd:0               (eth)
>
> I then boot GRUB like so :
>
> boot hd:1 /grub/grubof.modules

This may be the problem. Is that how you normally boot? What about 
"boot hd:1,/grub/grubof.modules" -- does that work?

> This then results in the GNU GRUB  version 1.91  screen
>
> grub> set
> prefix=(hd)
> root=hd

 From here, please run the following:
grub> suspend
ok dev /chosen
ok .properties

I seem to recall that the Pegasos firmware has a bug that prevents 
"suspend" from working; if that is still the case don't worry about it.

> Perhaps a menu.lst file is required ? The grub.cfg file is not found 
> by default.

No. menu.lst is not a grub2 config file.

> ps: I should note the simply hitting enter results in Linux starting
> to boot but then a kernel panic occurs.

Are you saying this is also a GRUB problem? If so we will need some 
details.

-Hollis



