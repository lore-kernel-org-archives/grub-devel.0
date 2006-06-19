Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FsG0k-0006ZO-M1
	for mharc-grub-devel@gnu.org; Mon, 19 Jun 2006 05:25:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FsG0i-0006UC-3a
	for grub-devel@gnu.org; Mon, 19 Jun 2006 05:25:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FsG0d-0006Kn-7E
	for grub-devel@gnu.org; Mon, 19 Jun 2006 05:25:30 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FsG0c-0006K1-V1
	for grub-devel@gnu.org; Mon, 19 Jun 2006 05:25:27 -0400
Received: from [217.72.192.234] (helo=fmmailgate03.web.de)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FsGAt-000169-BW
	for grub-devel@gnu.org; Mon, 19 Jun 2006 05:36:03 -0400
Received: from smtp07.web.de (fmsmtp07.dlan.cinetic.de [172.20.5.215])
	by fmmailgate03.web.de (Postfix) with ESMTP id DC2F5331624
	for <grub-devel@gnu.org>; Mon, 19 Jun 2006 11:25:25 +0200 (CEST)
Received: from [80.138.20.135] (helo=[192.168.255.114])
	by smtp07.web.de with esmtp (TLSv1:EXP1024-RC4-SHA:128)
	(WEB.DE 4.107 #114) id 1FsG0b-0006B4-00
	for grub-devel@gnu.org; Mon, 19 Jun 2006 11:25:25 +0200
From: Anes Lihovac <anes.lihovac@web.de>
Organization: Rangee GmbH
To: grub-devel@gnu.org
Date: Mon, 19 Jun 2006 11:25:04 +0200
User-Agent: KMail/1.9.3
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200606191125.04836.anes.lihovac@web.de>
Sender: anes.lihovac@web.de
X-Sender: anes.lihovac@web.de
Subject: No Menu in 1.94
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
X-List-Received-Date: Mon, 19 Jun 2006 09:25:33 -0000

Hi

We had problems with grub Legacy (0.97) on old
hardware, mostly ASUS Mainboard like the CUSL2 Boards.
When you fire up the machine, you just saw an endless output
of GRUB GRUB GRUB filling the screen. I think it has something
to do with the Stages. So, I tried 1.94 and it works.
One of the machines with the old GRUB GRUB ... Problem
boots fine now.
The only problem right now is, that there is no menu displayed. 
So, the first entry is alwasy booted.

This is what the grub.cfg looks like:

set timeout=5
set default=0

title=Linux
linux /bzImage root=/dev/ram splash=silent vga=791 quiet
initrd /loader.img
boot

title=Rescue
linux /bzImage root=/dev/ram splash=silent vga=791 quiet rescue
initrd /loader.img
boot

Hope someone has a hint for me.
Thanks in advance and best regards.

Anes



