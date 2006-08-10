Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GBAhN-0006Ru-K2
	for mharc-grub-devel@gnu.org; Thu, 10 Aug 2006 09:35:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GBAhL-0006Rc-K1
	for grub-devel@gnu.org; Thu, 10 Aug 2006 09:35:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GBAhJ-0006RM-M2
	for grub-devel@gnu.org; Thu, 10 Aug 2006 09:35:43 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GBAhJ-0006RJ-Hb
	for grub-devel@gnu.org; Thu, 10 Aug 2006 09:35:41 -0400
Received: from [194.109.24.21] (helo=smtp-vbr1.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GBAm5-000326-QP
	for grub-devel@gnu.org; Thu, 10 Aug 2006 09:40:38 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr1.xs4all.nl (8.13.6/8.13.6) with ESMTP id k7ADYtfN064391
	for <grub-devel@gnu.org>; Thu, 10 Aug 2006 15:34:56 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: grub-devel@gnu.org
Mail-Copies-To: mgerards@xs4all.nl
Date: Thu, 10 Aug 2006 15:40:41 +0200
Message-ID: <87odusaeue.fsf@xs4all.nl>
User-Agent: Gnus/5.110004 (No Gnus v0.4) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: GRUB2 on the MacBook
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
X-List-Received-Date: Thu, 10 Aug 2006 13:35:43 -0000

Hi,

Has anyone here tested GRUB 2 on the MacBook(EFI) already?  I have
been playing with it and here are some things I noticed:

Module loading did not work for me.  At first I has an image with
boot.mod excluded.  I loaded boot.mod manually (from an ext2
filesystem) and it crashed after I ran the `boot' command.  The module
does work when I include it in the image.  Is this a known problem?  I
will look into this and fix it when I have some time again, although I
have no clue when that will be because I thought too often I would
have time while that turned out not to be true.  So if someone else
wants to fix this, don't wait for me.

Another thing is Linux.  This might be a bit off-topic, but it is
essential if I want to switch to GRUB 2 completely some day soon.
Okuji, you were able to load Linux properly, right?

I can't get the framebuffer to work.  I am booting with
"video=imacfb:macbook", have imacfb and EFI boot support compiled in.
When booting the display is messed up.  With some kernels+attempts I
see the mess scrolling by, but it does not come to a point where I see
something or can ssh into this box.

Thanks,
Marco




